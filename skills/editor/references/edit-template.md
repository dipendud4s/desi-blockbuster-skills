# Edit Template — Frame QA, NLE Assembly, LUT & Foley Stem Guide

This reference provides the standardized post-production workflow for assembling **Seedance 2.5** clips into an Indian blockbuster master.

---

## 1. Frame-Sheet QA Command (Run on 480p Drafts First)

Generate a 3×3 contact sheet for any rendered clip to inspect identity lock, limbs, and cuts in seconds:

```bash
ffmpeg -y -i scenes/B01_480p.mp4 -vf "fps=1.2,scale=640:-1,tile=3x3" out/B01_frames.jpg
```

---

## 2. NLE Timeline Track Architecture (24fps / 23.976fps)

| Track | Role | Contents & Rules |
|---|---|---|
| **V3** | Finishing Overlays | 2.39:1 Scope Matte, 35mm fine grain (Soft Light @ 12–18%), subtle anamorphic flare transitions |
| **V2** | Match-Cut & Flash Inserts | 1–2 frame white/amber lightning flash, 0.3s–0.5s recall inserts |
| **V1** | Primary Picture Assembly | Trimmed Seedance 2.5 clips (`B01.mp4` → `B02.mp4` → ...), optical-flow speed ramps |
| **A1** | Ambience Bed (Stereo) | Continuous rain, wind, fire crackle, room tone; **0.5s crossfade across all cuts** |
| **A2** | Foley (Mono/Stereo) | Wet footsteps, cloth/cape snap, brass kada clink, breathing |
| **A3** | Impact & Riser SFX | Reverse risers (0.8s pre-drop), sub-bass booms (`35–50Hz`), metallic shings |
| **A4** | Mass BGM / Score | Dhol/taiko percussion, tanpura drone, brass/choir theme; **0.3–1.0s silence dip before drop** |

---

## 3. Indian Blockbuster DI / LUT Profiles

| Profile | Shadows | Midtones | Highlights | Best For |
|---|---|---|---|---|
| **Monsoon Slate & Temple Gold** | Cool teal-slate (`#1A2A36`) | Warm bronze skin | Amber diya gold (`#F5B041`) | Rain action, mythological epics |
| **Coal & Ember** | Crushed charcoal (`#14110F`) | Desaturated steel | Scorched orange (`#E67E22`) | Gritty mass action, industrial brawls |
| **Crimson & Saffron** | Deep mahogany (`#241118`) | Golden-hour warmth | Cream gold (`#FAD7A0`) | Period drama, royal/palace sequences |

---

## 4. Silence-to-Drop & Foley Stem Checklist

- [ ] **Pre-Drop Silence Dip (0.3s–1.0s before `music_plan.drop_global_sec`)**: Cut `A4` BGM out cleanly; leave only `A1` rain/wind + `A2` micro-Foley (breath, water drip, footstep).
- [ ] **Riser (`A3`)**: Layer a 0.8s reverse cymbal or bowed-metal riser leading directly into `drop_beat_id` @ `drop_beat_local_sec`.
- [ ] **The Drop Frame**: Land Frame 1 of the Hero Elevation shot simultaneously with:
  1. Sub-bass sine impact (`35–50Hz`)
  2. Transient strike (dhol/taiko + metallic clang)
  3. Full `A4` BGM brass/choir/percussion entry
- [ ] **Tail Decay**: Let thunder/reverb ring across the next beat's `A1` bed.

---

## 5. Quick FFmpeg Rough-Cut Stitch (CLI)

```bash
# scenes.txt:
# file 'scenes/B01_1080p.mp4'
# file 'scenes/B02_1080p.mp4'

ffmpeg -y -f concat -safe 0 -i scenes.txt -i audio/master_mix.wav \
  -map 0:v:0 -map 1:a:0 \
  -c:v libx264 -crf 16 -preset slow -pix_fmt yuv420p \
  -c:a aac -b:a 320k -shortest \
  out/master_cut.mp4
```

**Mastering Targets**: `24fps` · `3840x1608` (2.39:1) or `1920x1080` (16:9) · `-14 LUFS` integrated · `-1.0 dBTP` max true peak.
