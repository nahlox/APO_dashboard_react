-- Rapport email quotidien : 07h00 UTC → 16h00 UTC (16h Côte d'Ivoire).
-- À 07h00, la production de la veille n'était presque jamais saisie dans
-- l'Excel (retard de 1 à 3 jours) → rapports à 0. À 16h00, l'ETL de 16h30
-- (heure de Paris = 15h30 UTC) vient de tourner. La fonction prend en plus
-- le dernier jour réellement saisi (cf. weekly-report/index.ts).
SELECT cron.alter_job(
  (SELECT jobid FROM cron.job WHERE jobname = 'daily-email-all-tenants'),
  schedule := '0 16 * * *'
);
