# User-Image Guide — Normalizing Real Photos for Seedance 2.5

When the user supplies their own photos (selfies, portraits, outfits, locations, props), Seedance 2.5 identity lock succeeds or fails based on how cleanly those images are prepared and paired in `assets.json`.

---

## 1. Handling User Face & Portrait Photos

| User Photo Condition | Risk in Seedance 2.5 | Solution |
|---|---|---|
| **Clean front or 3/4 portrait** | Low risk | Use directly as `@image2` (`face_ref`). Pair with a **Faceless Mannequin Costume Sheet** (`@image3`) if changing outfit. |
| **Heavy sunglasses / harsh neon / hand covering face** | High face-drift or wrong lighting baked in | Ask user for a cleaner, evenly lit photo—or note in `director` to keep hero at medium distance / side-lit to match. |
| **Group photo with multiple people** | Seedance locks the wrong person or clones bystanders | **Crop tightly** to the target person's head-and-shoulders before assigning `face_ref`. |
| **User wants a mask or helmet** | Mask hides face, or AI removes mask | State explicitly whether mouth/beard should stay visible (`half-mask`) or covered (`full-mask`), and lock it in `assets.json`. |

### Consent & Real-Person Rule
- Never use a real person's face without explicit user confirmation (their own photo or someone they have permission to cast).
- Never run a real person's photo through an AI "beautify/redesign" pass—preserve their actual features directly.

---

## 2. Handling User Location & Prop Photos

- **Location Photo with People in Frame**: Seedance 2.5 will often animate or duplicate any person baked into `@image1`. Always crop out bystanders or generate a clean **Empty Location Plate** matching the user photo's architecture and light.
- **Cluttered Prop Photo**: If the user uploads a prop (sword, amulet, bike, jacket) sitting on a messy bed or table, describe it cleanly or isolate it on neutral mid-grey (`#808080`) so Seedance doesn't import background clutter into the scene.
- **Aspect Ratio Mismatch**: If the user's location photo is vertical (`9:16`) but the film is `2.39:1` / `16:9`, extend/outpaint the plate to the target aspect ratio *before* video generation so Seedance doesn't stretch or pillar-box the scene.
