# Narration-led timeline sync

## Build the edit map

Treat the corrected narration transcript as the master timeline. For every spoken segment, record:

| Field | Meaning |
|---|---|
| narration range | Final-video start and end |
| intent | What the viewer must understand |
| required visual | UI state or action needed on screen |
| source range | Matching range in a recording |
| treatment | Clip, hold, card, or omission |
| masks | Private regions visible in the range |

Use contact sheets to locate candidate source ranges, then inspect exact frames around each click.

## Map source time to output time

For a clip with source range `sourceStart..sourceEnd` and output duration `D`:

```text
playbackRate = (sourceEnd - sourceStart) / D
```

- `playbackRate > 1`: speed up waiting or mouse travel.
- `playbackRate < 1`: slow an important action.
- Very small source movement mapped to a longer duration behaves like a stable hold while preserving video rendering.

Avoid extreme retiming when it makes cursor motion distracting. Split the clip into approach, click, and result instead.

## Choose the treatment

Use a normal or retimed clip when the action itself matters. Use a hold when the narration explains a stable page. Use an information card when the spoken content is conceptual, comparative, or cautionary and no useful UI action exists. Omit duplicate navigation and dead time.

Never reorder clicks in a way that misrepresents the real workflow.

## Sync captions

Start from Whisper timestamps, then correct boundaries by listening. Keep each caption semantically complete. Avoid flashing captions shorter than about one second unless they are labels. Break long Chinese captions at natural clauses and keep them to one or two lines.

## Review rhythm

Watch once with sound for comprehension, once muted for visual continuity, and once while reading captions only. A good edit remains understandable in all three passes.

