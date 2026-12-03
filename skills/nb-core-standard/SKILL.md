---
name: nb-core-standard
description: "Noir & Blanco Core Intelligence & Agency Engineering Standard. Use at the start of any Noir & Blanco client project to align on coding conventions (noir- prefixes, OS 2.0/Dawn preservation), workflow orchestration, and delivery standards."
---

# Noir & Blanco — Core Intelligence & Engineering Standard

This skill defines **how Noir & Blanco builds, verifies, and delivers work** across all departments.

## 1. Workflow Orchestration
Follow this sequence on every client task:
1. **Understand & Scope:** Confirm store domain (`--store`), target theme/branch, and client brief before editing.
2. **Select Department Skills:**
   - Shopify/Theme/PDP → `nb-shopify-pdp-workflow`, `nb-figma-to-dawn`, `shopify`, `shopify-liquid-themes`
   - Design/Motion → `hallmark`, `ui-ux-pro-max`, `cinematic-gsap-lenis-motion-system`
   - SEO/CRO → `seo-audit`, `cro`, `conversion-tracking`
   - QA/Security → `nb-launch-readiness`, `browser-qa`, `performing-security-headers-audit`
3. **Execute:** Follow agency conventions below.
4. **Verify:** Run `shopify theme check`, browser QA across 375/768/1440px, and `verification-before-completion`.
5. **Deliver:** Summarize changed files, theme preview URL, and any schema/metafield dependencies.

## 2. Agency Coding Conventions
- **Naming prefix:** Prefix all custom sections, snippets, CSS classes, custom elements, and JS hooks with `noir-` (e.g., `sections/noir-hero.liquid`, `.noir-pdp__sticky-bar`, `<noir-sticky-atc>`).
- **Preserve Dawn / OS 2.0 native behavior:** Never replace Dawn's native `variant-selects`, `product-form`, `cart-drawer`, or `cart-notification` unless explicitly scoped. Extend via clean hooks and `@app` / section blocks.
- **Zero-JS first:** Use native HTML/CSS (`<details>`, `<dialog>`, CSS Grid, `:has()`) before writing JavaScript.
- **Editable by merchants:** Every visual element (headings, copy, images, spacing, color scheme, CTA labels) must be configurable via `{% schema %}` settings and blocks with translation keys.
- **Store safety:** Never push directly to a live/published theme. Always use an unpublished theme (`shopify theme push --unpublished`) or a development store.
