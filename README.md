# Desi Blockbuster Skills 🎬

**Turn a simple story idea (and your own photos) into high-retention 30s & 60s Indian blockbuster Reels, YouTube Shorts, and AI films.**

Meet your **4-skill AI film crew**—each skill powers a dedicated department inside your AI assistant (Claude Code, Antigravity, Cursor, Codex, or OpenCode):

| <img src="assets/screen-writer.png" width="72" alt="screen-writer mascot" /><br>**`screen-writer`** | <img src="assets/production-designer.png" width="72" alt="production-designer mascot" /><br>**`production-designer`** | <img src="assets/director.png" width="72" alt="director mascot" /><br>**`director`** | <img src="assets/editor.png" width="72" alt="editor mascot" /><br>**`editor`** |
|---|---|---|---|
| **Story & Retention Skill**<br>Turns your idea into punchy beats using the **Sawtooth Arc** for 30s & 60s Shorts. | **Look & Set Skill**<br>Locks consistent character sheets, outfits & empty sets *before* any video is made. | **Camera & Prompt Skill**<br>Writes camera-locked **Seedance 2.5** prompts (480p tests → 1080p finals). | **Cut & Sound Skill**<br>Stitches clips, adds blockbuster color grades & syncs sound + music drops. |

---

## Why This Works

- **Image-First, Video-Second:** Locking character and set images first keeps your hero's face and outfit identical across every shot.
- **Sawtooth Arc for Shorts (30s & 60s):** Viewers swipe away from slow intros. The `screen-writer` skill starts mid-action (`0–5s`), hits a shocking **first peak** (`5–15s`), and rides quick breathers into bigger peaks all the way to the climax.

---

## Install (1 Minute)

```bash
npx skills add dipendud4s/desi-blockbuster-skills
```

<details>
<summary>Install individual skills or list what's included</summary>

```bash
# List all skills
npx skills add dipendud4s/desi-blockbuster-skills --list

# Install one role at a time
npx skills add dipendud4s/desi-blockbuster-skills --skill screen-writer
npx skills add dipendud4s/desi-blockbuster-skills --skill production-designer
npx skills add dipendud4s/desi-blockbuster-skills --skill director
npx skills add dipendud4s/desi-blockbuster-skills --skill editor
```

</details>

---

## How to Use It (Example: 60s Action Short)

No coding needed—just chat with your AI assistant in plain English:

### 1. Plan the Story (`screen-writer`)
> *"Use `screen-writer` to write a 60-second vertical (9:16) Indian mass-action Short. A lone man walks into a rain-soaked neon garage to rescue his brother's stolen bike from 10 armed goons. Cast `my_selfie.jpg` as the hero and use a sawtooth retention arc."*

### 2. Lock the Look (`production-designer`)
> *"Use `production-designer` on `beats.json`. Keep my face from `my_selfie.jpg` consistent, build a 3-panel character sheet, and create empty plates for the neon rain garage."*

### 3. Generate Video Prompts (`director`)
> *"Use `director` to write Seedance 2.5 prompts for all beats using our locked images. Start with 480p draft settings first."*

### 4. Cut, Grade & Sync Music (`editor`)
> *"Use `editor` to stitch the clips in `scenes/`, apply a teal-and-amber blockbuster color grade, and sync my music track so the bass drop hits on the hero reveal."*

---

## The 4-Step Studio Flow

```mermaid
flowchart LR
    W["1. screen-writer\n30s/60s Sawtooth Story"] --> D["2. production-designer\nConsistent Faces & Sets"]
    D -->|"Look Approved"| DIR["3. director\nSeedance Video Prompts"]
    DIR -->|"Clips Rendered"| E["4. editor\nFinal Cut, Color & Drop"]
```

| Step | Skill | What It Does |
|---|---|---|
| **1. Story** | [`screen-writer`](skills/screen-writer/SKILL.md) | Builds 5–10s beats with a `0–5s` hook and `5–15s` first peak for Shorts. |
| **2. Look** | [`production-designer`](skills/production-designer/SKILL.md) | Preps character turnarounds, outfits, and empty background plates. |
| **3. Video** | [`director`](skills/director/SKILL.md) | Outputs ready-to-paste Seedance 2.5 prompts with camera moves and `@Image` tags. |
| **4. Edit** | [`editor`](skills/editor/SKILL.md) | Joins clips, applies blockbuster color grades, and locks sound + music drops. |

---

## Quick FAQ

- **Do I need to be a programmer?** No—after installing, just talk to your AI assistant in plain English.
- **Can I put myself in the video?** Yes! Attach a clear photo in Steps 1 & 2 and your likeness stays consistent across scenes.
- **What genres are supported?** Mass Action, Mythological Epic, Period War, Gangster Noir, Sci-Fi Thriller, and Desi Action-Comedy ([genre playbooks](skills/screen-writer/references/genre-playbooks.md)).

---

## License

MIT — see [LICENSE](LICENSE).
