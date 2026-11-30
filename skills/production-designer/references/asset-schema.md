# Asset Schema — User Images, Character Sheets & Location Plates

This reference defines how `production-designer` handles **user-supplied images** alongside generated **3-panel character sheets**, **faceless costume sheets**, and **empty location plates** for Seedance 2.5.

---

## 1. User-Image Routing Matrix

| User Provided | Condition | Action in `assets.json` |
|---|---|---|
| **Close-up portrait / selfie** | User wants to appear in custom blockbuster wardrobe | Keep portrait as `face_ref` (`CHAR_*_face.jpg`) **AND** generate a **Faceless Mannequin Costume Sheet** (`CHAR_*_costume.png`) |
| **Full-body photo in final outfit** | Face + outfit are sharp and unobstructed | Lock directly as `full_ref` (`CHAR_*_user.jpg`); no regeneration needed |
| **Location photo** | Empty or clean stage | Lock directly as `plate_ref` (`LOC_*_user.jpg`) |
| **Location photo with bystanders** | People clutter center stage | Generate/inpaint an **Empty Location Plate** matching the photo's exact architecture and light |
| **Prop / vehicle photo** | Hero weapon, bike, talisman, emblem | Lock directly as `prop_ref` (`PROP_*_user.jpg`) |

---

## 2. Character Sheet Templates

### A. 3-Panel Character Turnaround (AI-Generated Cast)
```text
A clean 3-panel character turnaround reference sheet on a flat, seamless mid-grey (#808080) studio cyclorama backdrop, soft even 5600K shadowless studio lighting, ultra-sharp photorealistic 8K cinema costume photography, no text, no labels, no borders.
Left panel: close-up chest-up portrait headshot of [CHARACTER: age, skin tone, facial structure, scars, tilak/kohl, beard/hair, neutral expression].
Center panel: full-body head-to-toe front standing view in neutral relaxed A-pose showing [FULL COSTUME, JEWELRY, PROPS, FOOTWEAR].
Right panel: full-body head-to-toe back view showing [REAR COSTUME, HAIR, CAPE/SHAWL, BACK DETAILS].
```

### B. Faceless Mannequin Costume Sheet (Pair with User Face Photo)
Use this whenever a real person's photo is the face reference (`@image1`) so the costume sheet (`@image2`) never introduces a competing AI face:
```text
A clean 2-panel costume reference sheet on a flat mid-grey (#808080) studio cyclorama backdrop, soft even 5600K shadowless lighting, worn on a matte-grey faceless tailor mannequin (smooth blank head, no facial features, no skin), no text, no labels.
Left panel: full-body front view of [EXACT COSTUME, DRAPES, ARMOR, HOMEMADE EMBLEM, BELT, FOOTWEAR].
Right panel: full-body back view showing [REAR DRAPES, CAPE/SHAWL, SCABBARD/BACK DETAILS].
```

---

## 3. Empty Location Plate Templates

### A. Text-to-Image Empty Plate
```text
Anamorphic [ASPECT_RATIO: 2.39:1 / 16:9 / 9:16] cinema establishing plate of [LOCATION NAME], completely empty set with zero people.
Geography: Left side features [LEFT LANDMARK]; center features [CENTER STAGE]; right side features [RIGHT LANDMARK].
Lighting & Atmosphere: [TIME OF DAY], [KEY LIGHT DIRECTION & COLOR], [PRACTICAL LIGHTS], [ATMOSPHERIC PARTICULATES: monsoon rain, dust, embers, incense mist].
Shot on ARRI Alexa 65 with anamorphic prime, subtle film grain, deep dynamic range, photorealistic, no text.
```

### B. Image-to-Image Cleanup / Outpaint (Dirty User Location Photo)
Use when the user provides a location photo containing bystanders or a non-target aspect ratio:
```text
Edit the provided location photo: preserve the exact architecture, stone textures, and camera perspective, remove all people/tourists completely so the stage is 100% empty, outpaint cleanly to [ASPECT_RATIO: 2.39:1 / 16:9] if needed, and match [LIGHTING & ATMOSPHERE: time of day, key light, rain/mist]. Photorealistic, no text.
```

---

## 4. `assets.json` Manifest Schema

```json
{
  "project_title": "String",
  "aspect_ratio": "2.39:1",
  "characters": {
    "CHAR_HERO": {
      "mode": "user_face_plus_costume_sheet | 3_panel_sheet | user_full_body",
      "face_ref": "user_uploads/hero_face.jpg",
      "costume_ref": "characters/CHAR_HERO_costume.png",
      "build_lock": "Broad-shouldered athletic build, late 30s, 6ft",
      "qa_approved": true
    }
  },
  "locations": {
    "LOC_COURTYARD": {
      "mode": "empty_plate | user_location",
      "file": "locations/LOC_COURTYARD_plate.png",
      "lighting_direction": "Back-left cyan moonlight + warm right torchlight",
      "qa_approved": true
    }
  },
  "props": {
    "PROP_TRISHUL": {
      "mode": "user_prop | generated_prop",
      "file": "props/PROP_TRISHUL.png",
      "qa_approved": true
    }
  }
}
```

### Pre-Video QA Checklist
- [ ] Every character/location/prop in `beats.json` has `qa_approved: true`.
- [ ] User face photos are sharp, front/three-quarter lit, and paired with a faceless costume sheet if wardrobe changed.
- [ ] All generated character/costume sheets have a flat mid-grey backdrop, visible footwear, and zero text.
- [ ] All location plates are 100% empty of foreground people.
