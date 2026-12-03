---
name: nb-launch-readiness
description: "Noir & Blanco Shopify launch readiness, responsive QA, and client handover checklist. Use before publishing any Shopify theme, major feature, or store launch."
---

# Noir & Blanco — Shopify Launch Readiness & Handover

## 1. Storefront & Functional QA
- Test across **375px (mobile), 768px (tablet), and 1440px (desktop)**.
- Verify navigation, predictive search, collection filtering/sorting, PDP variant switching, cart drawer add/update/remove, and checkout handoff.
- Confirm zero console errors and zero broken images/links.

## 2. Performance, A11y & SEO
- Run `shopify theme check` (0 errors).
- Verify hero/PDP LCP image has `fetchpriority="high"` and explicit dimensions (`CLS < 0.1`).
- Check keyboard navigation, focus states, alt text, H1 hierarchy, canonicals, and JSON-LD `Product` / `Organization` schema.

## 3. Tracking, Security & Handover
- Confirm GA4 / Meta Pixel / CAPI events (`view_item`, `add_to_cart`, `begin_checkout`, `purchase`) fire once without duplicates.
- Verify no hardcoded API keys or test banners remain in Liquid/JS.
- Deliver: unpublished theme backup name, published theme ID, required metafield/app notes, and QA summary.
