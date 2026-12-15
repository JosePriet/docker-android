# v84 refit-bay stage history (review card p3-lore)

Owner triage 2026-12-15, Astra game review card p3-lore: "add an optional stage history to the refit bay; show the previous and next approved form, skipping missing ones; keep the text out of combat". Stacked on p1-stages (#54) for `ModV35.form` / `nextForm`.

## Data
- `i18n/gpt/stage_lore/*.md`: GPT final batch (2026-12-14), copied unchanged from gpt-catchup/27-final-batch/results/stage-lore (7 faction files; the Phoenix Lance mission texts are not part of this card).
- `scripts/gen_stage_lore.py` -> `ModStageLore.java` (GENERATED): 41 bay hulls, 242 EN/ES lines. Matched by display name in ModShips. Skipped: the three Sentry variants (police / CCEF only, not in the bay) and Citadel (no hull in the game). The four blank SRS Resolute forms (1-4) stay blank. `--check` exits 1 if the Java is stale.

## UI (`ModRefitScreen`)
- The Form row shows a small cyan "HISTORY ›" when the hull has lore. Tapping the row opens a panel over the bay: the previous approved form (skipping missing art), the current form, and the next approved form, each with its line in the current language (ES falls back to EN per line). A form with no line shows "No record for this form yet." Any tap closes it.
- Bay only: nothing is drawn in flight.
- ES labels: `i18n/gpt/v84_lore_es.json`.

## Checks
- `bash scripts/check.sh 60`: PASS. V60U +7 lore cases.
- `python3 -I scripts/gen_stage_lore.py --check`: STAGE-LORE OK.
- Not checked on a screen: the panel layout needs a look on the phone test (portrait and landscape).
