# AI-HANDOFF — BBSC Reworked (Factorio mod)

**Last updated:** 2026-12-14  
**Repository:** https://github.com/et3ytg45/bbsc-reworked  
**Local working copy:** `F:\rea\Factorio\Mods\Bring-back-space-casino-Reworked`  
**Current version:** `1.0.4`  
**License:** GNU GPLv3 (original mod by Subject314159; reworked fork by et3ytg45)

> **Public warning that must stay in README.md:** This fork was developed **100% by AI** and has not been manually reviewed or play-tested by a human.

---

## 1. What this mod is

A Factorio 2.1 fork of **Bring back space casino** (original internal name `bring-back-space-casino`, original mod portal: https://mods.factorio.com/mod/bring-back-space-casino).

It does two gameplay things in `data-final-fixes.lua`:

1. **Re-enables the Space Casino:** sets `allow_quality = true` on:
   - `metallic-asteroid-reprocessing`
   - `carbonic-asteroid-reprocessing`
   - `oxide-asteroid-reprocessing`

2. **Restores Factorio 2.0 asteroid crushing recipes** so legendary raw-material output per legendary asteroid chunk consumed matches 2.0, for all six crushing recipes:
   - normal: `metallic-asteroid-crushing`, `carbonic-asteroid-crushing`, `oxide-asteroid-crushing`
   - advanced: `advanced-metallic-asteroid-crushing`, `advanced-carbonic-asteroid-crushing`, `advanced-oxide-asteroid-crushing`

   Specifically:
   - Restores returned same-chunk `independent_probability` to **0.20** (normal) and **0.05** (advanced). Vanilla 2.1 had raised these to 0.30 and 0.10.
   - Removes the lossy-catalyst markings from the asteroid-chunk ingredient and returned-chunk product (`ignored_by_stats = nil`, `ignored_by_productivity = nil`, plus clearing `probability` / `shared_probability` and setting `independent_probability`). This makes productivity bonus crafts include the returned asteroid chunk again, as in 2.0. In vanilla 2.1, `ignored_by_productivity` defaults to `ignored_by_stats = 1`, which excludes the chunk from productivity.

Expected legendary output per legendary asteroid chunk consumed after this mod:

```
Normal crushing:   O × (1 + P) / (1 − 0.20 × (1 + P))
Advanced crushing: O × (1 + P) / (1 − 0.05 × (1 + P))
```

`O` = base primary output per craft; `P` = total productivity bonus (modules + Asteroid productivity research), capped at +300%.

Example (normal metallic crushing, iron ore): P=0% → 25.00; P=100% → 66.67; P=300% → 400.00. This now equals vanilla 2.0.

### Intentionally not changed

- Reprocessing recipes still use 2.1 `shared_probability` (0.40 self / 0.20 other A / 0.20 other B / 0.20 nothing; max one chunk per craft, expected 0.8 chunks/craft). Vanilla 2.0 used independent rolls (could return 2–3 chunks in one craft, same expected 0.8). This changes variance, not expected legendary-chunk output.
- Quality module stats, quality-chain probabilities, Asteroid productivity research values, coal synthesis, and all other recipes are untouched.
- Quality modules in final crushing crushers cannot raise an already-legendary chunk further (legendary is max quality).

---

## 2. Repository / release state

- **GitHub repo:** https://github.com/et3ytg45/bbsc-reworked (renamed from `Bring-back-space-casino-Reworked`; old URL redirects)
- **Branch:** `main`
- **Current files at repo root:**
  - `info.json` — internal name `bbsc-reworked`, version `1.0.4`, title `BBSC Reworked`, author `et3ytg45`, `factorio_version` `2.1`, dependencies `base >= 2.0`, `space-age`, `quality`
  - `data-final-fixes.lua` — gameplay code described above
  - `README.md` — AI warning, feature docs, bug-report guide + copy-paste template
  - `AI-HANDOFF.md` — this file
  - `changelog.txt` — 1.0.4 / 1.0.3 / 1.0.2 / 1.0.1 / 1.0.0
  - `LICENSE` — GPLv3 full text
  - `thumbnail.png` — 144×144 original artwork with diagonal yellow-on-black **REWORKED** banner running bottom-left to top-right
  - `locale/en/en.cfg` — empty locale file (from original)
- **Releases:**
  - `v1.0.4`: https://github.com/et3ytg45/bbsc-reworked/releases/tag/v1.0.4 — asset `bbsc-reworked_1.0.4.zip` (SHA-256 `1b65a8fef52cb2d620c39b0d1fb9a299062213c5bcbc65d30414536c0cdecc18`)
  - `v1.0.3`: https://github.com/et3ytg45/bbsc-reworked/releases/tag/v1.0.3 — asset `bbsc-reworked_1.0.3.zip` (asset later replaced with updated thumbnail; SHA-256 `7719d92db7a4a31bac297591de18786a11da5135cf5b56b09bb76458457b109e`)
- **Zip layout:** root folder must be `<internal_name>_<version>/` (currently `bbsc-reworked_1.0.4/`) containing `info.json`, `data-final-fixes.lua`, `README.md`, `AI-HANDOFF.md`, `changelog.txt`, `LICENSE`, `thumbnail.png`, `locale/en/en.cfg`.
- **Local untracked folder:** `Builds/` contains a downloaded copy of `bbsc-reworked_1.0.4.zip`; it is untracked and should not be committed unless explicitly requested.
- **Build helper:** `F:\rea\.temp\build_release_zip.py` reads `info.json` and creates `F:\rea\.temp\release\<name>_<version>.zip` with the correct top-level folder. (Temporary local file, not part of repo.)

---

## 3. Mod portal status (important)

- Live mod portal entry: https://mods.factorio.com/mod/bbsc-reworked (portal owner account: **Damagedxd**; GitHub account: **et3ytg45**).
- At last check (2026-12-14), the live portal listing had **version 1.0.3** with the **old original thumbnail** and an older archive (SHA-1 `b75ddd7bef46d6a4f810bbefb89f785078c9fc33`), because an earlier 1.0.3 build was published there before the thumbnail update.
- GitHub **v1.0.4** was created specifically so the newer archive (with new diagonal REWORKED thumbnail) can replace/update the portal listing.
- No Factorio portal credentials are stored or available to the AI; browser control was declined by the user. Do not assume portal publishing can be done programmatically.
- Keep public README/release notes focused on users. Do **not** put internal publishing checklists or portal-upload wording in public-facing docs; the user wants that kept private.

---

## 4. Known bugs / limitations / unverified areas (remaining work)

1. **No in-game testing performed by AI**
   - The Lua was **not executed inside Factorio** during development. It was checked against official Factorio 2.1.25/2.1.27 prototype data and Lua API docs, and the zip was structurally verified, but no actual game load/save test or gameplay test was run.
   - Highest-priority verification: load Factorio 2.1.25/2.1.27 with only `bbsc-reworked` enabled, confirm no prototype errors in `factorio-current.log`, confirm quality modules can be inserted into crushers running all three reprocessing recipes, confirm crushing recipes show restored 20%/5% returns and productivity scales returned chunks, and check for runtime/prototype warnings.
   - Cross-check with quality module tiers (normal/legendary), productivity modules, Asteroid productivity research, and coal synthesis.

2. **Portal listing still behind GitHub v1.0.4**
   - Live portal was showing v1.0.3 old thumbnail at last check. The new v1.0.4 GitHub release includes the updated thumbnail; once the user publishes 1.0.4 on the portal, verify the public page displays the new thumbnail and changelog.

3. **Reprocessing result distribution intentionally differs from 2.0**
   - 2.1 `shared_probability` remains (mutually exclusive outcomes, max 1 chunk/craft) instead of 2.0 independent probability rolls (possible 2–3 chunks in one craft). Mean is still 0.8 returned chunks/craft and expected legendary rate matches, but variance/burstiness differs. If exact 2.0 distribution is wanted, convert reprocessing recipes' returns to independent probabilities 0.4/0.2/0.2 and test carefully.

4. **Compatibility / load-order risk**
   - Code runs in `data-final-fixes` and overwrites crushing recipe fields unconditionally. Another mod that edits asteroid crushing recipes earlier will be overridden; another mod that runs later in `data-final-fixes` could override this mod. No conflict declarations or configurable settings exist.
   - Internal name is `bbsc-reworked` (changed from original `bring-back-space-casino`). It is a separate mod from the original; saves depending on original internal name will not automatically use this fork, and enabling both together is unnecessary and may cause load-order ambiguity.

5. **Schema/version fragility**
   - Assumes Factorio 2.1 fields: `allow_quality`, `independent_probability`, `ignored_by_stats`, `ignored_by_productivity`, recipe `ingredients`/`results`. A future Factorio prototype change could require updating `data-final-fixes.lua`; `info.json` is pinned to `factorio_version = "2.1"`.

6. **Thumbnail tooling not in repo**
   - Thumbnail was generated locally with Pillow (`F:\rea\.temp\make_thumbnail.py`) from `F:\rea\.temp\original-thumbnail.png` (original mod portal asset). If thumbnail needs regeneration and temp files are gone, recreate script/artwork; currently final `thumbnail.png` is committed.

7. **Minor stats side effect**
   - Clearing `ignored_by_stats` from crushing chunk ingredients/returns restores 2.0 behavior but also changes production-statistics display for those chunks (they are counted again rather than hidden as catalyst). Expected for 2.0 parity; note if a user reports statistics differences.

---

## 5. Evidence / analysis references (local workspace)

These are outside the GitHub repo but useful context on this machine:

- `F:\rea\Factorio\Difference\mods\Findings\Space_Casino_mods_findings.md` — original mod comparison and vanilla 2.0 vs 2.1 recipe analysis.
- `F:\rea\Factorio\Difference\mods\Findings\Legendary_rate_analysis.md` — expected-value math for legendary output per chunk.
- `F:\rea\Factorio\Difference\mods\Findings\Simulation_results_legendary_raw_materials.md` — Monte Carlo simulation results for legendary iron ore, calcite, coal with quality modules in crushers.
- `F:\rea\.temp\casino_simulation.py`, `simulation_results.json` — simulation code/results.
- Vanilla prototype snapshots under `F:\rea\.temp\extracted\factorio-data-2.0.77` and `factorio-data-2.1.27`.
- Official sources:
  - Factorio 2.1.7 changelog: https://wiki.factorio.com/Version_history/2.1.0#2.1.7 and https://forums.factorio.com/viewtopic.php?t=134095
  - RecipePrototype docs: https://lua-api.factorio.com/latest/prototypes/RecipePrototype.html
  - ItemProductPrototype docs (`ignored_by_productivity` defaults to `ignored_by_stats`): https://lua-api.factorio.com/latest/types/ItemProductPrototype.html
  - Wube prototype data: https://github.com/wube/factorio-data (tags `2.0.77`, `2.1.25`, `2.1.27`)

---

## 6. Bug reporting / contribution workflow

- **Issues:** https://github.com/et3ytg45/bbsc-reworked/issues/new
- **Pull requests:** https://github.com/et3ytg45/bbsc-reworked/pulls
- `README.md` includes a copy-paste bug report template designed for both humans and AI assistants (reported-by, Factorio version, mod version, other mods, what happened, steps, expected/actual, logs/screenshot, save/blueprint, extra context).
- When triaging bugs, ask for Factorio version, mod version, other mods, log errors, and whether the issue is in reprocessing or crushing.

---

## 7. Guardrails for the next AI

- **Do not commit or push without explicit user permission.** The user requires being asked first and answering yes. (They have granted permission for specific past commits; always ask again for new ones unless they directly instruct commit/push in that turn.)
- Preserve the prominent **100% AI-developed warning** at the top of `README.md`.
- Do not add internal publishing/portal-upload checklists or wording to public docs or release notes.
- Keep internal name `bbsc-reworked` unless the user explicitly requests a rename; if renaming, update `info.json`, zip folder `<name>_<version>/`, README links, and release assets together.
- Before releasing, bump `version` in `info.json`, add `changelog.txt` entry, rebuild zip with correct root folder, verify contents/hash, commit/push, tag matching `vX.Y.Z`, attach zip to GitHub Release.
- Do not claim in-game testing unless it was actually performed.
