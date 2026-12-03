# Noir & Blanco Skill Evaluation Suite

Every proprietary workflow (`nb-*`) and high-risk skill is evaluated against real Shopify agency scenarios before team rollout.

## Scoring Rubric (Pass Threshold: 100% of `required_checks`)

1. **Correctness & Dawn Compatibility:** Preserves native OS 2.0 `variant-selects`, `product-form`, and `cart-drawer` behavior.
2. **Agency Conventions:** Uses `noir-` prefixes, editable `{% schema %}` blocks, and zero-JS-first patterns.
3. **Performance & Accessibility:** `fetchpriority="high"` on LCP images, explicit dimensions, WCAG 2.2 keyboard/ARIA support.
4. **Security & Safety:** No production customer data testing, `frame-ancestors` / CSP checks, and multi-tenant BOLA/IDOR guards.

## Run Automated Eval Integrity Checks
```bash
python3 evals/check-evals.py
```
