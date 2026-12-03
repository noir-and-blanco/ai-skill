<div align="center">

# Noir & Blanco — Universal AI Skills Pack

**A production-ready, cross-LLM skills repository for Shopify, storefront design, motion, SEO, performance marketing, engineering, cloning, and application security.**

![Skills](https://img.shields.io/badge/Skills-77_Curated-111111?style=for-the-badge)
![Departments](https://img.shields.io/badge/Departments-7_Teams-0A66C2?style=for-the-badge)
![LLMs](https://img.shields.io/badge/Compatible-Claude_%7C_Codex_%7C_Cursor_%7C_Antigravity_%7C_OpenCode-6E40C9?style=for-the-badge)
![Shopify](https://img.shields.io/badge/Shopify-CLI_%26_Liquid_Ready-95BF47?style=for-the-badge)

</div>

---

## Built for Every Major AI Coding Tool

Every skill in this repository follows the open **`SKILL.md` Agent Skills standard**, so the exact same pack works across your team regardless of which AI coding assistant each person uses:

| AI Tool / LLM | Target Flag | Install Path |
| :--- | :--- | :--- |
| **Claude Code** | `--target claude` | `~/.claude/skills` |
| **OpenAI Codex** | `--target codex` | `~/.codex/skills` |
| **Cursor** | `--target cursor` | `~/.cursor/skills` |
| **Antigravity / Gemini** | `--target antigravity` *(default)* | `~/.gemini/config/skills` |
| **OpenCode** | `--target opencode` | `~/.config/opencode/skills` |
| **Universal (`agents`)** | `--target agents` | `~/.agents/skills` |
| **All Major LLMs at Once** | `--target all` | Installs into all 6 directories above |
| **Project-Local (Any LLM)** | `--path ./.agents/skills` | Scopes skills to a single repo |

---

## Quick Start (Any Mac / Linux Device)

```bash
git clone https://github.com/noir-and-blanco/ai-skill.git
cd ai-skill
chmod +x install.sh

# Install all 77 skills for ALL major LLMs (Claude, Codex, Cursor, Antigravity, OpenCode)
./install.sh --target all --symlink

# Or install for a specific LLM + role:
./install.sh --target claude --shopify --symlink
./install.sh --target cursor --design --symlink
```

### Role-Based Presets

| Role / Department | Preset Flag | What Gets Installed |
| :--- | :--- | :--- |
| **Full Agency Stack** | `--all` *(default)* | All **77** skills across all 7 departments |
| **Shopify Developer** | `--shopify` | Shopify & Liquid stack + `gstack`, debugging, verification, GitHub |
| **UI/UX, Brand & Motion** | `--design` | Design systems, Hallmark, UI/UX Pro Max, Lenis, GSAP & Three.js |
| **Motion & 3D Specialist** | `--motion` | `cinematic-gsap-lenis-motion-system`, GSAP suite, Scroll & Three.js |
| **SEO Specialist** | `--seo` | Technical SEO, AI Search (GEO), programmatic SEO & Schema |
| **Performance Marketer** | `--marketing` | Paid ads, CRO, A/B testing, GA4/attribution, copy, email/SMS, reverse-engineering + SEO |
| **Software / QA Engineer** | `--dev` | `gstack`, planning, TDD, debugging, browser QA, web-perf & code review |
| **Reverse Eng. & Cloning** | `--clone` | `reverse-engineer-*` + full 11-skill `replica-*` pipeline |
| **App & Storefront Security** | `--security` | OWASP API, XSS, OAuth2, JWT, CORS, BOLA/IDOR, secrets & CI/CD hardening |

> **Tip:** Using `--symlink` links each skill folder directly to your cloned repo so teammates get updates anytime with `git pull`. Restart your AI coding tool (or start a new session) after installing.

---

## Recommendation Tiers
- **Essential** — Used on almost every project; highest day-to-day leverage.
- **High-Impact** — Strongly recommended for quality, speed, conversion, security, and polish.
- **Specialized** — Used for targeted workflows (Lenis/GSAP motion, 3D WebGL, competitor cloning, programmatic SEO, SMS/popups).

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
| `shopify-liquid` | *Legacy Alias* | Deprecated alias superseded by `shopify` (kept for backward compatibility). |
| `shopify-use-shopify-cli` | *Legacy Alias* | Deprecated alias superseded by `shopify` (kept for backward compatibility). |

---

### 2. UI/UX, Brand & Motion Design (`18 skills`)

#### UI/UX & Storefront Design
| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `hallmark` | **Essential** | High-craft website and page design system so new storefronts and landing pages look custom-designed rather than AI-generated. Supports `/hallmark redesign <path>` and `/hallmark audit <path>`. |
| `ui-ux-pro-max` | **Essential** | Design intelligence engine with 79 styles, 192 product palettes, 74 font pairings, 119 UX guidelines, 105 icons, 17 GSAP presets, and 25 chart types. |
| `frontend-design` | **High-Impact** | Design-lead workflow for distinctive visual identity—intentional typography, palette, and layout tailored to the brand. |
| `design-taste-frontend` | **High-Impact** | Anti-slop polish system: sharp copy, disciplined sectioning, real product UI/imagery, quiet micro-interactions, and browser-verified finish. |
| `landing-page-design` | **High-Impact** | End-to-end system for high-converting landing pages: structure, layout selection, conversion copywriting, visual hierarchy, and CTAs. |
| `responsive-design` | **High-Impact** | Ensures mobile-first layouts, fluid typography, and clean breakpoint behavior across phones, tablets, and desktops. |
| `animate-ui` | **Specialized** | Animated UI component patterns for interactive storefronts and web apps. |

#### Lenis, GSAP & 3D Motion
| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `cinematic-gsap-lenis-motion-system` | **High-Impact** | Combines **GSAP + Lenis** smooth scrolling into a cohesive, agency-grade cinematic motion architecture. |
| `scroll-experience` | **High-Impact** | Crafts scroll-driven storytelling, pacing, and interactive page transitions. |
| `gsap-core` | **High-Impact** | Core GSAP animation patterns (tweens, eases, selectors, cleanup) for interactive storefront elements. |
| `gsap-scrolltrigger` | **High-Impact** | Scroll-driven reveals, pinned sections, scrubbers, and storytelling product pages using GSAP ScrollTrigger. |
| `gsap-timeline` | **Specialized** | Choreographs complex multi-step GSAP timelines and sequenced hero/section animations. |
| `gsap-plugins` | **Specialized** | Integrates advanced GSAP plugins (ScrollSmoother, SplitText, Flip, MorphSVG, etc.). |
| `gsap-utils` | **Specialized** | Uses `gsap.utils` (`clamp`, `mapRange`, `snap`, `wrap`, `toArray`) for clean math and motion helpers. |
| `gsap-frameworks` | **Specialized** | Framework-safe GSAP integration patterns (Vue, Astro, Vanilla/Liquid, Hydrogen). |
| `gsap-react` | **Specialized** | React-specific GSAP (`useGSAP`) lifecycle and cleanup patterns for Hydrogen and Next.js storefronts. |
| `gsap-performance` | **High-Impact** | Keeps animations at a smooth 60fps using GPU-composited transforms, avoiding layout thrashing and jank. |
| `threejs-skills` | **Specialized** | Builds 3D scenes, WebGL product showcases, and interactive visual experiences with Three.js. |

---

### 3. SEO & AI Search (`4 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `seo-audit` | **Essential** | Full technical and on-page SEO diagnosis: crawlability, indexing, canonicals, `hreflang`, redirects, titles/meta, and Core Web Vitals. |
| `ai-seo` | **High-Impact** | Optimizes brand and product pages for AI search engines and LLM visibility (GEO / AI Overviews / citation readiness). |
| `schema` | **High-Impact** | Implements and validates JSON-LD structured data (`Product`, `Offer`, `Review`, `FAQ`, `BreadcrumbList`, `Organization`) for rich search results. |
| `programmatic-seo` | **Specialized** | Designs scalable SEO landing/collection page templates without thin or duplicate content issues. |

---

### 4. Performance Marketing, CRO & Analytics (`13 skills`)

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
| `reverse-engineer-marketing` | **High-Impact** | Deconstructs competitor funnels, positioning, ad angles, pricing, and retention loops. |

---

### 5. Development, QA & Performance (`12 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `gstack` | **Essential** | Smart workflow router across planning, review, QA, shipping, docs, security, and design. |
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

### 6. Reverse Engineering & Replica Cloning (`12 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `reverse-engineer-anything` | **High-Impact** | Systematic reverse-engineering of reference websites, apps, architectures, and UI behaviors. |
| `replica-recon` | **High-Impact** | Phase 1: Audits and maps a target site/product's routes, flows, tech stack, and features. |
| `replica-architect` | **High-Impact** | Phase 2: Designs the clean-room architecture and data model for the rebuild. |
| `replica-brand` | **Specialized** | Phase 3: Extracts/rebuilds brand tokens, typography, color systems, and visual language. |
| `replica-design` | **High-Impact** | Phase 4: Translates the target experience into clean UI components and layouts. |
| `replica-build` | **High-Impact** | Phase 5: Builds the frontend implementation cleanly. |
| `replica-backend` | **Specialized** | Phase 6: Implements APIs, persistence, and backend workflows. |
| `replica-diff` | **Specialized** | Phase 7: Compares the rebuild against the reference target to spot visual or functional gaps. |
| `replica-test` | **Specialized** | Phase 8: End-to-end verification and test coverage of the cloned build. |
| `replica-deploy` | **Specialized** | Phase 9: Production deployment and environment configuration. |
| `replica-launch` | **Specialized** | Phase 10: Launch checklist and go-live readiness. |
| `replica-entrepreneur` | **Specialized** | Productizes and packages the replicated build for commercialization. |

---

### 7. Application, API & Storefront Security (`11 skills`)

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `testing-api-security-with-owasp-top-10` | **Essential** | Audits custom Shopify app backends, webhooks, and REST/GraphQL APIs against OWASP API Top 10 risks. |
| `testing-api-for-broken-object-level-authorization` | **Essential** | Prevents IDOR / BOLA flaws in multi-tenant apps (ensuring Store A can never read or modify Store B's data). |
| `testing-for-broken-access-control` | **High-Impact** | Verifies role, tenant, and admin permission boundaries across routes and endpoints. |
| `testing-api-authentication-weaknesses` | **High-Impact** | Audits API auth, HMAC webhook verification, and session handling. |
| `testing-oauth2-implementation-flaws` | **High-Impact** | Secures Shopify OAuth app install flows, `state` checks, and redirect URI validation. |
| `testing-jwt-token-security` | **High-Impact** | Audits App Bridge session tokens and JWT signing/expiration/algorithm verification. |
| `testing-for-xss-vulnerabilities` | **Essential** | Detects and prevents XSS in Liquid templates, storefront JS, metafield outputs, and app embeds. |
| `testing-cors-misconfiguration` | **High-Impact** | Audits CORS headers on app proxies and storefront APIs to block unauthorized cross-origin access. |
| `testing-for-sensitive-data-exposure` | **High-Impact** | Prevents API key, token, and customer PII leakage in client bundles, logs, or responses. |
| `implementing-secrets-scanning-in-ci-cd` | **Essential** | Integrates `gitleaks` / `trufflehog` secret scanning into CI/CD before code is merged. |
| `securing-github-actions-workflows` | **High-Impact** | Hardens GitHub Actions workflows against token leakage, injection, and supply-chain risks. |

---

## End-to-End Agency Workflow

```text
1. Discover & Recon  → brainstorming + reverse-engineer-anything + replica-recon
2. Design & Motion   → hallmark + ui-ux-pro-max + cinematic-gsap-lenis-motion-system + gsap-scrolltrigger
3. Build Storefront  → shopify + shopify-liquid-themes + liquid-theme-standards + liquid-theme-a11y
4. SEO & Tracking    → seo-audit + ai-seo + schema + conversion-tracking + analytics
5. Growth & Launch   → ads + ad-creative + cro + ab-testing + emails + web-perf
6. Security & QA     → testing-api-security-with-owasp-top-10 + testing-for-xss-vulnerabilities + browser-qa
7. Verify & Ship     → gstack + systematic-debugging + verification-before-completion + github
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
- Any supported AI coding tool (**Claude Code**, **OpenAI Codex**, **Cursor**, **Antigravity**, or **OpenCode**)

### 2. Scoped Shopify Partner Access (Important)
1. Invite each developer as a **Team member** in **Shopify Partner Dashboard → Settings → Team** (never share the Partner Owner login).
2. Grant only the permissions required for their role (specific Development stores, Manage apps, or Collaborator access on assigned client stores).
3. Each developer logs into Shopify CLI with **their own Partner Team account**:
   ```bash
   shopify theme list --store <assigned-store.myshopify.com>
   ```
4. Your AI coding tool automatically inherits only that developer's scoped Shopify Partner permissions.

### 3. Production Guardrails
- Always pass `--store <store-domain.myshopify.com>` explicitly in CLI commands.
- Push theme edits to an unpublished/staging theme (`shopify theme push --unpublished`) or a Development store before publishing live.

---

## Repository Structure

```text
ai-skill/
├── README.md        # Universal skill directory, LLM targets & onboarding guide
├── install.sh       # Multi-LLM, preset-aware installer (--target, --all, --shopify, --design, --motion, --seo, --marketing, --dev, --clone, --security)
├── .gitignore
└── skills/          # 77 curated SKILL.md folders
```
