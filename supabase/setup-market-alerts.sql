-- AL-ZHIS TRADING AI
-- À exécuter dans le SQL Editor du projet Supabase après avoir ajouté les secrets Edge Function.
-- Remplace la valeur ci-dessous par la même valeur que ALERTS_CRON_SECRET.

create extension if not exists pg_cron;
create extension if not exists pg_net;
create extension if not exists supabase_vault;

select vault.create_secret('REMPLACE_PAR_ALERTS_CRON_SECRET', 'alerts_cron_secret');

select cron.schedule(
  'alzhis-market-telegram-every-10-min',
  '*/10 * * * *',
  $$
  select net.http_post(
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
