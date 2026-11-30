# AI Cinema Skills — Indian Blockbuster Pipeline (Seedance 2.5)

A public, open-source **Image-First, Video-Second AI Cinema Production Pipeline** packaged as root-level [Agent Skills](https://agentskills.io) for **Indian big-budget blockbuster filmmaking** using **Seedance 2.5**.

Each skill lives inside `skills/` so universal skill installers (`npx skills add`, Claude Code, Antigravity, Cursor, Codex, OpenCode) can auto-discover and install them cleanly.

---

## Install

List all available skills in this repository:
```bash
npx skills add dipendud4s/desi-blockbuster-skills --list
```

Install all four pipeline skills:
```bash
npx skills add dipendud4s/desi-blockbuster-skills
```

Or install an individual department skill:
```bash
npx skills add dipendud4s/desi-blockbuster-skills --skill writer
npx skills add dipendud4s/desi-blockbuster-skills --skill designer
npx skills add dipendud4s/desi-blockbuster-skills --skill director
npx skills add dipendud4s/desi-blockbuster-skills --skill editor
```

---

## Pipeline Architecture (Image-First, Video-Second)

```mermaid
flowchart LR
    W["1. writer\nbeats.json\n(6-10s Beats & Cues)"] --> D["2. designer\nassets.json\n(3-Panel Sheets & Empty Plates)"]
    D -->|"Pre-Video QA Gate"| DIR["3. director\nSeedance 2.0 Prompts\n(@Image/@Video Bindings)"]
    DIR -->|"480p Draft -> 1080p Final"| E["4. editor\nNLE Master Cut\n(LUT + 4-Stem Foley & Drop)"]
```

| Stage | Skill | Responsibility | Key Reference |
|---|---|---|---|
| **1. Story & Pacing** | [`writer`](skills/writer/SKILL.md) | Breaks loglines or references into 6–10s beats (`Setup → Escalation → Elevation/Payoff`) with Indian blockbuster pacing and audio-drop cues. | [`beats-schema.md`](skills/writer/references/beats-schema.md) |
| **2. Image-First Design** | [`designer`](skills/designer/SKILL.md) | Generates neutral-grey 3-panel character sheets (`CHAR_*`) and empty location plates (`LOC_*`) before any video generation. | [`asset-schema.md`](skills/designer/references/asset-schema.md) |
| **3. Video-Second Direction** | [`director`](skills/director/SKILL.md) | Translates locked beats + plates into timed multi-shot Seedance 2.0 prompts with explicit `@Image`/`@Video` bindings and 480p→1080p gating. | [`seedance-syntax.md`](skills/director/references/seedance-syntax.md) |
| **4. Post & Sound** | [`editor`](skills/editor/SKILL.md) | Assembles rendered clips, applies blockbuster DI/LUT grades, builds 4-stem Foley/SFX/Score mixes, and locks frame-accurate music drops. | [`edit-template.md`](skills/editor/references/edit-template.md) |

---

## Repository Structure

```text
/
├── README.md                          # Public documentation, workflow diagram & install guide
├── LICENSE                            # MIT License
└── skills/
    ├── writer/
    │   ├── SKILL.md
    │   └── references/
    │       ├── beats-schema.md        # JSON schema, event budgets & Writer Critic checklist
    │       ├── formulas-by-length.md  # Beat budgets for 5s, 15-30s, 45-60s & 90-150s films
    │       └── genre-playbooks.md     # Mass Action, Mythological, Period War, Noir & Comedy
    ├── designer/
    │   ├── SKILL.md
    │   └── references/
    │       ├── asset-schema.md        # 3-panel & faceless mannequin sheets, empty plates, assets.json
    │       └── user-image-guide.md    # Normalizing user selfies, group crops, props & aspect ratios
    ├── director/
    │   ├── SKILL.md
    │   └── references/
    │       ├── seedance-syntax.md     # Single-paragraph <=350w Seedance 2.5 template & recovery
    │       ├── shot-grammar.md        # Camera moves, framings, reveal orders & fight staging
    │       └── platform-runbook.md    # Higgsfield (@image1), Runway (@Image 1) & Run Sheets
    └── editor/
        ├── SKILL.md
        ├── references/
        │   └── edit-template.md       # NLE tracks, Indian blockbuster LUTs & Silence-to-Drop
        └── scripts/
            ├── frame_sheet.sh         # FFmpeg 3x3 contact-sheet QA generator
            └── join_clips.sh          # FFmpeg concat & audio mux script
```

---

## License

MIT — see [LICENSE](LICENSE).
