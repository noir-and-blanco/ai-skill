---
name: nb-figma-to-dawn
description: "Noir & Blanco Figma-to-Dawn Shopify section engineering workflow. Use when converting Figma designs into responsive, merchant-editable Shopify OS 2.0 sections and blocks."
---

# Noir & Blanco — Figma-to-Dawn Workflow

## 1. Design Token & Layout Extraction
- Map Figma typography, spacing, colors, and radii to Dawn CSS custom properties (`--color-foreground`, `--font-heading-family`, `--page-width`) or scoped `noir-` tokens.
- Identify repeatable items in Figma and convert them into **section `blocks`** (not hardcoded HTML).

## 2. Liquid & Schema Implementation
- Name custom sections `sections/noir-<section-name>.liquid` and snippets `snippets/noir-<name>.liquid`.
- Expose merchant controls in `{% schema %}`: color scheme, section padding (`padding_top`, `padding_bottom`), desktop/mobile image pickers, headings, rich text, and CTA links.
- Use `image_tag` with `widths` and `sizes` for responsive `srcset` generation; never hardcode raw `<img>` tags for Shopify assets.

## 3. Responsive & Visual Parity QA
- Check `375px` (mobile), `768px` (tablet), and `1440px` (desktop) for spacing, line wrapping, image aspect ratios, and zero horizontal overflow.
- Run `shopify theme check` and confirm zero console errors in the browser.
