-- AL-ZHIS TRADING AI
-- 1) Ajoute TWELVE_DATA_API_KEY, TELEGRAM_BOT_TOKEN, TELEGRAM_CHAT_ID
--    et ALERTS_CRON_SECRET dans Supabase > Edge Functions > Secrets.
-- 2) Remplace la valeur provisoire ci-dessous par la valeur exacte de ALERTS_CRON_SECRET.
-- 3) Exécute ce script dans le SQL Editor du projet.

create extension if not exists pg_cron with schema pg_catalog;
create extension if not exists pg_net;

select vault.create_secret(
  'REMPLACE_PAR_LA_VALEUR_DE_ALERTS_CRON_SECRET',
  'alerts_cron_secret'
);

select cron.schedule(
  'alzhis-market-telegram-every-10-min',
  '*/10 * * * *',
  $$
  select vault.create_secret(
  'REMPLACE_PAR_LA_VALEUR_DE_ALERTS_CRON_SECRET',
  'alerts_cron_secret'
);
    url := 'https://xbfedxsknznmutkwpyoo.supabase.co/functions/v1/market-telegram-alerts',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'x-alerts-secret', (
        select decrypted_secret
        from vault.decrypted_secrets
        where name = 'alerts_cron_secret'
      )
    ),
    body := '{}'::jsonb
  );
  $$
);
