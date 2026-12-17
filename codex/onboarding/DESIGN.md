# Space Corsair · From launch to first flight

**Owner review · design only**

The only playable change in this branch is the prologue patch in [the audit](../../audits/v95-onboarding-changes.md). These 2340 × 1080 frames propose the later UI. The pack names, sizes, pilot, bulletin, wallet and prices illustrate states. No live channel data or private images are embedded.

## Decisions to pick

| Choice | Recommendation | Consequence |
|---|---|---|
| Pack activation | Ship the first version with one explicit restart after a changed chain. Move the launcher ahead of game initialization in a later pass. | Current caching stays safe. An unchanged install goes directly to the title. |
| First flight | START selects the displayed local journey. Keep the warning after START and before warp. | Nobody spends combat time reading or downloading. A return to a normal save skips the warning. |
| Daily notices | One quiet board on docking. Defer until after the Genesis lesson. | No overlay on flight, tutorials or timed hazards. |
| Market | **OPTIONAL, off by default.** Only show it inside the market on an explicit tap. | No change to prices or rewards without owner approval. |

## Route and ownership

Cold launch → mark → boot → content decision, if needed → accepted transfer and verification → activate → preload → title. Change Cover opens a side screen and returns to title. START on a fresh pilot → warning → Begin → warp → Player Bay. START on an existing pilot → warp → saved location. Loss → [recovery sequence](CINEMATIC.md) → Genesis lesson. First eligible station visit → bulletin → station. Market remains an ordinary station destination.

One foreground screen owns input. The coordinator accepts one transition per tap, disables its outgoing controls, consumes that pointer through UP, and ignores stale callbacks by launch ID. A back gesture on a child returns to its parent. On the title it exits normally. During transfer it offers Pause and return. Never silently accept data use, reset progress or start a fight. On background, stop motion and UI timers, detach views and retain the job state. Rebind by ID on recreation. After process death reconstruct from the installed chain, verified files and partial lengths.

**Art direction.** Use the cut corners and near-black navy of ModRefitScreen (#050B16), cyan navigational marks (#6AD0FF) and a single gold action (#E8B84A). Red belongs to threats. Place copy over an opaque left fade and keep the ship's silhouette clear on the right. The same radial ticks become the warp rings. Mockups use Barlow Condensed, Space Grotesk and DM Mono for hierarchy. Use the closest shipped fonts with Spanish glyphs for production, and remeasure before adopting new fonts. Keep controls inside system and cutout insets, at least 48 dp high and 16 sp for body text. At 16:9 crop background bleed only, shrink the art region, wrap labels, and scroll long lists. Respect large fonts and reduced motion. Convey progress, selection and errors in text as well as colour. Give the focused button and all icon actions accessible labels.

Art keys below are lossless WebPs in `work/modart/` unless marked as pack assets. Rings, stars, fades, marks and streaks are drawn geometry. The review frames use tinted `work/packart/modart/bg_nebula_1..3.webp` behind the ships. On first boot, use the APK starfield and a soft radial colour wash until those textures are active. Never require a pack to describe, fetch or repair that pack. Never put review PNGs in the APK.

## 01 · Studio mark

[Open the splash](mockups/01-splash.png) · 1.2 s cold, skippable after 0.4 s. Skip entirely on warm resume, installer return and Genesis handoff. The dark red Corvette (`orig_player_ship_corvette`) sits inside a radar dial. Fade in over 180 ms and carry its line into the next bar. The proposed team name “Corsair Mod Team” is a proper name in both languages. No sound before audio settings are read.

## 02 · Boot

[Open the boot screen](mockups/02-boot.png) · Frame the Bloodforge (`cap_reaver`, `emblem_reaver`) close enough to see the furnace. The caption identifies its home sector, not the encounter map. Show immediately, no artificial wait. Work locally first. Mark completed steps only, with a moving segment while an indeterminate check runs. Offer offline play by 4 s if the silent check stalls. A late response updates the Updates badge and never steals focus.

| EN | ES |
|---|---|
| Crimson Reavers · Bloodforge · Flagship / Pirate Bay | Crimson Reavers · Bloodforge · Nave insignia / Pirate Bay |
| Reading local files | Leyendo archivos locales |
| Checking installed packs | Verificando paquetes instalados |
| Checking for updates | Buscando actualizaciones |
| Offline · Use local files | Sin conexión · Usar archivos locales |

## 03–04 · Content and download

[Open the decision](mockups/03-content.png) · [Open transfer progress](mockups/04-download.png)

Replace the automatic update alert with this page. If there is nothing to install, skip both frames. The full art set requires every listed pack in manifest order. The offline game is always playable. Show localized pack descriptions, file sizes, remaining network bytes, required free space and actual usable space. On a metered network require a second tap with the byte quote. On insufficient space disable Download and show the shortage. Recheck on return from system settings.

**Choice.** Download holds the player on this page through validation. Play with built-in art chooses the minimal set without deleting packs. If a working chain is already active, offer “Play with installed art” instead. An explicit built-in-only choice after activation uses the existing safe-mode/restart path. For a newer APK, show the installer quote and the subsequent packs quote separately. Follow the existing APK or patch path and Android consent first, then replan for the installed build. Installer cancellation returns to the choice.

**Progress.** A checkmark means the ZIP passed validation. The current row shows bytes and a thin bar. Keep the list anchored to the active row unless manually scrolled. The example shows 54 + 16 of 128 MB, or 54.69% rounded to 55%, and a half-full second row. On resume show retained bytes in the full progress denominator and label the smaller network remainder separately. Update at most four times per second. At 100% bytes, switch to Verifying, then Applying. Only a committed and active chain is Ready. Never advance on a timer.

**Recovery.** Implement Pause as cooperative cancellation at a safe stream boundary. Close the stream, retain the partial, return to the choice, and replan on Resume. No pause during the chain write. If offline, offer Resume when connectivity returns and an explicit local path immediately. A changed quote requires consent again. Refuse unsigned, older or damaged content, keep the last working set, and offer Retry or local play. A broken partial restarts just that file. Preserve Repair, Undo and Safe mode in Updates. Display rollback notices once, with the reason.

Rotate `crimson_throne` and `cap_spartan` every 9 s with a 350 ms crossfade. Keep only one decoded cover on low memory, use a cut there and a still in reduced motion. Freeze while reading an error. The tip never replaces transfer status.

| EN | ES |
|---|---|
| Content · Art packs · Wi-Fi connected | Contenido · Paquetes gráficos · Wi-Fi conectado |
| Hull refits / Flagship wrecks / Ability effects / Debris & salvage | Mejoras de naves / Restos de naves insignia / Efectos de habilidades / Escombros y rescate |
| {x} MB download · {y} MB free required | Descarga de {x} MB · Se requieren {y} MB libres |
| {x} GB free · Mobile data may cost extra | {x} GB libres · Tu operador podría cobrar por los datos móviles |
| Download / Play with built-in art / Play with installed art | Descargar / Jugar con gráficos básicos / Jugar con gráficos instalados |
| Use {x} MB of mobile data? / Use data / Cancel | ¿Usar {x} MB de datos móviles? / Usar datos / Cancelar |
| Installing art packs · Downloading {i} of {n} · Total | Instalando paquetes gráficos · Descargando {i} de {n} · Total |
| Pause / Resume / Retry / Pause and return | Pausar / Reanudar / Reintentar / Pausar y volver |
| Resume from this device · {x} MB left | Puedes reanudar en este dispositivo · Quedan {x} MB |
| Free another {x} MB / Connection lost / Verification failed | Libera {x} MB más / Se perdió la conexión / Falló la verificación |
| Verifying / Applying / Ready / Restart to apply | Verificando / Aplicando / Listo / Reiniciar para aplicar |
| Game update / Content after installation / Repair / Undo / Safe mode | Actualización del juego / Contenido tras instalar / Reparar / Deshacer / Modo seguro |
| Crimson Reavers · Crimson Throne | Crimson Reavers · Crimson Throne |
| A Reaver hull bleeds in battle. Its crew steals back hull with every hit. | En combate, las naves Reaver pierden integridad del casco y la recuperan al acertar disparos. |
| Spartan Republic · SRS Aegis | Spartan Republic · SRS Aegis |
| The Aegis shields its allies. Circle around to reach its exposed stern. | La Aegis protege a sus aliados. Rodéala para atacar la popa expuesta. |

## 05 · Resource preload

[Open flight check](mockups/05-preload.png) · `poi_outpost_2` and `orig_player_ship_corvette` illustrate the departure point. The outpost is cover art only. The arena has no station. Show after 200 ms of actual work, otherwise go straight to title. Count four groups, each finished or replaced by a working fallback. Warm the title cover, common HUD and station icons, selected pilot hull with weapons, and first-sector enemy and background. For the prologue select the Corvette, Bloodforge and its turret. For a returning pilot select the saved sector. No full pack scan here. Reuse a bounded bitmap cache and release the previous hero before decoding the next.

| EN | ES |
|---|---|
| Flight check · First flight · Player Bay | Revisión de vuelo · Primer vuelo · Bahía del piloto |
| Preparing your Corvette / Preparing {ship} | Preparando tu Corvette / Preparando {ship} |
| {i} of 4 · Cover / Interface / Ship textures / Sector | {i} de 4 · Portada / Interfaz / Texturas de naves / Sector |

## 06–07 · Title and cover picker

[Open the title](mockups/06-title.png) · [Open Change Cover](mockups/07-cover.png)

Hold until a deliberate tap. START runs the selected route shown above it. With no pilot, show New game and hide the duplicate secondary action. With a save, default to Continue and show its sector, level and hull. A New game tap previews a reset with Cancel focused. Require separate confirmation through the existing reset path. If no safe reset entry is available, leave the action disabled. Never clear progress as a consequence of inspection, load failure, preview or Back. A corrupt save goes to recovery before New game can be selected.

The returning-pilot example uses `work/packart_stages/modart/leviathan_stage5.webp` with two `spartan_frigate_1` escorts. Default first-run artwork uses `poi_base_spartan` and those escorts, distinct from the Reaver boot. The picker previews `mantis` plus `emblem_spartan`. Show only owned hulls from the real pilot's availShips, using the highest earned form whose art resolves, with the base hull as fallback. No temporary prologue unlocks, test profiles or private hulls leak into another profile. Store a stable art key per pilot when Use Cover is tapped. A missing or sold hull resets to the default. Preview changes in 200 ms, never change flight equipment or refit state.

Settings and Credits open their existing activity destinations. Updates reuses 03–04 with maintenance actions. Co-op uses the normal lobby after a save and matching content are ready. Explain any lock, never start a session in the prologue. Keep progress local. An optional later Settings feature could export a consistent snapshot via Android's document picker after save and journal settlement. Exclude keys, installation IDs, packs, temporary profiles and prologue state. Validate version and integrity before any restore, preserve a rollback copy and respect ModSaveSig multiplayer protections. Do not ship an importer until this path has been tested.

| EN | ES |
|---|---|
| Local save · Genesis · Level {n} · {ship} | Partida local · Génesis · Nivel {n} · {ship} |
| Start / Continue / New game | Iniciar / Continuar / Nueva partida |
| Replace your local game? / Cancel / Replace | ¿Reemplazar tu partida local? / Cancelar / Reemplazar |
| Settings / Updates / Co-op / Credits | Ajustes / Actualizaciones / Cooperativo / Créditos |
| Finish the prologue first / Export save | Completa el prólogo primero / Exportar partida |
| Title art / Change cover / Unlocked | Arte de portada / Cambiar portada / Desbloqueadas |
| Preview / In use / Use cover / Back | Vista previa / En uso / Usar portada / Volver |

## 08–09 · Warning and departure

[Open the proposed warning](mockups/08-warning.png) · [Open the warp frame](mockups/09-warp.png)

The fresh or replay route frames `orig_player_ship_corvette` beneath `cap_reaver` and `emblem_reaver`. The static 02:00 describes the objective. Nothing counts down until entry. This is a proposed full-screen skin for Task 2's native card. Replace that presentation when integrated so Begin is requested once. On a returning save, START goes directly to warp.

Begin locks new input. Stretch the radial ticks over 180 ms, accelerate additive streaks toward the edge for 300 ms, dissolve into the matching ship for 170 ms. Use the selected hull or Corvette and short GL strips. No shader or full-frame blur needed. Reduced motion uses a 150 ms crossfade. If loading lags, hold the last dimmed frame with “Entering {sector}” / “Entrando a {sector}”. Release the gate only once the sector can draw. The existing prologue swap must still happen at preFrame, outside physics.

| EN | ES |
|---|---|
| Prologue · Distress signal · Player Bay | Prólogo · Señal de auxilio · Bahía del piloto |
| The bounty was a trap. The Bloodforge blocks your escape. | La recompensa era una trampa. La Bloodforge bloquea la salida. |
| Keep your distance and dodge the ram. Hold out for two minutes. | Mantén la distancia y esquiva la embestida. Resiste dos minutos. |
| Begin / Move out of the red lane before the ram. | Comenzar / Sal de la trayectoria roja antes de la embestida. |

## 10 · Station notices

[Open the notice board](mockups/10-notice.png) · Use `poi_outpost_1` or the current station portrait. Slide in over 180 ms when StationActivity is ready. No timeout. Auto-open once per pilot, local date and installed build on the first safe docking. Record a successful display, suppress repeats within a session, and let “Don't show today” persist across restarts. A new build can show once even on that date. Always allow manual access. Defer during tutorials, active encounters, mission dialogs and co-op synchronization. Never pause peers for a bulletin.

Load short bilingual notes packaged for the running build. Capture a read-only game-thread snapshot of ModEvents.kind, remaining time, sector, ModCcef.chase() and available local bounties. Refresh on return and omit stale timers. Show the actual distress, bounty or salvage event only in its sector. A CCEF pursuit describes the pilot's situation. Never invent a galaxy-wide schedule or create a mission from the bulletin. Empty states keep it useful offline.

| EN | ES |
|---|---|
| Station · Local bulletin · Notice board | Estación · Boletín local · Tablón de avisos |
| Flight changes · The Bloodforge now signals its ram before charging. | Cambios de vuelo · La Bloodforge ahora avisa antes de embestir. |
| Sector events · No active distress calls in this sector. | Eventos del sector · No hay señales de auxilio en este sector. |
| Distress call / Salvage race / Bounty target · {sector} · {time} | Señal de auxilio / Carrera de rescate / Objetivo con recompensa · {sector} · {time} |
| CCEF sweeps · No pursuit reported. / Pursuit in progress | Operativos de la CCEF · Sin persecuciones registradas. / Persecución en curso |
| Bounties · Check the mission board for local contracts. | Recompensas · Consulta los contratos locales en el tablón de misiones. |
| Don't show today / Enter station | No mostrar hoy / Entrar a la estación |

## 11 · OPTIONAL market pick

[Open the market example](mockups/11-market.png) · **Requires a separate owner decision.** Do not insert a modal after notices. A market shelf can feature one normally stocked weapon per local week, at 10% off, paid entirely in credits. The example uses `icon_railgun` at Replex in Ventohigh and the light tier from ModWeapons, 30,000 → 27,000 cr. No external purchase or account. Review purchase opens the usual confirmation, Back leaves without charge. Recheck the station, item, available stock, price, balance and inventory capacity atomically at confirmation. Limit to one per pilot/week, never allow a clock rollback to grant a second discount, and keep resale below purchase cost. If that cannot be guaranteed, omit the feature.

| EN | ES |
|---|---|
| Market · Balance · This week · 10% off | Mercado · Saldo · Esta semana · 10% de descuento |
| Light railgun · Long range. Heavy shots. Slow reload. | Cañón de riel ligero · Gran alcance. Disparos potentes. Recarga lenta. |
| Review purchase / Back / Insufficient credits | Revisar compra / Volver / Créditos insuficientes |

## Integration notes for the implementer

1. **Place the gate early.** The inspected path is activity.Main, with SplashscreenDisplayer on MainView. CommonActivity.onCreate reaches ModLang.apply → ModUpdate.front/onActivity. Main.onCreate builds Game, loads disk state, unsets firstStart, invokes ModIntro.firstStart, seeds GENESIS_TUTORIAL and loads the last level. An alert drawn over that sequence cannot own the game loop. Make a launcher or an early Main controller the only owner before Game creation and before first-start mutation. Keep the auto-check and panel mutually exclusive. The Task 2 waiting flag bridges today's updater restart only.
2. **Keep verification intact.** Separate ModUpdate.fetch, Plan, Packs, execute, runContent and the Progress callback from prompt/show/fill. Pass immutable progress snapshots to the UI. Verify the signature, sequence, build, API, size, SHA and ZIP allowlist before committing. Keep chain order and rollback. Use the updater's byte and space quote functions. Space includes remaining bytes plus each missing full file and the 20 MiB margin. For 128 decimal MB with no partial this rounds up to 276.98 MB. Never substitute the review numbers.
3. **Respect process lifetime.** Today ModContent.ensure is synchronized and one-shot. It opens ZIPs and builds the index, removals, IDs and co-op chain key. ModUpdate.runContent calls setChain, writes the next active chain and sets restartNeeded. A second ensure is a no-op. Art names, textures, text, balance tables and audio can already be cached. Use the existing explicit restart, carry the intended screen, verify the actual key on return, and stop retry loops on rollback or safe mode. APK installation always follows Android's replacement lifecycle.
4. **Route to one activation later.** For no extra pack restart, isolate a launcher that reads APK-only resources and local UI strings. Split file planning from ModContent.dir and other helpers that call ensure. Audit application, locale, crash-guard and static initializers for early overlay reads. Stage and verify the chosen chain before the first ensure in the game process. If any reader started, fall back to the restart path. Never reset ready under active consumers. Preserve pause accounting and the co-op key check. Use the live ModContent constants, 45 s to confirm and rollback on the next start after two unconfirmed foreground crashes. Delay activation until the game can exercise the chain so the launcher cannot confirm it simply by idling. Keep the post-loss player in the game process as described in the storyboard.
5. **Preload within budget.** Use ModArt.decode for bounded UI bitmaps. After lazy textures and appCtx exist, prefetch only registered names. The existing queue caps at six and MAX_READY is three. Prefetch may silently do nothing. Do not wait on every enqueue. Upload on the GL thread, stagger large uploads and requeue after context loss. Release old bitmaps on trim. Keep the launch UI out of the game save.
6. **Verify on hardware.** Try slow/offline startup, refused mobile data, a full disk, interrupted download, malformed or superseded manifest, successful and cancelled installer, safe mode, rollback, activity recreation, GL loss, language change and repeated START. Compare active art and join keys with an unchanged install. Confirm fresh, returning, replay and restored saves, no overlapping windows and no charged combat time before Begin. Check both languages at 16:9 and 19.5:9, large fonts and Low quality.
