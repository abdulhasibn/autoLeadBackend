-- Table and sequence rights for service_role, which every data repository uses
-- (src/infrastructure/supabase/supabase-client.ts). Older Supabase projects gave
-- anon, authenticated and service_role full rights on new public tables through
-- default privileges, and every earlier migration relied on that. Projects
-- created later (prod bdjatzdckahmixnlbfug, 2026-12-01) only grant them
-- maintain/trigger/truncate/references, so service_role could not read or write
-- most tables ("permission denied for table vehicles").
--
-- Grants service_role what the backend needs and makes it the default for tables
-- and sequences that later migrations create. anon and authenticated get nothing:
-- the backend uses the anon key for Supabase Auth only. Functions are untouched
-- (their grants are explicit in each migration).
--
-- On projects with the old defaults (dev) this changes nothing: service_role
-- already holds these rights.

set lock_timeout = '5s';
set statement_timeout = '30s';

grant select, insert, update, delete on all tables in schema public to service_role;
grant usage, select on all sequences in schema public to service_role;

alter default privileges for role postgres in schema public
  grant select, insert, update, delete on tables to service_role;
alter default privileges for role postgres in schema public
  grant usage, select on sequences to service_role;
