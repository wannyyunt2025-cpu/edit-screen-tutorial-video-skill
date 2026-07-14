---
name: edit-screen-tutorial-video
description: Turn screen recordings and a narration track into a polished tutorial video with narration-led pacing, clip retiming, freezes, Chinese captions, chapter labels, information cards, zooms, cursor emphasis, privacy-safe frosted masks, sample-first review, Remotion rendering, and FFmpeg quality checks. Use when Codex is asked to edit software demos, app walkthroughs, how-to recordings, operation tutorials, or other screen-capture videos where the visuals must follow a voice-over and sensitive account information may appear.
---

# Edit Screen Tutorial Video

Build the edit around the narration, not around the raw recording. Preserve every operation needed to understand the tutorial, remove idle or repeated actions, and verify privacy frame by frame.

## Prerequisites

Use FFmpeg and FFprobe for media work. Prefer MLX Whisper on Apple Silicon and another Whisper implementation elsewhere. Use Remotion for deterministic composition, captions, masks, cards, and rendering.

Before changing files:

1. Inspect the workspace with `rg --files`.
2. Preserve source media and unrelated user changes.
3. Create a separate work directory for proxies, transcripts, review frames, and output.
4. Confirm the intended aspect ratio, target duration, language, and delivery resolution from the request or existing plan.

## Workflow

### 1. Inventory and inspect media

Run:

```bash
scripts/inspect-media.sh <video-or-audio> [...]
```

Identify narration, screen recordings, alternate takes, existing projects, and prior exports. Record duration, resolution, frame rate, codec, sample rate, and channel count.

### 2. Prepare analysis media

Create 1080p, 30 fps proxies when source recordings are large or use unusual dimensions:

```bash
scripts/make-proxy.sh input.mp4 proxy.mp4 --crop 2940:1654:0:129 --size 1920:1080 --fps 30
```

Normalize narration without modifying the source:

```bash
scripts/normalize-narration.sh narration.mp3 narration.m4a
```

Transcribe narration to JSON and SRT:

```bash
scripts/transcribe-narration.sh narration.mp3 transcript zh
```

Extract overview frames from each recording:

```bash
scripts/extract-review-frames.sh recording.mp4 review-frames 5
```

### 3. Build a narration-first edit map

Read `references/timeline-sync.md` before aligning footage. Create a table with:

- narration start and end;
- spoken intent;
- required UI state or action;
- source file and source range;
- treatment: normal speed, retime, hold, card, or omit;
- privacy masks required.

Correct Whisper wording manually. Do not use automatic subtitle boundaries as final editorial decisions.

### 4. Design the tutorial timeline

Use the template in `assets/remotion-template/` as a starting point. Prefer these building blocks:

- `Clip`: map a source range into a narration range;
- `Hold`: freeze a useful UI state while narration continues;
- `FrostedMask`: hide private text by blurring the underlying video;
- `Caption`: render corrected captions inside the title-safe area;
- `ChapterTag`: identify the current UI section;
- `InfoCard`: explain conditions, comparisons, warnings, or summaries.

Keep click order truthful. Speed through waiting, slow important actions, and freeze only when the visible state is stable and informative.

### 5. Protect private information

Read `references/privacy-masking.md` whenever a recording contains account or transaction data.

Mask names, email addresses, avatars, gift-card codes, billing addresses, order details, notifications, and balances unless a specific amount is essential to the explanation. Use the smallest safe region, rounded corners, blur, and a subtle neutral overlay. Track the region when the page scrolls or the window moves.

Inspect frames before, during, and after every mask movement. Never treat one still image as sufficient privacy validation.

### 6. Apply visual language

Read `references/visual-style.md` when designing captions, cards, labels, or zooms.

Default delivery for general screen tutorials:

- 1920×1080, 16:9, 30 fps;
- stable full-screen capture;
- 110%–140% zoom only when it improves legibility;
- one- or two-line captions with strong contrast;
- restrained transitions;
- no large opaque black privacy blocks.

### 7. Render a sample first

Render a representative 20–40 second sample containing:

- one normal action;
- one retimed or frozen passage;
- captions and a chapter label;
- at least one privacy mask if applicable.

Ask the user to confirm pacing, subtitle treatment, zoom strength, and mask style. Apply the approved language consistently to the full timeline.

### 8. Render and verify the full video

Prefer H.264 High Profile, `yuv420p`, CRF 18–20, AAC 192 kb/s. Then run:

```bash
scripts/verify-render.sh output.mp4 qa
```

Read `references/qa-checklist.md` and inspect the generated contact sheet plus privacy-critical frames at original resolution.

Do not call the work complete until the video decodes from beginning to end, contains both video and audio, has safe peak audio, and passes privacy review.

## Editing Rules

- Lead with the outcome or hook; do not spend the opening on setup clicks.
- Use the narration as the master clock unless the user explicitly requests action-led pacing.
- Keep visible prices, dates, labels, and claims faithful to the recording and supplied script.
- Distinguish completing a preparation step from completing the final business outcome.
- Avoid recreating private text in captions, callouts, filenames, logs, or contact sheets.
- If the footage contradicts the intended claim, flag the contradiction and revise the claim instead of editing around it.
- If a mask coordinate is uncertain, over-cover by a few pixels and recheck motion; do not expose data to preserve aesthetics.
- Preserve a reviewable project, transcript, final output, decode log, and contact sheet.

## Resource Routing

- Read `references/timeline-sync.md` for narration mapping, playback-rate math, holds, and source selection.
- Read `references/privacy-masking.md` for static and dynamic frosted masks.
- Read `references/visual-style.md` for captions, cards, labels, and zooms.
- Read `references/qa-checklist.md` before final delivery.
- Copy `assets/remotion-template/` when no usable Remotion project exists.

