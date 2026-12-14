# BBSC Reworked

> **⚠️ AI-GENERATED WARNING:** This fork was developed **100% by AI** — including its code, documentation, and this README. It has not been manually reviewed or play-tested by a human. Review and test it yourself before using it, especially with existing saves.

Reworked fork of **Bring back space casino** maintained by [et3ytg45](https://github.com/et3ytg45), based on the original v1.0.2 by Subject314159 (GNU GPLv3).

- GitHub: https://github.com/et3ytg45/bbsc-reworked
- Original mod portal page: https://mods.factorio.com/mod/bring-back-space-casino

The fork uses the shortened internal mod name (`bbsc-reworked`) and is a separate mod entry from
the original (`bring-back-space-casino`). Keep that in mind for existing saves.

---

## How to report a bug (super easy)

### Option 1 — Open a GitHub Issue (easiest)
1. Click here: https://github.com/et3ytg45/bbsc-reworked/issues/new
2. Give it a short title, for example: `Casino not working on 2.1.25`.
3. In the big text box, tell us:
   - Your Factorio version (for example `2.1.25` or `2.1.27`).
   - Your BBSC Reworked version (for example `1.0.4`).
   - What you did and what happened.
   - What you expected to happen instead.
   - A screenshot or the Factorio log if you can (optional).
4. Click **Submit new issue**. That's it.

You can also open the Issues tab directly from the repository page:
https://github.com/et3ytg45/bbsc-reworked/issues

### Option 2 — Send a Pull Request (if you already fixed something)
1. Fork the repository: https://github.com/et3ytg45/bbsc-reworked/fork
2. Make your fix in your fork.
3. Open a Pull Request here: https://github.com/et3ytg45/bbsc-reworked/pulls
4. In the description, briefly explain what you changed and why.

Pull requests are just as welcome as issues — pick whichever is easier for you.

### Copy-paste bug report template (for humans and AI assistants)

Copy the block below into the issue text box and fill in what you know. You do not need to fill in every line — the first four items are the most helpful.

```markdown
### Bug report

- **Reported by:** Human / AI assistant (say which)
- **Factorio version:** (example: 2.1.25 stable or 2.1.27 experimental)
- **BBSC Reworked version:** (example: 1.0.4)
- **Other mods enabled:** (list them, or "none")

**What happened:**
(Describe the problem in one or two sentences.)

**Steps to reproduce:**
1.
2.
3.

**Expected result:**
(What should have happened?)

**Actual result:**
(What happened instead?)

**Error messages / log / screenshot:**
(Paste any error text here, or attach a screenshot or `factorio-current.log`.)

**Save file or blueprint (optional):**
(Attach if it helps reproduce the issue.)

**Extra notes:**
(Anything else that might help, such as whether you are using quality modules in reprocessing or crushing crushers, your productivity research level, or whether another mod changes asteroid recipes.)
```

---

## What this rework changes

### 1. Space casino restored

Factorio 2.1.7 disabled quality modules in the three asteroid reprocessing recipes by setting
`allow_quality = false`. Like the original mod, this fork sets `allow_quality = true` on:

- `metallic-asteroid-reprocessing`
- `carbonic-asteroid-reprocessing`
- `oxide-asteroid-reprocessing`

This is done in `data-final-fixes.lua` so it runs after other mods have modified recipes.

### 2. Legendary output per legendary asteroid chunk consumed now matches Factorio 2.0

In vanilla 2.1, the six asteroid crushing recipes were changed in two ways that affect how much
legendary raw material you get from each legendary asteroid chunk:

| Crushing recipe group | Factorio 2.0 | Vanilla 2.1 | This rework |
|---|---|---|---|
| Normal crushing (`metallic` / `carbonic` / `oxide`) — returned same chunk | 20% chance | 30% chance | **20% chance restored** |
| Advanced crushing (`advanced-*`) — returned same chunk | 5% chance | 10% chance | **5% chance restored** |
| Productivity on returned chunk | Productivity multiplies it like any other output | Lossy catalyst: `ignored_by_stats = 1` also makes `ignored_by_productivity` default to 1, so the returned chunk is excluded from productivity bonus crafts | **Lossy-catalyst markings removed; productivity affects returned chunks again** |

The mod edits all six crushing recipes in `data-final-fixes.lua`:

- Restores the returned chunk's `independent_probability` to `0.20` for normal crushing and
  `0.05` for advanced crushing.
- Clears `ignored_by_stats` from the asteroid-chunk ingredient and the returned-chunk product, and
  clears `ignored_by_stats` / `ignored_by_productivity` from that product, restoring the 2.0
  productivity behavior.

With that, for any total crushing productivity bonus `P` (productivity modules + Asteroid
productivity research, capped at +300%), the expected legendary primary output per legendary
asteroid chunk consumed is identical to Factorio 2.0:

```
Normal crushing:   O × (1 + P) / (1 − 0.20 × (1 + P))
Advanced crushing: O × (1 + P) / (1 − 0.05 × (1 + P))
```

where `O` is the base primary output per craft (20 iron ore, 10 carbon, 5 ice, 10 iron + 4 copper,
5 carbon + 2 sulfur, or 3 ice + 2 calcite).

Example values for legendary iron ore from normal metallic crushing per legendary metallic chunk
consumed:

| Total productivity `P` | Vanilla 2.0 | This rework (2.1) | Vanilla 2.1 without rework |
|---:|---:|---:|---:|
| 0% | 25.00 | **25.00** | 28.57 |
| 100% | 66.67 | **66.67** | 57.14 |
| 300% (cap) | 400.00 | **400.00** | 114.29 |

The same restoration applies to:

- **Legendary calcite** from `advanced-oxide-asteroid-crushing` (base 2 calcite per craft).
- **Legendary carbon and sulfur** from normal/advanced carbonic crushing, and therefore
  **legendary coal** made via `coal-synthesis` (5 carbon + 1 sulfur + water → 1 coal).
- **Legendary iron ore** from normal or advanced metallic crushing.

### What is intentionally not changed

- Reprocessing recipes keep 2.1's `shared_probability` result table (still 0.8 expected returned
  chunks per craft, but at most one chunk per craft instead of 2.0's independent multi-chunk
  rolls). The expected legendary-chunk production rate is unchanged; this only affects variance.
- Quality module stats, Asteroid productivity research values, coal synthesis, and all other
  recipes are untouched.
- Quality modules in final crushing crushers still cannot raise an already-legendary chunk
  further; the rework only changes the crushing yield/productivity behavior described above.

---

# Original description

A long time ago in a galaxy far, far away, there was an Engineer who built a wonderful space casino. Perfectly balanced, as all things should be. But that all changed when the Factorio developers released version 2.1...

This mod returns the option to allow quality modules in the asteroid reprocessing recipes.

---

# Known issues

- None, feel free to open a bug report

# Roadmap

- Make this mod awesome

# Collaborations welcome

- Start a discussion with your ideas
- Report issues under discussions
