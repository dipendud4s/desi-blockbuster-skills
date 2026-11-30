# Platform Runbook — Higgsfield, Runway & Direct API (Seedance 2.5)

Use this guide to format upload orders, `@image` syntax, and draft-to-final workflows for the user's target platform.

---

## 1. Platform Comparison & Reference Syntax

| Platform | Reference Syntax | Draft → Finalize Workflow | Concurrency / Limits |
|---|---|---|---|
| **Higgsfield** | `@image1`, `@image2`, ... in exact upload order | Generate **480p Draft** first → inspect frame sheet → **Finalize at 1080p** (preserves exact motion) | Max ~4 concurrent jobs |
| **Runway** | Upload images, then type `@Image 1` and press **Enter** to convert into a chip | Unlimited mode runs at target resolution; Credits mode supports 480p draft | Unlimited plans queue 1 job at a time |
| **Direct API / Other UIs** | Map `image_urls[0]` → `@image1` (or pass first-frame keyframe for Kling/Veo fallback) | Generate 480p/720p test → upscale/rerender approved seeds at 1080p | Varies by provider |

---

## 2. Standard Run Sheet Output Format

When no video-generation MCP is connected, output one **Run Sheet** per beat in `beats.json`:

```markdown
### Beat B01 — [Title] (7s · 2.39:1)
**Upload Order:**
1. `@image1` → `locations/LOC_COURTYARD_plate.png`
2. `@image2` → `user_uploads/hero_face.jpg`
3. `@image3` → `characters/CHAR_HERO_costume.png`

**Settings:** Model: `Seedance 2.5` · Duration: `7s` · Aspect: `2.39:1` · Resolution: `480p Draft` (then `1080p Final`) · Audio: `On (SFX only)`

**Copy-Paste Prompt (Single Paragraph, ≤ 350 words):**
> <single paragraph prompt with zero line breaks>
```

---

## 3. When a Video MCP Is Connected
1. **Estimate Cost First**: Report total clips × draft credits + estimated finalization credits before running jobs.
2. **Batch 480p Drafts**: Respect platform concurrency (e.g., max 4 at once on Higgsfield).
3. **Run Frame-Sheet QA**: Hand off to `editor`'s `frame_sheet.sh` before spending 1080p credits.
4. **Reroll Rule**: If a beat fails the same way twice, **simplify the shot** (fewer events, closer framing, mid-action start) rather than burning credits rerolling the identical prompt.
