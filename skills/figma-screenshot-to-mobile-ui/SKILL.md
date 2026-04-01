---
name: figma-screenshot-to-mobile-ui
description: Use when implementing Flutter UI from a screenshot or Figma canvas image in this repository. Build the screenshot as a full mobile screen, not as a framed mockup, and preserve the visual hierarchy while adapting it into a real app layout.
---

# Figma Screenshot To Mobile UI

When a user provides a screenshot from Figma or a design canvas, apply these rules:

- Treat the screenshot as a design reference, not as a literal device frame to copy.
- Build the UI as a full mobile screen that fills the app viewport.
- Do not reproduce outer mockup borders, editor margins, or surrounding canvas gray areas.
- Keep the actual interface composition, spacing rhythm, and hierarchy from the design itself.

## Onboarding-Specific Notes

For onboarding screens like the recent TourPlace example:

- The illustration, title, description, progress indicators, and next button are the real UI.
- The card-like frame seen inside the Figma screenshot is often just a preview container, not necessarily the final app shell.
- Prefer adapting the design into a real full-screen onboarding layout unless the user explicitly wants the card shell preserved.

## Interaction Rules

- If the screen changes between slides, animate the content, not the whole app shell.
- Avoid transitions that make the entire page feel like it flips or jumps unless the design clearly calls for that.
- Keep persistent elements visually stable when appropriate, and only swap the changing content.

## Layout Rules

- Leave intentional breathing room around bottom actions such as the next button.
- Ensure primary actions are easy to tap and not cramped against screen edges.
- Use real responsive spacing for phones rather than hardcoding the Figma frame size as a centered mini-canvas.

## Quality Check

Before finishing, verify:

- The screen fills the phone viewport.
- The result feels like an app screen, not a screenshot embedded inside an app.
- Only the intended content animates during onboarding changes.
- Navigation controls have enough surrounding space and visual clarity.
