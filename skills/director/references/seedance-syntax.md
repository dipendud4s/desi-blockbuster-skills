# Seedance 2.5 Syntax — Prompt Engineering, `@image` Binding & Camera Grammar

This reference defines the exact prompt architecture, `@image` upload mapping, and physics rules for **Seedance 2.5** (Higgsfield, Runway, and direct API).

---

## 1. Seedance 2.5 Model Facts & Guardrails

| Parameter | Spec / Best Practice |
|---|---|
| **Prompt Length** | **≤ 350 words, ONE single paragraph, zero line breaks.** Longer prompts lose attention at the tail; line breaks can trigger premature Enter-submit in web UIs. |
| **Duration** | **5s** (1–2 shots, single wow) · **7s** (2–3 shots, standard workhorse) · **10s** (3–4 shots, climax sweep). |
| **Resolution** | Always draft at **480p** → verify frames → finalize approved takes at **720p / 1080p**. |
| **Multi-Shot Cuts** | Declare `"Exactly N shots, N-1 hard cuts."` then label each `"Shot 1 (0 to 2 sec): ... Shot 2 (2 to 4.5 sec): ..."` |
| **Audio Control** | When adding a real song/BGM in `editor`, ALWAYS write `"no music, no singing, no dialogue"` and request only concrete SFX/ambience so Seedance doesn't bake competing music. |

---

## 2. Deterministic `@image` Slot Convention

| Slot | Asset | Platform Syntax |
|---|---|---|
| `@image1` | Location Plate (`LOC_*`) or Start Keyframe | Higgsfield: `@image1` · Runway: `@Image 1` (press Enter for chip) |
| `@image2` | Hero Face Photo (`CHAR_HERO_face`) or 3-Panel Sheet | Always lead cast references with the Hero |
| `@image3` | Faceless Costume Sheet (`CHAR_HERO_costume`) or Supporting Cast | Keeps user's face from fighting AI costume faces |
| `@image4+` | Prop (`PROP_*`) or Antagonist Sheet | Only upload references that appear in this beat |

### Reference Budget & Relighting Rules
1. **Ideal 2–4 `@image` Slots Per Beat**: Only upload references *visible* in that beat. If a beat hides the hero's face (silhouette, feet, rear view), **omit `face_ref`** and upload only `@image1` (location) + `@image2` (costume/body sheet) so Seedance does not force the face into frame. Bake signature handheld props onto the costume sheet when possible to save a slot.
2. **Relight Studio Plates**: Explicitly instruct Seedance to wrap `@image1`'s environmental light onto `@image2`/`@image3` (*"cold cyan moonlight and warm torchlight from @image1 wrap across @image2's wet skin and @image3's charred kurta"*).
3. **Re-Bind on Close-Ups**: Repeat `@image2` in close-up shots (`Shot 3`) so facial identity does not drift across cuts.

---

## 3. Copy-Paste Run Sheet Format & Worked Example

When outputting prompts for a beat, present a **Run Sheet** header followed by a **single-paragraph code block**:

### Worked Example (User Face Photo + Faceless Costume Sheet + Empty Location Plate)
**RUN SHEET — Beat `B01`: The Calm Before the Storm**
- **Upload Order**: `@image1` `locations/LOC_COURTYARD_plate.png` · `@image2` `user_uploads/hero_face.jpg` · `@image3` `characters/CHAR_HERO_costume.png`
- **Settings**: Seedance 2.5 · `7s` · `2.39:1` (or `16:9`) · `480p Draft` → `1080p Final` · Audio: On (SFX only)

```text
Highly realistic cinematic live-action Indian blockbuster drama in the rain-lashed ancient stone courtyard of @image1 at pre-dawn: cold cyan moonlight, flickering warm oil torches on carved pillars, heavy monsoon rain, wet basalt steps, anamorphic 35mm lenses, deep teal-and-gold grade, fine film grain. No other people. Identity lock: the warrior is @image2 (exact face, brow scar, and thick beard), broad-shouldered athletic build, late 30s, wearing the exact charred black linen kurta, heavy brass kada, and mud-stained dhoti from @image3; cold moonlight and warm torchlight from @image1 wrap naturally across his wet face and clothes. Do not redesign any face, body or clothing. Every person has exactly two arms and two legs. Exactly three shots, two hard cuts. Shot 1 (0 to 2 sec): Low-angle medium wide, slow creeping dolly-in across the wet basalt steps of @image1 in real time as heavy rain splashes off stone and torchlight flickers. Shot 2 (2 to 4.5 sec): Low-angle medium shot, continuous upward tilt from bare feet already splashing in a puddle past the mud-stained dhoti of @image3 to a clenched fist wearing the brass kada, water streaming off his arm. Shot 3 (4.5 to 7 sec): Tight 85mm close-up, locked push-in, opening in slow motion as a lightning flash illuminates @image2's scarred brow and intense eyes; snap to full speed as he snaps his gaze upward toward the bronze temple bell. Hold. Audio: pounding monsoon rain, distant thunder rumble, wet footstep splash, sharp lightning crack. Grunts only, no dialogue, no music, no singing. No text, no watermarks, no logos.
```

---

## 4. Indian Blockbuster Camera & Physics Grammar

| Technique | Seedance 2.5 Phrasing | Why It Works |
|---|---|---|
| **Mid-Action Entry** | `"already mid-stride"`, `"already airborne"`, `"fist already inches from"` | Skips wind-up frames where AI limbs garble |
| **One-Way Speed Ramp** | `"opening in slow motion... snap to full speed as [impact]"` | Prevents frame smearing caused by full→slow→full |
| **Hero Worship Push-In** | `"Low-angle 24mm anamorphic dolly-in, looking up 20 degrees"` | Monumental scale against sky/pillars |
| **Half-Orbit Sweep** | `"Continuous 180-degree tracking orbit at waist height"` | Safer and cleaner than a full 360° orbit |
| **Bystander / Prop Anchor** | `"shot through foreground hanging temple bells"` | Adds parallax depth without extra characters |

---

## 5. Seedance 2.5 Failure Recovery Table

| Symptom | Root Cause | Immediate Fix |
|---|---|---|
| **Face drifts or changes age** | Missing build lock or missing `@image2` in Shot 3 | Add build lock + repeat `@image2` in every close-up shot |
| **Character looks pasted-on** | Neutral studio light from sheet wasn't overridden | Add explicit relighting phrase referencing `@image1`'s key/practical lights |
| **Morphed limbs on impact** | >2 events in shot or started from static rest | Cut to 1 event, start **mid-action**, use side-on framing |
| **Mushy AI music ruins edit** | Forgot to suppress generated score | Add `"no music, no singing, no dialogue"` to Audio line |
| **Job rejected by moderation** | Copyrighted hero/villain name or gore wording | Replace with original Indian archetype; use dust/mud/impact instead of blood |
