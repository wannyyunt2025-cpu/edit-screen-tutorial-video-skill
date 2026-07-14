# Visual language for screen tutorials

## Captions

For 1920×1080 output, start around 38–44 px for Chinese captions. Use a readable sans-serif font, high-contrast white text, and a translucent dark rounded background. Keep the caption above the bottom interface controls and within title-safe margins.

Prefer corrected sentence fragments over word-by-word animation for practical tutorials.

## Chapter labels

Use a small top-left label to identify the current section or English UI term plus its Chinese explanation. Keep labels stable until the task changes. Do not cover navigation controls that viewers need to follow.

## Zoom and emphasis

Use 1.10–1.40 scale for small interface targets. Keep the transform origin near the action when possible. Avoid repeated punch-in/punch-out animation; a stable crop is easier to understand.

Mouse rings or brief callouts may clarify a click, but should never obscure the target.

## Information cards

Use cards for prerequisites, price comparisons, waiting-state explanations, and warnings. A card should carry one clear idea. Use restrained color semantics:

- blue: current step or neutral information;
- green: valid or completed state;
- orange: caution or exception;
- red: destructive or prohibited action.

Use a blurred, darkened screen-recording frame as a backdrop to maintain visual continuity.

## Motion

Prefer simple fades and short vertical entrances. Avoid decorative transitions during real operations because they can make click order ambiguous.

