# Desi Blockbuster Skills 🎬

**Turn a simple story idea (and even your own photos) into high-retention 30s & 60s Indian blockbuster Reels, YouTube Shorts, and AI films.**

Think of this repository as a **4-person AI film crew** that lives inside your AI coding/chat assistant (Claude Code, Antigravity, Cursor, Codex, or OpenCode). Instead of guessing random AI video prompts and getting messy faces or boring pacing, these 4 skills guide your AI step-by-step like a real movie studio:

1. **Screen Writer (`screen-writer`)** — Plans a viral, high-retention story beat-by-beat (built around the **Sawtooth Arc** for 30s & 60s Shorts).
2. **Production Designer (`production-designer`)** — Creates consistent character & location reference images *before* any video is generated (so your hero's face and outfit don't morph mid-clip).
3. **Director** — Writes exact, camera-locked **Seedance 2.5** video prompts with 480p test drafts before 1080p finals.
4. **Editor** — Stitches your clips together, adds Indian blockbuster color grading, sound effects, and locks the music drop to the exact frame.

---

## Why "Image-First, Video-Second" + "Sawtooth Arc"?

- **Image-First, Video-Second:** If you ask an AI video tool to invent a character and animate them at the same time, faces and clothes change every shot. By locking reference images first (`production-designer`), your character looks like the *same person* across the entire film.
- **Sawtooth Arc for 30s & 60s Shorts:** On Instagram Reels and YouTube Shorts, slow movie intros make people swipe away. Our `screen-writer` skill uses a **multi-peak "sawtooth" curve**:
  - **0–5s:** Drops viewers straight into the middle of action already happening.
  - **5–15s:** Hits an immediate **first peak** (a shocking twist, contrast moment, or jaw-drop reveal) so viewers stay.
  - **15–60s:** Alternates quick breathers with bigger peaks all the way to a final blockbuster climax.

---

## Quick Setup (1 Minute)

Run this single command in your terminal to install all 4 film-crew skills:

```bash
npx skills add dipendud4s/desi-blockbuster-skills
```

Want to see what's inside first, or install just one role?

```bash
# List all skills
npx skills add dipendud4s/desi-blockbuster-skills --list

# Or install individual roles
npx skills add dipendud4s/desi-blockbuster-skills --skill screen-writer
npx skills add dipendud4s/desi-blockbuster-skills --skill production-designer
npx skills add dipendud4s/desi-blockbuster-skills --skill director
npx skills add dipendud4s/desi-blockbuster-skills --skill editor
```

---

## How to Use It (Step-by-Step Examples)

You don't need to know any code. Just open your AI assistant (like Claude Code, Antigravity, or Cursor) and talk to it in plain English. Here is a complete example of making a **60-second vertical (`9:16`) Mass Action Short**:

### Step 1: Plan the Story (`screen-writer`)
Give the AI your idea (and optionally attach a photo of yourself or a friend to cast as the hero).

> **You say:**
> *"Use the `screen-writer` skill. Make a 60-second vertical (9:16) Indian mass-action Short. Story: A lone man walks into a rain-soaked neon garage to rescue his brother's stolen bike from 10 armed goons. Use the attached photo `my_selfie.jpg` as the hero. Give me a high-retention sawtooth arc."*

**What you get:** A clean beat-by-beat script (`beats.json`) where `0–5s` drops straight into the standoff, `5–15s` hits a shocking first twist, and every 7-second clip has exact timing and music-drop cues.

---

### Step 2: Lock the Look (`production-designer`)
Before generating any video, ask the AI to prepare your character sheets and empty background plates.

> **You say:**
> *"Use the `production-designer` skill on `beats.json`. Keep my face from `my_selfie.jpg` consistent, design a 3-panel character turnaround sheet, and create empty location plates for the neon rain garage."*

**What you get:** Image prompts and a clean asset sheet (`assets.json`) for your hero, villains, props, and backgrounds—checked so nothing is missing before you spend credits on video.

---

### Step 3: Generate the Video Prompts (`director`)
Now turn your locked story + images into ready-to-paste **Seedance 2.5** prompts.

> **You say:**
> *"Use the `director` skill. Write Seedance 2.5 prompts for all beats using our locked character sheets and location plates. Start with 480p draft settings first."*

**What you get:** Copy-pasteable, camera-aware video prompts (with `@Image` references already wired up) for platforms like Seedance, Higgsfield, or Runway—so you can test cheaply at 480p and only upscale the best takes to 1080p.

---

### Step 4: Cut, Grade & Sync Music (`editor`)
Once you've rendered your video clips, let the editor assemble the final Short.

> **You say:**
> *"Use the `editor` skill. Stitch my clips in `scenes/`, apply a moody teal-and-amber blockbuster color look, and sync my music track so the bass drop lands on the hero's reveal."*

**What you get:** A ready-to-run assembly plan (plus helper scripts to inspect frames and join clips with FFmpeg) with 4-stem sound design (ambience, footsteps/hits, risers, and music drop).

---

## How the 4 Skills Work Together

```mermaid
flowchart LR
    W["1. screen-writer\nPlans 30s/60s Sawtooth Story\n(beats.json)"] --> D["2. production-designer\nLocks Faces, Outfits & Sets\n(assets.json)"]
    D -->|"Look Approved"| DIR["3. director\nWrites Seedance Video Prompts\n(480p Test → 1080p Final)"]
    DIR -->|"Clips Rendered"| E["4. editor\nStitches, Color Grades & Syncs Drop\n(Final Reel / Short)"]
```

| Role | Skill | What It Does in Plain English | Details |
|---|---|---|---|
| **1. Story & Pacing** | [`screen-writer`](skills/screen-writer/SKILL.md) | Turns your idea into punchy 5–10s scenes using the **Sawtooth Retention Arc** for 30s/60s Shorts. | [`formulas-by-length.md`](skills/screen-writer/references/formulas-by-length.md) |
| **2. Look & Casting** | [`production-designer`](skills/production-designer/SKILL.md) | Turns your selfies and ideas into consistent character turnarounds and empty set backgrounds. | [`user-image-guide.md`](skills/production-designer/references/user-image-guide.md) |
| **3. Camera & Video** | [`director`](skills/director/SKILL.md) | Writes exact Seedance 2.5 prompts with camera angles, slow-mo cues, and `@Image` bindings. | [`seedance-syntax.md`](skills/director/references/seedance-syntax.md) |
| **4. Cut & Sound** | [`editor`](skills/editor/SKILL.md) | Joins clips, adds cinema color grades, and locks sound effects + music drops to the beat. | [`edit-template.md`](skills/editor/references/edit-template.md) |

---

## Quick FAQ

- **Do I need to be a programmer?**
  No. Once you run the one-line `npx skills add` command, you just chat with your AI assistant in normal English.
- **Can I put myself or my friends in the movie?**
  Yes! Attach a clear photo in Step 1 (`screen-writer`) and Step 2 (`production-designer`), and the pipeline preserves your likeness across scenes.
- **What genres does it support?**
  Mass Action, Mythological Epic, Period War, Gangster Noir, Sci-Fi Thriller, and Desi Action-Comedy (see [`genre-playbooks.md`](skills/screen-writer/references/genre-playbooks.md)).

---

## Repository Structure

```text
/
├── README.md                          # Plain-English guide, examples & install instructions
├── LICENSE                            # MIT License
└── skills/
    ├── screen-writer/
    │   ├── SKILL.md
    │   └── references/
    │       ├── beats-schema.md        # Story beat format & quality checklist
    │       ├── formulas-by-length.md  # 30s & 60s Sawtooth blueprints + other runtimes
    │       └── genre-playbooks.md     # Mass Action, Mythological, Period War, Noir & Comedy
    ├── production-designer/
    │   ├── SKILL.md
    │   └── references/
    │       ├── asset-schema.md        # Character sheets, empty background plates & asset manifest
    │       └── user-image-guide.md    # How to prep selfies, group crops & props
    ├── director/
    │   ├── SKILL.md
    │   └── references/
    │       ├── seedance-syntax.md     # Seedance 2.5 prompt template & fix guide
    │       ├── shot-grammar.md        # Camera moves, framings & fight staging
    │       └── platform-runbook.md    # Higgsfield, Runway & Run Sheets
    └── editor/
        ├── SKILL.md
        ├── references/
        │   └── edit-template.md       # Audio tracks, blockbuster color grades & music drops
        └── scripts/
            ├── frame_sheet.sh         # Video frame contact-sheet preview script
            └── join_clips.sh          # Clip stitching & audio sync script
```

---

## License

MIT — see [LICENSE](LICENSE).
