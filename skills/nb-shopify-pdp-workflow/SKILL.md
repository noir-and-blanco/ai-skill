---
name: nb-shopify-pdp-workflow
description: "Noir & Blanco proprietary Shopify Product Detail Page (PDP) engineering SOP. Use when building, redesigning, or auditing a Shopify OS 2.0 / Dawn PDP section, product form, variant selector, metafield block, sticky ATC, or cart drawer integration."
---

# Noir & Blanco — Shopify PDP Engineering SOP

## 1. Existing Theme Inspection & Compatibility
Before writing code:
1. Confirm target store (`--store <domain>.myshopify.com`) and work on an **unpublished theme** or dev store.
2. Inspect `sections/main-product.liquid`, `snippets/product-variant-picker.liquid`, `snippets/buy-buttons.liquid`, `assets/product-form.js`, and `assets/cart-drawer.js`.
3. Identify whether the theme uses Dawn's `PubSub` (`PUB_SUB_EVENTS.variantChange`, `PUB_SUB_EVENTS.cartUpdate`) or custom section rendering.

## 2. OS 2.0 Architecture & Conventions
- Use `noir-` prefixes on all custom sections, snippets, CSS classes, and custom elements (e.g., `noir-pdp-*`).
- Keep the PDP editable via `{% schema %}` blocks (`title`, `price`, `variant_picker`, `quantity_selector`, `buy_buttons`, `description`, `collapsible_tab`, `custom_liquid`, `@app`).
- **Do not replace Dawn's native product form or variant selector.** Hook into existing `variant-selects` and `product-form` events.

## 3. Product Form & Variant Edge Cases
Verify all of the following states:
- Single-variant products (no selector rendered, form still submits `current_variant.id`).
- Multi-option variants (Color + Size) with unavailable/sold-out combinations.
- Pre-selected variant via `?variant=<id>` URL parameter.
- Selling plans / subscription widgets (`@app` blocks) preserving `selling_plan` input inside `product-form`.
- Dynamic checkout buttons (`{{ form | payment_button }}`) and gift-card recipient fields.

## 4. Metafields, Metaobjects & App Blocks
- Guard every metafield/metaobject read (`{% if product.metafields.custom.care_guide != blank %}`) so empty values never render blank containers or broken spacing.
- Support `{% render 'noir-...' %}` snippets cleanly and include `{% case block.type %} {% when '@app' %} {% render block %}` so third-party apps (reviews, subscriptions, upsells) work anywhere in the block order.

## 5. Sticky Add-to-Cart & Cart Drawer Sync
- **Sticky ATC (`<noir-sticky-atc>`):** Sync selected variant title, price, image, and availability with `PUB_SUB_EVENTS.variantChange`; trigger the main `product-form` submit or mirror its `id` + `quantity` submission.
- **Cart Drawer:** Ensure ATC submissions pass `sections` (`cart-drawer`, `cart-icon-bubble`) and call `cartDrawer.renderContents(response)` so the drawer opens and updates without a page reload.

## 6. Mobile Interactions, A11y & Performance
- **LCP:** Primary product image uses `fetchpriority="high"`, explicit `width`/`height`, and responsive `sizes`; secondary gallery images use `loading="lazy"`.
- **WCAG 2.2:** `<fieldset>`/`<legend>` on variant options, visible `:focus-visible` rings, `aria-live="polite"` on price/stock updates, and 44x44px minimum touch targets on mobile.
- **Mobile QA:** Check sticky ATC does not overlap footer/chat widgets or block variant/ATC buttons at `375px`.

## 7. Final QA Evidence & Handover
1. Run `shopify theme check` with zero errors on modified files.
2. Verify in browser (`shopify theme dev`) across `375px`, `768px`, and `1440px`: variant switch, sold-out state, metafield rendering, sticky ATC, and cart drawer update.
3. Provide preview URL, list of modified files, and any required metafield/metaobject definitions.
