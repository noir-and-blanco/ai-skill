# Shopify Antigravity Skills Pack

A curated collection of **23 Antigravity skills** for automated **Shopify store, theme, and app development**, UI/UX design, conversion optimization, performance auditing, and team engineering workflows.

---

## How These Skills Work Together

```text
Idea / Brief        → brainstorming, writing-plans
UI / Storefront     → hallmark, ui-ux-pro-max, frontend-design, design-taste-frontend, landing-page-design
Shopify Build       → shopify, shopify-liquid-themes, liquid-theme-standards, liquid-theme-a11y
Optimize & Convert  → cro, shopify-theme-optimization, web-perf, seo-audit
Debug, Verify, Ship → systematic-debugging, executing-plans, verification-before-completion, requesting-code-review, receiving-code-review, github
```

---

## Detailed Skill Guide

### 1. Core Shopify Development

| Skill | What It Does | When to Use It |
| :--- | :--- | :--- |
| **`shopify`** | Shopify's official unified AI toolkit (`v1.20.0`). Covers Admin/Storefront GraphQL, Liquid, theme blocks/sections, Hydrogen, Shopify Functions, Polaris extensions (Admin, Checkout, Customer Account, POS), Flow, custom data/metafields, and Shopify CLI operations. | **Your primary Shopify skill** for building apps, extensions, Functions, Liquid sections, or running store/app CLI workflows. |
| **`shopify-liquid-themes`** | Generates Shopify Liquid theme code (sections, blocks, snippets) with valid schema JSON, `LiquidDoc` headers, translation keys, and scoped CSS/JS patterns. | Creating or editing `.liquid` files, theme schemas, `{% stylesheet %}`, `{% javascript %}`, or Liquid objects/filters/tags. |
| **`liquid-theme-standards`** | Enforces clean CSS, JavaScript, and HTML standards for Shopify themes: BEM naming, design tokens, CSS custom properties, Web Components, defensive CSS, and progressive enhancement. | Writing or refactoring CSS/JS/HTML inside `.liquid` files or theme `assets/`. |
| **`liquid-theme-a11y`** | Implements **WCAG 2.2** accessibility patterns tailored for e-commerce: product cards, carousels, cart drawers, price displays, forms, filters, and modals. | Building interactive theme components, auditing ARIA attributes, or fixing keyboard/screen-reader accessibility issues. |
| **`shopify-theme-optimization`** | Focuses on storefront speed and UX: Core Web Vitals, Liquid render performance, responsive image loading, and mobile usability. | Speeding up slow Shopify themes, optimizing hero/product images, and improving mobile storefront responsiveness. |
| **`shopify-liquid`** *(legacy alias)* | Deprecated alias replaced by `shopify`. Kept for compatibility if referenced by older prompts/workflows. | Prefer **`shopify`** for all new work. |
| **`shopify-use-shopify-cli`** *(legacy alias)* | Deprecated alias replaced by `shopify`. Covers CLI config validation (`shopify.app.toml`, `shopify.extension.toml`), security audits, and store-scoped CLI commands. | Prefer **`shopify`** for all new work. |

---

### 2. UI/UX, Storefront Design & Conversion

| Skill | What It Does | When to Use It |
| :--- | :--- | :--- |
| **`hallmark`** | High-craft website and page design system built so new pages look intentionally designed rather than AI-generated. Supports `/hallmark redesign <path>` and `/hallmark audit <path>`. | Designing a brand-new storefront page, hero, or custom marketing site from scratch (or explicitly redesigning/auditing an existing one). |
| **`ui-ux-pro-max`** | Searchable UI/UX design intelligence: 79 styles, 192 product palettes, 74 font pairings, 119 UX guidelines, 105 icons, 17 GSAP presets, 25 chart types, and 22 stacks. | Choosing palettes, typography, spacing, layout systems, responsive patterns, or auditing UI/UX quality across web/app interfaces. |
| **`frontend-design`** | Design-lead approach for distinctive, intentional visual identity—deliberate typography, color, and layout tailored to the brand/industry. | Building custom UI sections or storefronts that need a unique brand identity rather than generic templates. |
| **`design-taste-frontend`** | Anti-slop frontend system focused on clean copy, real product UI/photography, disciplined sectioning, quiet micro-interactions, and browser-verified polish. | Polishing or restyling company, product, or shop pages—especially when a page feels generic or "AI-made." |
| **`landing-page-design`** | Complete system for high-converting landing pages: intake questions, page structure, layout selection, conversion copywriting, SEO, and strict visual rules. | Building, editing, or reviewing product landing pages, campaign pages, or marketing sections. |
| **`cro`** | Conversion Rate Optimization expert for diagnosing why pages or forms aren't converting and prioritizing high-impact changes. | Improving add-to-cart/lead conversion on product pages, landing pages, pricing pages, or checkout/lead forms. |
| **`web-perf`** | Audits page load performance using Chrome DevTools MCP: Core Web Vitals (`LCP`, `INP`, `CLS`), `FCP`, `TBT`, render-blocking resources, layout shifts, and caching. | Profiling slow pages, diagnosing Lighthouse drops, and eliminating render-blocking assets or layout shifts. |
| **`seo-audit`** | Diagnoses technical and on-page SEO issues: indexing, canonicals, `hreflang`, redirects, titles/meta, Core Web Vitals, and local SEO. | Auditing a store/site for ranking drops, crawl/indexing problems, or technical SEO hygiene. |

---

### 3. Automated Engineering & Team Workflow

| Skill | What It Does | When to Use It |
| :--- | :--- | :--- |
| **`brainstorming`** | Guides structured discovery and clarifies requirements/trade-offs before writing code. | Before starting any new feature, custom app, or major theme section so requirements are crystal clear. |
| **`writing-plans`** | Turns a spec or requirement into a step-by-step, bite-sized implementation plan with exact file paths, interfaces, and tests. | Before implementing multi-step features or complex refactors. |
| **`executing-plans`** | Executes an implementation plan task by task in the current session with clean checkpoints. | Carrying out a written plan end-to-end without skipping steps. |
| **`systematic-debugging`** | Enforces root-cause investigation before attempting any fix—no guessing or symptom patches. | Whenever you hit a Liquid error, JS bug, app crash, build failure, or unexpected behavior. |
| **`verification-before-completion`** | Requires running real verification commands and checking actual output before claiming a task is done or passing. | Before committing, opening a PR, or telling the team a feature/fix works. |
| **`requesting-code-review`** | Structures pre-merge code review checks to catch bugs, regressions, and edge cases early. | After completing a feature or major change, before merging into `main`. |
| **`receiving-code-review`** | Ensures code review feedback is evaluated with technical rigor and verified rather than blindly applied. | When addressing PR review comments from teammates or automated reviewers. |
| **`github`** | Assists with GitHub workflows (PRs, issues, CI runs, and API queries) using the `gh` CLI. | Creating PRs, checking CI status, triaging issues, or collaborating across the team repo. |

---

## New Device Setup Guide

### 1. Install Prerequisites
On the developer's machine, install:
- **Node.js & npm**
- **Git**
- **Shopify CLI**:
  ```bash
  # macOS (Homebrew)
  brew install shopify-cli

  # or via npm
  npm install -g @shopify/cli
  ```
- **Antigravity**

### 2. Install These Skills
Clone this repository and run the installer:

```bash
git clone https://github.com/noir-and-blanco/ai-skill.git
cd ai-skill
chmod +x install.sh

# Copy skills into ~/.gemini/config/skills/
./install.sh

# OR symlink them (recommended so `git pull` updates skills automatically)
./install.sh --symlink
```

After installing, **start a new Antigravity session** (or restart Antigravity) so the skills are loaded.

### 3. Authenticate Shopify CLI (Team Account Scoping)
1. Invite the developer as a **Team member** in **Shopify Partner Dashboard → Settings → Team** with only the permissions they need (e.g., specific Development stores, Manage apps, or Collaborator access on assigned stores).
2. On their machine, have them authenticate Shopify CLI using **their own Partner Team account**:
   ```bash
   shopify theme list --store <their-dev-store.myshopify.com>
   ```
3. Antigravity will inherit only that Team member's Shopify Partner permissions.

### Team Safety Guardrails
- Always pass `--store <store-domain.myshopify.com>` explicitly in CLI commands.
- Push theme changes to an unpublished/staging theme (`shopify theme push --unpublished`) or a Development store before publishing to a live store.
