# v80 Spanish commander hails · B8

Independent base sc-mod-workspace 629936b5. Normal HAIL looks up a biography generated from src/data/factions.md. The standard extractor skips ModFactionData.java, so missing exact keys returned English. Unfriendly HAIL uses a separate reputation line.

- i18n/gpt/v80_hails_es.json supplies seven Latin American Spanish biographies keyed by the original English lines. Commander names, English data and reputation text are unchanged.
- i18n/lang/build_es_json.py reads this versioned input alongside the other translation sources. Rebuilt i18n/lang/es_full.json twice with identical bytes. Compared to the parent, exactly seven keys were added, from 1,570 to 1,577. The seven keys match all seven Commander entries in factions.md. The regenerated ModFactionData.java matched the existing file.
- work/dtest/check_hails.sh runs the actual ModComms HAIL click listener, sets standing in the existing cache and captures the posted panel data with a temporary Handler. It checks the faction, rank title, greeting, optional no-missions line and markup. The fixture depends on the current listener class ModComms$4. No Android screen layout or font-size test.

Both Java and assembled smali printed VHAIL VALUES-OK 56. Each covered seven factions, neutral and unfriendly, English and Spanish, missions present and absent. check_gpt.py reported zero problems on its original inputs. VHail separately checks the generated dictionary, including the new input.

## Reproduction

From the branch root, use an empty temporary directory. The local JDK 21 compiler used source and target 8 because its Java 8 release symbols were unavailable. This tests bytecode but does not enforce the full Java 8 API surface.

```bash
set -euo pipefail
m=fr/testudo/spacecorsair/mod
o=$(mktemp -d)
cp=tools/android-4.1.1.4.jar:work/stubcls
mkdir -p "$o"/{classes,tests}
javac -source 8 -target 8 -nowarn -cp "work/game_v168.jar:$cp" -d "$o/classes" src/java/$m/*.java
java -cp "$(cat tools/cp.txt)" org.jf.smali.Main a -a 15 work/smali -o "$o/game.dex"
java -cp 'tools/d2j/*' com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$o/game.jar" "$o/game.dex"
python3 -I src/genmissions.py src/data "$o/ModFactionData.java"
cmp "$o/ModFactionData.java" src/java/$m/ModFactionData.java
python3 -I i18n/lang/check_gpt.py .
cp i18n/lang/es_full.json "$o/expected.json"
python3 -I i18n/lang/build_es_json.py .
cmp "$o/expected.json" i18n/lang/es_full.json
bash work/dtest/check_hails.sh "$o/classes:work/game_v168.jar"
bash work/dtest/check_hails.sh "$o/game.jar"
```
