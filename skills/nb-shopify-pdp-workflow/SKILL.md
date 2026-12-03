---
name: nb-shopify-pdp-workflow
description: "Noir & Blanco proprietary Shopify Product Detail Page (PDP) engineering workflow. Use when building, redesigning, or auditing a Shopify OS 2.0 / Dawn PDP section, product form, variant selector, metafield block, or mobile sticky ATC."
---

# Noir & Blanco — Shopify PDP Engineering Standard

Use this workflow whenever building or modifying a Shopify Product Detail Page (PDP).

## 1. Discovery & Store Safety
- Confirm target store domain (`--store <domain>.myshopify.com`) and work on an **unpublished/staging theme** (`shopify theme push --unpublished`) or development store.
- Inspect existing `sections/main-product.liquid`, `assets/product-form.js`, and `assets/global.js` before writing new markup.

## 2. Architecture & Liquid Rules
- Build as an **Online Store 2.0** section with `{% schema %}` blocks (`title`, `price`, `variant_picker`, `quantity_selector`, `buy_buttons`, `description`, `custom_liquid`, `@app`).
- **Preserve native variant selection**: Never break `variant-selects` / `product-form` custom elements or `selected_or_first_available_variant` state.
- **Metafields & Metaobjects**: Guard every metafield read (`{% if product.metafields.custom.care_guide != blank %}`) so missing values never render empty wrappers.
- **Zero-JS by default**: Prefer CSS (`details`/`summary`, `:checked`, CSS Grid) over custom JS; only add scoped Web Components when state requires it.

## 3. Performance, A11y & Responsive QA
- **LCP image**: Render the primary product image with `fetchpriority="high"` and explicit `width`/`height`; lazy-load secondary gallery images.
- **WCAG 2.2**: Ensure variant swatches have visible focus rings, `<fieldset>`/`<legend>` grouping, `aria-live="polite"` price/availability updates, and accessible labels.
- **Responsive check**: Verify 375px (mobile), 768px (tablet), and 1440px (desktop) with no horizontal overflow or sticky-ATC overlap.

## 4. Verification Gate
Before marking complete:
1. Run `shopify theme check` with zero errors on modified files.
2. Verify variant switching, add-to-cart, and sold-out state in a real browser (`shopify theme dev`).
