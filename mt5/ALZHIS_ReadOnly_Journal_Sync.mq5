#property strict
#property version   "1.00"
#property description "AL-ZHIS. Export en lecture seule des opérations MT5 clôturées vers le journal privé."

input string InpSyncToken = "";       // Jeton généré depuis le journal du site
input int    InpSyncIntervalSeconds = 60;
input int    InpHistoryDays = 3650;    // 10 ans au maximum

string ENDPOINT = "https://xbfedxsknznmutkwpyoo.supabase.co/functions/v1/mt5-journal-sync";

string JsonEscape(string value)
{
   StringReplace(value, "\\", "\\\\");
   StringReplace(value, "\"", "\\\"");
   StringReplace(value, "\r", "");
   StringReplace(value, "\n", " ");
   return value;
}

string Num(double value)
{
   return DoubleToString(value, 8);
}

double FindEntryPrice(long position_id, datetime before_time)
{
   double result = 0.0;
   int total = HistoryDealsTotal();
   for(int i=0; i<total; i++)
   {
      ulong t = HistoryDealGetTicket(i);
      if(t==0) continue;
      long pid = HistoryDealGetInteger(t, DEAL_POSITION_ID);
      long entry = HistoryDealGetInteger(t, DEAL_ENTRY);
      datetime tm = (datetime)HistoryDealGetInteger(t, DEAL_TIME);
      if(pid==position_id && entry==DEAL_ENTRY_IN && tm<=before_time)
      {
         result = HistoryDealGetDouble(t, DEAL_PRICE);
         break;
      }
   }
   return result;
}

bool SendBatch(string &items[], int count)
{
   if(count<=0) return true;
   string payload = "{\"deals\":[";
   for(int i=0; i<count; i++)
   {
      if(i>0) payload += ",";
      payload += items[i];
   }
   payload += "]}";

   char data[];
   int copied = StringToCharArray(payload, data, 0, WHOLE_ARRAY, CP_UTF8);
   if(copied>0) ArrayResize(data, copied-1);

   char response[];
   string response_headers;
   string headers = "Content-Type: application/json\r\nx-mt5-sync-token: " + InpSyncToken + "\r\n";
   ResetLastError();
   int status = WebRequest("POST", ENDPOINT, headers, 15000, data, response, response_headers);
   if(status!=200)
   {
      Print("AL-ZHIS Journal Sync. HTTP=", status, " erreur=", GetLastError(),
            ". Vérifie le jeton et l'autorisation WebRequest.");
      if(ArraySize(response)>0) Print(CharArrayToString(response,0,-1,CP_UTF8));
      return false;
   }
   Print("AL-ZHIS Journal Sync. ", CharArrayToString(response,0,-1,CP_UTF8));
   return true;
}

void SyncHistory()
{
   if(StringLen(InpSyncToken)<32)
   {
      Print("AL-ZHIS Journal Sync. Ajoute le jeton du journal dans les paramètres de l'Expert Advisor.");
      return;
   }

   datetime to_time = TimeCurrent();
   datetime from_time = to_time - (datetime)(InpHistoryDays*86400);
   if(!HistorySelect(from_time, to_time))
   {
      Print("AL-ZHIS Journal Sync. Impossible de lire l'historique MT5. Erreur=", GetLastError());
      return;
   }

   string batch[];
   ArrayResize(batch, 100);
   int count = 0;
   int total = HistoryDealsTotal();
   int sent = 0;

   for(int i=0; i<total; i++)
   {
      ulong ticket = HistoryDealGetTicket(i);
      if(ticket==0) continue;

      long entry = HistoryDealGetInteger(ticket, DEAL_ENTRY);
      if(entry!=DEAL_ENTRY_OUT && entry!=DEAL_ENTRY_OUT_BY) continue;

      long deal_type = HistoryDealGetInteger(ticket, DEAL_TYPE);
      if(deal_type!=DEAL_TYPE_BUY && deal_type!=DEAL_TYPE_SELL) continue;

      string side = (deal_type==DEAL_TYPE_BUY ? "sell" : "buy");
      string symbol = JsonEscape(HistoryDealGetString(ticket, DEAL_SYMBOL));
      double volume = HistoryDealGetDouble(ticket, DEAL_VOLUME);
      double exit_price = HistoryDealGetDouble(ticket, DEAL_PRICE);
      double profit = HistoryDealGetDouble(ticket, DEAL_PROFIT);
      double commission = HistoryDealGetDouble(ticket, DEAL_COMMISSION);
      double swap = HistoryDealGetDouble(ticket, DEAL_SWAP);
      datetime close_time = (datetime)HistoryDealGetInteger(ticket, DEAL_TIME);
      long position_id = HistoryDealGetInteger(ticket, DEAL_POSITION_ID);
      double entry_price = FindEntryPrice(position_id, close_time);

      string item = "{";
      item += "\"ticket\":\"" + (string)ticket + "\",";
      item += "\"symbol\":\"" + symbol + "\",";
      item += "\"type\":\"" + side + "\",";
      item += "\"volume\":" + Num(volume) + ",";
      item += "\"price\":" + Num(entry_price) + ",";
      item += "\"close_price\":" + Num(exit_price) + ",";
      item += "\"close_epoch\":" + (string)(long)close_time + ",";
      item += "\"closed\":true,";
      item += "\"profit\":" + Num(profit) + ",";
      item += "\"commission\":" + Num(commission) + ",";
      item += "\"swap\":" + Num(swap);
      item += "}";

      batch[count] = item;
      count++;
      if(count==100)
      {
         if(!SendBatch(batch,count)) return;
         sent += count;
         count=0;
      }
   }

   if(count>0)
   {
      if(!SendBatch(batch,count)) return;
      sent += count;
   }
   Print("AL-ZHIS Journal Sync terminé. Opérations clôturées envoyées : ", sent);
}

int OnInit()
{
   int interval = InpSyncIntervalSeconds;
   if(interval<30) interval=30;
   EventSetTimer(interval);
   Print("AL-ZHIS Journal Sync actif en lecture seule. Aucun ordre ne sera envoyé.");
   SyncHistory();
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   EventKillTimer();
}

void OnTimer()
{
   SyncHistory();
}
