---
name: kv-multi-size
description: "Use when a designer asks to resize a campaign key visual into ad or social sizes, or to set up or fix the Illustrator resize script."
---

# kv-multi-size

## When to use

- One master key visual needs many sizes.

## Setup

- `sizes.csv` (name, width, height, channel).
- Master file with top-level layers named BG, KV, LOGO, HEADLINE, SUBHEAD, CTA, LEGAL.
- Free scripts: https://github.com/creold/illustrator-scripts (copy into Illustrator's Scripts folder, restart Illustrator).

## Steps

1. Check every required layer exists; if not, say which is missing.
2. Pick the tool by job: social set in Canva Magic Resize; background too short or narrow in Photoshop Generative Expand; display ads with a `resize-kv.jsx` script.
3. Write or fix `resize-kv.jsx`: one artboard per size, place layers by anchor rules, export to `export/<campaign>/<name>_<w>x<h>.png`.

## Rules

- Never stretch text; scale uniformly. Logo stays in a 5% safe zone. CTA always visible.
- Flag ratios over 4:1 or under 1:3 as manual review.
- Work on a copy of the master file. Explain each step plainly; one script, one button.

## Never

- Overwrite the master .ai file.
- Upload brand assets to a third-party service without the lead's OK.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
