<div align="center">

# Noir & Blanco — AI Skills Pack

**A production-ready Antigravity skills repository for Shopify agencies, storefront designers, SEO specialists, performance marketers, and engineering teams.**

![Skills](https://img.shields.io/badge/Skills-43_Curated-111111?style=for-the-badge)
![Departments](https://img.shields.io/badge/Departments-5_Teams-0A66C2?style=for-the-badge)
![Shopify](https://img.shields.io/badge/Shopify-CLI_%26_Liquid_Ready-95BF47?style=for-the-badge)
![Install](https://img.shields.io/badge/Setup-One_Command-6E40C9?style=for-the-badge)

</div>

---

## Why This Repository Exists

Out of **1,170+ general-purpose skills** available locally, most are unrelated to e-commerce and software delivery. This repository curates the **43 highest-impact skills** across **5 core departments**, organized so any teammate can install only what their role needs—or the full agency stack—in seconds.

### Recommendation Tiers
- **Essential** — Used on almost every project; highest day-to-day leverage.
- **High-Impact** — Strongly recommended for quality, speed, conversion, and polish.
- **Specialized** — Used for targeted tasks (animations, programmatic SEO, SMS/popups, PR reviews).

---

## Quick Start (Any Mac / Linux Device)

```bash
git clone https://github.com/noir-and-blanco/ai-skill.git
cd ai-skill
chmod +x install.sh

# Install everything (recommended for full-stack builders)
./install.sh --symlink
```

### Role-Based Presets

Install only what a specific team member needs:

| Role / Department | Command | What Gets Installed |
| :--- | :--- | :--- |
| **Full Agency Stack** | `./install.sh --all --symlink` | All **43** skills across all 5 departments |
| **Shopify Developer** | `./install.sh --shopify --symlink` | Shopify & Liquid stack + debugging, verification, GitHub |
| **UI/UX & Brand Designer** | `./install.sh --design --symlink` | Design systems, Hallmark, UI/UX Pro Max, responsive & GSAP |
| **SEO Specialist** | `./install.sh --seo --symlink` | Technical SEO, AI Search (GEO), programmatic SEO & Schema |
| **Performance Marketer** | `./install.sh --marketing --symlink` | Paid ads, CRO, A/B testing, GA4/attribution, copy, email/SMS + SEO |
| **Software / QA Engineer** | `./install.sh --dev --symlink` | Planning, TDD, debugging, browser QA, web-perf & code review |

> **Tip:** Using `--symlink` links each skill folder directly to your cloned repo so teammates get updates anytime with `git pull`. Restart Antigravity (or start a new session) after installing.

---

## Department-by-Department Skill Directory

### 1. Shopify & E-Commerce (`7 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `shopify` | **Essential** | **Official unified Shopify AI Toolkit.** Covers Admin/Storefront GraphQL, Liquid, theme blocks, Hydrogen, Shopify Functions, Polaris extensions (Admin, Checkout, Customer Account, POS), Flow, metafields/metaobjects, and Shopify CLI. |
| `shopify-liquid-themes` | **Essential** | Generates clean `.liquid` sections, blocks, and snippets with valid `{% schema %}` JSON, `LiquidDoc` headers, translation keys, and scoped CSS/JS. |
| `liquid-theme-standards` | **High-Impact** | Enforces BEM naming, design tokens, CSS custom properties, Web Components, defensive CSS, and progressive enhancement inside Shopify themes. |
| `liquid-theme-a11y` | **High-Impact** | Implements **WCAG 2.2** accessibility for e-commerce components: product cards, carousels, cart drawers, price displays, filters, forms, and modals. |
| `shopify-theme-optimization` | **High-Impact** | Speeds up Shopify storefronts: Core Web Vitals, Liquid render efficiency, responsive image loading, and mobile UX. |
| `shopify-liquid` | *Legacy Alias* | Deprecated alias superseded by `shopify` (kept for backward compatibility with older prompts). |
| `shopify-use-shopify-cli` | *Legacy Alias* | Deprecated alias superseded by `shopify` (kept for backward compatibility with older prompts). |

---

### 2. UI/UX, Brand & Motion Design (`9 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `hallmark` | **Essential** | High-craft website and page design system so new storefronts and landing pages look custom-designed rather than AI-generated. Supports `/hallmark redesign <path>` and `/hallmark audit <path>`. |
| `ui-ux-pro-max` | **Essential** | Design intelligence engine with 79 styles, 192 product palettes, 74 font pairings, 119 UX guidelines, 105 icons, 17 GSAP presets, and 25 chart types. |
| `frontend-design` | **High-Impact** | Design-lead workflow for distinctive visual identity—intentional typography, palette, and layout tailored to the brand. |
| `design-taste-frontend` | **High-Impact** | Anti-slop polish system: sharp copy, disciplined sectioning, real product UI/imagery, quiet micro-interactions, and browser-verified finish. |
| `landing-page-design` | **High-Impact** | End-to-end system for high-converting landing pages: structure, layout selection, conversion copywriting, visual hierarchy, and CTAs. |
| `responsive-design` | **High-Impact** | Ensures mobile-first layouts, fluid typography, and clean breakpoint behavior across phones, tablets, and desktops. |
| `gsap-core` | **Specialized** | Core GSAP animation patterns (tweens, timelines, easing) for interactive storefront elements. |
| `gsap-scrolltrigger` | **Specialized** | Scroll-driven reveals, pinned sections, and storytelling product pages using GSAP ScrollTrigger. |
| `gsap-performance` | **Specialized** | Keeps animations at a smooth 60fps using GPU-composited transforms, avoiding layout thrashing and jank. |

---

### 3. SEO & AI Search (`4 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `seo-audit` | **Essential** | Full technical and on-page SEO diagnosis: crawlability, indexing, canonicals, `hreflang`, redirects, titles/meta, and Core Web Vitals. |
| `ai-seo` | **High-Impact** | Optimizes brand and product pages for AI search engines and LLM visibility (GEO / AI Overviews / citation readiness). |
| `schema` | **High-Impact** | Implements and validates JSON-LD structured data (`Product`, `Offer`, `Review`, `FAQ`, `BreadcrumbList`, `Organization`) for rich search results. |
| `programmatic-seo` | **Specialized** | Designs scalable SEO landing/collection page templates without thin or duplicate content issues. |

---

### 4. Performance Marketing, CRO & Analytics (`12 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `cro` | **Essential** | Diagnoses why product, landing, or checkout pages aren't converting and prioritizes high-ROI experiments. |
| `ads` | **Essential** | Paid acquisition strategy and campaign structure across Meta, Google, and TikTok Ads. |
| `ad-creative` | **High-Impact** | Crafts scroll-stopping ad hooks, angles, static/video briefs, and creative testing matrices. |
| `conversion-tracking` | **Essential** | Sets up and audits pixels, Meta CAPI, Google Tag Manager, and enhanced e-commerce event tracking. |
| `analytics` | **High-Impact** | GA4 reporting, funnel analysis, cohort tracking, and store KPI measurement. |
| `attribution` | **Specialized** | Multi-touch attribution modeling, UTM hygiene, and channel ROI evaluation. |
| `ab-testing` | **High-Impact** | Hypothesis framing, sample-size sanity checks, and clean A/B test evaluation without false positives. |
| `copywriting` | **High-Impact** | Direct-response storefront, PDP, hero, and campaign copywriting focused on clarity and conversion. |
| `copy-editing` | **Specialized** | Tightens existing copy to remove fluff, sharpen value propositions, and improve readability. |
| `emails` | **High-Impact** | Lifecycle and retention email flows: welcome series, abandoned cart, post-purchase, and win-back. |
| `sms` | **Specialized** | High-intent SMS campaign and automation flows with compliance and frequency best practices. |
| `popups` | **Specialized** | High-converting, non-annoying modals, slide-ins, exit-intent offers, and email/SMS capture bars. |

---

### 5. Development, QA & Performance (`11 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `brainstorming` | **Essential** | Clarifies requirements, edge cases, and architecture before writing any code. |
| `writing-plans` | **High-Impact** | Breaks complex features into clear, step-by-step implementation plans with exact files and verification steps. |
| `executing-plans` | **High-Impact** | Executes multi-step plans reliably task by task without skipping verification. |
| `systematic-debugging` | **Essential** | Enforces root-cause investigation before applying any fix—eliminates guesswork on Liquid, JS, or app bugs. |
| `web-perf` | **Essential** | Audits Core Web Vitals (`LCP`, `INP`, `CLS`), render-blocking resources, and network waterfalls via Chrome DevTools. |
| `browser-qa` | **High-Impact** | Runs structured real-browser QA checks for layout, console errors, interactions, and checkout/cart flows. |
| `verification-before-completion` | **Essential** | Requires real command/test evidence before claiming any feature or bugfix is complete. |
| `test-driven-development` | **Specialized** | Writes failing tests first before implementing app/function logic. |
| `requesting-code-review` | **Specialized** | Prepares clean context and runs pre-merge review checks before merging to `main`. |
| `receiving-code-review` | **Specialized** | Evaluates PR review feedback with technical rigor before applying changes. |
| `github` | **High-Impact** | Automates PRs, issues, CI checks, and repository workflows via `gh` CLI. |

---

## End-to-End Agency Workflow

```text
1. Discover & Plan   → brainstorming + writing-plans
2. Design & Copy     → hallmark + ui-ux-pro-max + landing-page-design + copywriting
3. Build Storefront  → shopify + shopify-liquid-themes + liquid-theme-standards + liquid-theme-a11y
4. SEO & Tracking    → seo-audit + ai-seo + schema + conversion-tracking + analytics
5. Growth & Launch   → ads + ad-creative + cro + ab-testing + emails + web-perf
6. QA & Ship         → browser-qa + systematic-debugging + verification-before-completion + github
```

---

## Team Onboarding & Shopify Partner Security

### 1. Prerequisites on Each Machine
- **Node.js & npm**
- **Git**
- **Shopify CLI**:
  ```bash
  brew install shopify-cli   # macOS
  # or: npm install -g @shopify/cli
  ```
- **Antigravity**

### 2. Scoped Shopify Partner Access (Important)
1. Invite each developer as a **Team member** in **Shopify Partner Dashboard → Settings → Team** (never share the Partner Owner login).
2. Grant only the permissions required for their role (specific Development stores, Manage apps, or Collaborator access on assigned client stores).
3. Each developer logs into Shopify CLI with **their own Partner Team account**:
   ```bash
   shopify theme list --store <assigned-store.myshopify.com>
   ```
4. Antigravity automatically inherits only that developer's scoped Shopify Partner permissions.

### 3. Production Guardrails
- Always pass `--store <store-domain.myshopify.com>` explicitly in CLI commands.
- Push theme edits to an unpublished/staging theme (`shopify theme push --unpublished`) or a Development store before publishing live.

---

## Repository Structure

```text
ai-skill/
├── README.md        # Agency skill directory, presets & onboarding guide
├── install.sh       # Preset-aware installer (--all, --shopify, --design, --seo, --marketing, --dev)
├── .gitignore
└── skills/          # 43 curated skill folders
```
