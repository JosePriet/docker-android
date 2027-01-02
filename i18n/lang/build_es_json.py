# v26: assets/lang/es.json = UI labels (es_ui.py) + ChatGPT mod texts + mission/reputation texts aligned English -> Spanish.
import json, sys, subprocess
S = sys.argv[1]
d = json.load(open(S + '/i18n/lang/es.json'))           # es_ui.py output
mt = json.load(open(S + '/i18n/gpt/mod_texts_es.json'))
for k, v in mt.items():
    if v != k: d[k] = v
def walk(a, b):
    if isinstance(a, dict):
        for k in a: walk(a[k], b[k])
    elif isinstance(a, list):
        for x, y in zip(a, b): walk(x, y)
    elif isinstance(a, str) and isinstance(b, str) and a != b and a.strip():
        d[a] = b
walk(json.load(open(S + '/src/data/faction_missions.json')), json.load(open(S + '/i18n/gpt/faction_missions_es.json')))
walk(json.load(open(S + '/src/data/reputation.json')), json.load(open(S + '/i18n/gpt/reputation_es.json')))
for k, v in json.load(open(S + '/i18n/gpt/v30_es.json', encoding='utf-8')).items(): d[k] = v   # v30 loot labels
for k, v in json.load(open(S + '/i18n/gpt/v34_es.json', encoding='utf-8')).items(): d[k] = v   # v34 core strings
for k, v in json.load(open(S + '/i18n/gpt/v35_es.json', encoding='utf-8')).items(): d[k] = v   # v35 strings (Claude draft, GPT to review)
for k, v in json.load(open(S + '/i18n/gpt/v37_es.json', encoding='utf-8')).items(): d[k] = v   # v37 strings (Claude draft, GPT to review)
for k, v in json.load(open(S + '/i18n/gpt/v39_es.json', encoding='utf-8')).items(): d[k] = v   # v38/v39 Leviathan texts (GPT EN/ES, Claude final touches)
for k, v in json.load(open(S + '/i18n/gpt/v43_es.json', encoding='utf-8')).items(): d[k] = v   # v40-v43 strings (GPT ES 2026-11-04; Claude added ¿ ¡)
for k, v in json.load(open(S + '/i18n/gpt/v46_es.json', encoding='utf-8')).items(): d[k] = v   # prologue + police overshield strings (Claude ES 2026-11-14; owner: simple strings need no GPT pass)
for k, v in json.load(open(S + '/i18n/gpt/v43a16_es.json', encoding='utf-8')).items(): d[k] = v   # v43a-16 Hornet s5 (Claude ES)
for k, v in json.load(open(S + '/i18n/gpt/v49_lan_es.json', encoding='utf-8')).items(): d[k] = v   # v49 LAN co-op (Claude ES)
for k, v in json.load(open(S + '/i18n/gpt/v45_audit_es.json', encoding='utf-8')).items(): d[k] = v   # v45 audit fixes (Claude ES)
for k, v in json.load(open(S + '/i18n/gpt/proto_events_es.json', encoding='utf-8')).items(): d[k] = v   # sector events + kill chain (Claude ES; owner OK 2026-11-18)
for k, v in json.load(open(S + '/i18n/gpt/v48_lance_es.json', encoding='utf-8')).items(): d[k] = v   # v43a-17 Phoenix Lance (Claude ES 2026-11-15; owner: simple strings need no GPT pass)
for k, v in json.load(open(S + '/i18n/gpt/qol_proto_es.json', encoding='utf-8')).items(): d[k] = v   # QoL prototype (Claude ES 2026-11-17, not approved)
for k, v in json.load(open(S + '/i18n/gpt/v54_mp_rules_es.json', encoding='utf-8')).items(): d[k] = v   # co-op loot / duel / local room code rules (Claude ES 2026-11-18; owner: simple strings need no GPT pass)
for k, v in json.load(open(S + '/i18n/gpt/v45_updates_es.json', encoding='utf-8')).items(): d[k] = v   # v45 in-game updates panel (Claude ES 2026-11-19; owner: simple strings need no GPT pass)
for k, v in json.load(open(S + '/i18n/gpt/v55_havens_es.json', encoding='utf-8')).items(): d[k] = v   # pirate havens police rescue (Claude ES 2026-11-19; owner: simple strings need no GPT pass)
for k, v in json.load(open(S + '/i18n/gpt/v57_leveling_es.json', encoding='utf-8')).items(): d[k] = v   # v57 leveling curve (Claude ES 2026-11-18; owner: simple strings need no GPT pass)
for k, v in json.load(open(S + '/i18n/gpt/v58_ccef_es.json', encoding='utf-8')).items(): d[k] = v   # CCEF hunt (Claude ES 2026-11-22; owner: notices get Spanish)
for k, v in json.load(open(S + '/i18n/gpt/v59_visual_es.json', encoding='utf-8')).items(): d[k] = v   # visual quality option + slow-frame prompt (Claude ES 2026-11-27; owner: simple strings need no GPT pass)
for k, v in json.load(open(S + '/i18n/gpt/v59b_skills_es.json', encoding='utf-8')).items(): d[k] = v   # v59 items 4-9: skills, cut-in and time switches (Claude ES 2026-11-30)
for k, v in json.load(open(S + '/i18n/gpt/v62_elite_es.json', encoding='utf-8')).items(): d[k] = v   # v62 elite police / CCEF banners (Claude ES 2026-12-02)
for k, v in json.load(open(S + '/i18n/gpt/v67_dimension_es.json', encoding='utf-8')).items(): d[k] = v   # v67 Kre'tari dimension shift (Claude ES 2026-12-07)
for k, v in json.load(open(S + '/i18n/gpt/v64_resolute_es.json', encoding='utf-8')).items(): d[k] = v   # v64 Resolute emitters (Claude ES 2026-12-03)
for k, v in json.load(open(S + '/i18n/gpt/v63_reaver_es.json', encoding='utf-8')).items(): d[k] = v   # Reaver blood drain hull line (Claude ES 2026-12-03)
for k, v in json.load(open(S + '/i18n/gpt/v65_drones_es.json', encoding='utf-8')).items(): d[k] = v   # v65 Spartan drone boats hull lines (Claude ES 2026-12-08)
for k, v in json.load(open(S + '/i18n/gpt/v66_helion_es.json', encoding='utf-8')).items(): d[k] = v   # v66 Helion veil / cloak hull lines (Claude ES 2026-12-07)
for k, v in json.load(open(S + '/i18n/gpt/v68_ironclad_es.json', encoding='utf-8')).items(): d[k] = v   # v68 Ironclad armour (Claude ES 2026-12-07)
for k, v in json.load(open(S + '/i18n/gpt/v69_hulls_es.json', encoding='utf-8')).items(): d[k] = v   # v69 held-back hulls (Claude ES 2026-12-08)
for k, v in json.load(open(S + '/i18n/gpt/v84_lore_es.json', encoding='utf-8')).items(): d[k] = v   # review p3-lore: refit-bay stage history labels (Claude ES 2026-12-15)
for k, v in json.load(open(S + '/i18n/gpt/v82_teach_es.json', encoding='utf-8')).items(): d[k] = v   # review p2-teach: prologue floor line + automatic abilities notice (Claude ES 2026-12-15)
for k, v in json.load(open(S + '/i18n/gpt/v81_join_es.json', encoding='utf-8')).items(): d[k] = v   # review p3-join: co-op join pack mismatch text (Claude ES 2026-12-15)
for k, v in json.load(open(S + '/i18n/gpt/v90_doomsday_es.json', encoding='utf-8')).items(): d[k] = v   # v90 doomsday destroys everything in the beam (Claude ES 2026-12-16)
# v80: standard HAIL biographies come from factions.md via ModFactionData, skipped by extract_mod.py.
with open(S + '/i18n/gpt/v80_hails_es.json', encoding='utf-8') as hails:
    d.update(json.load(hails))
for k, v in json.load(open(S + '/i18n/gpt/v91_x0_forms_es.json', encoding='utf-8')).items(): d[k] = v   # v91 X-0 forms (Claude ES 2026-12-16)
for k, v in json.load(open(S + '/i18n/gpt/v97_fixes_es.json', encoding='utf-8')).items(): d[k] = v   # v50 open-item fixes (Claude ES 2026-12-25)
for k, v in json.load(open(S + '/i18n/gpt/v101_gear_es.json', encoding='utf-8')).items(): d[k] = v   # gear batch 1 (Claude ES 2026-12-31)
json.dump(d, open(S + '/i18n/lang/es_full.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=0, sort_keys=True)
print('entries', len(d))
