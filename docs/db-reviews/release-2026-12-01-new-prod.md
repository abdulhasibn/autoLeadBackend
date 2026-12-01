# Release review: dev → main, 2026-12-01 (new prod project)

Release PR: abdulhasibn/autoLeadBackend#82. Target: new prod `lms_prod` (`bdjatzdckahmixnlbfug`,
ap-south-1), created 2026-12-01, empty. Fresh start: no data carried over from the old prod
`tvfizfkunkcamrphrknc`.

## Verdict: SAFE (empty target)

The prod database had no application schema and no rows, so no lock, data-loss or live-feature
risk applies. All 40 files were applied in order with the Supabase CLI; prod schema was then compared
with dev (`docs/MIGRATIONS_LOG.md` → History, 2026-12-01).

## migration-lint override

`migration-lint` failed on the release PR with 2 warnings in one file,
`supabase/migrations/20261112120000_lead_flow_gaps.sql` (`require-lock-timeout`,
`require-statement-timeout` before `create or replace function private.save_lead`). The file was merged
into `dev` before the lint gate existed; the release PR lints every file new relative to `main`, so it
showed up here. Merged files are history and are not edited to satisfy the linter. The warnings guard
busy tables; the target had none. The user approved merging with an admin override on 2026-12-01.

The next release PR lints only files added after this one, so this does not recur.
