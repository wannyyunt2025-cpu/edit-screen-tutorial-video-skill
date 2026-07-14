# Privacy-safe frosted masking

## What to hide

Hide names, email addresses, avatars, account identifiers, billing addresses, gift-card or redemption codes, order numbers, full balances, unrelated notifications, and purchase history. A value may remain visible only when it is necessary to teach the step and the user has placed it in scope.

## Prefer a frosted patch

Duplicate the same video inside a clipped rectangle, offset it so the duplicate aligns with the background, blur it, and add a low-opacity neutral overlay. This preserves the visual language of the interface without exposing text.

Recommended starting values for 1080p output:

- blur: 14–20 px;
- overlay: `rgba(130,138,150,0.13)` to `0.20`;
- corner radius: 8–14 px;
- margin around sensitive glyphs: 6–12 px.

Do not rely on blur alone if letters remain reconstructable. Increase blur or overlay opacity while keeping the patch local.

## Static and dynamic masks

Use a static rectangle only while the sensitive element remains fixed. When the page scrolls, define mask keyframes and interpolate `x`, `y`, `width`, and `height` across the clip-local frame range. Make sure the interpolation uses the clip's output time, not the source recording's original time after retiming.

## Coordinate changes caused by zoom

Place the video and all masks inside the same zoom container so they transform together. If masks are rendered outside the zoomed layer, their coordinates will drift.

## Validation sequence

For every sensitive element inspect:

1. the first frame where it appears;
2. the frame immediately before the mask appears;
3. each scroll or window-motion keyframe;
4. the frame with maximum movement;
5. the last frame before the element disappears;
6. the final encoded MP4, not only Remotion stills.

Zoom the review image to original resolution. If any glyph edge is visible, expand or shift the patch and render the critical frames again.

Do not expose private text in diagnostic filenames, transcripts, console output, captions, or documentation screenshots.

