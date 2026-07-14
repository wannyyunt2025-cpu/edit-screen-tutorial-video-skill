# Final QA checklist

## Technical integrity

- The final file decodes from start to finish with exit code 0.
- Video is 1920×1080, 16:9, progressive, 30 fps unless the brief says otherwise.
- Output contains H.264 video and AAC audio in a widely compatible pixel format such as `yuv420p`.
- Duration matches the narration-led timeline.
- Audio mean level is approximately -22 to -16 dB and true/peak level does not exceed about -1 dB.

## Editorial integrity

- Every spoken instruction has a matching action, stable UI state, or explanatory card.
- No important click occurs before the narration introduces it.
- Waiting is shortened and important results remain visible long enough to read.
- Captions are corrected, legible, and do not cover essential controls.
- Prices, dates, UI labels, and claims match the source or are qualified.

## Privacy integrity

- Names, email, avatars, codes, billing addresses, orders, balances, and unrelated notifications are covered.
- Dynamic masks follow scroll and window motion without exposing glyph edges.
- Required demonstration values remain visible only when intentional.
- Contact sheets and documentation images do not leak information.

## Required artifacts

- final MP4;
- editable Remotion project or equivalent timeline;
- corrected transcript or caption data;
- full decode and audio-level log;
- contact sheet;
- privacy-critical stills when private data appeared.

