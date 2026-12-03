<div align="center">

<img src="./assets/banner.svg" alt="Noir & Blanco Universal AI Skills Pack" width="100%" />

<br />

[![Skills](https://img.shields.io/badge/Skills-77_Curated-111111?style=for-the-badge)](./skills)
[![Departments](https://img.shields.io/badge/Departments-7_Teams-0A66C2?style=for-the-badge)](#skill-directory)
[![Universal](https://img.shields.io/badge/OS-macOS_%7C_Linux_%7C_Windows-6E40C9?style=for-the-badge)](#quick-install-every-os--every-llm)
[![Shopify](https://img.shields.io/badge/Shopify-CLI_%26_Liquid_Ready-95BF47?style=for-the-badge)](#team-onboarding--shopify-partner-security)

<p>
  <a href="#quick-install-every-os--every-llm">Quick Install</a> •
  <a href="#supported-ai-coding-tools">Supported LLMs</a> •
  <a href="#role-based-presets">Role Presets</a> •
  <a href="#skill-directory">Skill Directory</a> •
  <a href="#end-to-end-agency-workflow">Workflow</a> •
  <a href="#team-onboarding--shopify-partner-security">Shopify Security</a>
</p>

</div>

---

## Quick Install (Every OS & Every LLM)

Every skill in this repository follows the open **`SKILL.md` Agent Skills standard** and works across **Claude Code, OpenAI Codex, Cursor, Antigravity, and OpenCode**.

### Option A: Universal CLI (macOS, Linux & Windows)
```bash
npx skills add noir-and-blanco/ai-skill -g -y
```

### Option B: macOS / Linux (`install.sh`)
```bash
git clone https://github.com/noir-and-blanco/ai-skill.git && cd ai-skill && chmod +x install.sh

# Install all 77 skills for ALL major LLMs at once
./install.sh --target all --symlink

# Or install by LLM + Department
./install.sh --target claude --shopify --symlink
./install.sh --target cursor --design --symlink
```

### Option C: Windows PowerShell (`install.ps1`)
```powershell
git clone https://github.com/noir-and-blanco/ai-skill.git; cd ai-skill

# Install all 77 skills for ALL major LLMs at once
.\install.ps1 -Target all

# Or install by LLM + Department
.\install.ps1 -Target claude -Preset shopify
.\install.ps1 -Target cursor -Preset design
```

> **Tip:** On macOS/Linux, `--symlink` links each skill folder to your cloned repo so teammates get updates anytime with `git pull`. Restart your AI coding tool (or start a new session) after installing.

---

## Supported AI Coding Tools

| AI Tool / LLM | macOS / Linux Flag | Windows Flag | Install Directory |
| :--- | :--- | :--- | :--- |
| **Claude Code** | `--target claude` | `-Target claude` | `~/.claude/skills` |
| **OpenAI Codex** | `--target codex` | `-Target codex` | `~/.codex/skills` |
| **Cursor** | `--target cursor` | `-Target cursor` | `~/.cursor/skills` |
| **Antigravity / Gemini** | `--target antigravity` *(default)* | `-Target antigravity` *(default)* | `~/.gemini/config/skills` |
| **OpenCode** | `--target opencode` | `-Target opencode` | `~/.config/opencode/skills` |
| **Universal (`agents`)** | `--target agents` | `-Target agents` | `~/.agents/skills` |
| **All Major LLMs** | `--target all` | `-Target all` | All 6 directories above |
| **Project-Local (Any LLM)** | `--path ./.agents/skills` | `-CustomPath .\.agents\skills` | Scoped to a single repo |

---

## Role-Based Presets

| Role / Department | macOS / Linux | Windows PowerShell | Included Skills |
| :--- | :--- | :--- | :--- |
| **Full Agency Stack** | `--all` *(default)* | `-Preset all` | All **77** skills across all 7 departments |
| **Shopify Developer** | `--shopify` | `-Preset shopify` | Shopify & Liquid stack + `gstack`, debugging, verification, GitHub |
| **UI/UX, Brand & Motion** | `--design` | `-Preset design` | Design systems, Hallmark, UI/UX Pro Max, Lenis, GSAP & Three.js |
| **Motion & 3D Specialist** | `--motion` | `-Preset motion` | `cinematic-gsap-lenis-motion-system`, GSAP suite, Scroll & Three.js |
| **SEO Specialist** | `--seo` | `-Preset seo` | Technical SEO, AI Search (GEO), programmatic SEO & Schema |
| **Performance Marketer** | `--marketing` | `-Preset marketing` | Paid ads, CRO, A/B testing, GA4/attribution, copy, email/SMS + SEO |
| **Software / QA Engineer** | `--dev` | `-Preset dev` | `gstack`, planning, TDD, debugging, browser QA, web-perf & code review |
| **Reverse Eng. & Cloning** | `--clone` | `-Preset clone` | `reverse-engineer-*` + full 11-skill `replica-*` pipeline |
| **App & Storefront Security** | `--security` | `-Preset security` | OWASP API, XSS, OAuth2, JWT, CORS, BOLA/IDOR, secrets & CI/CD |

---

## End-to-End Agency Workflow

```mermaid
flowchart LR
  A["1. Discover & Recon<br/>brainstorming · reverse-engineer · replica-recon"] --> B["2. Design & Motion<br/>hallmark · ui-ux-pro-max · lenis · gsap"]
  B --> C["3. Build Storefront<br/>shopify · liquid-themes · a11y"]
  C --> D["4. SEO & Tracking<br/>seo-audit · ai-seo · schema · ga4"]
  D --> E["5. Growth & Launch<br/>ads · ad-creative · cro · emails · web-perf"]
  E --> F["6. Security & QA<br/>owasp-api · xss · browser-qa · gstack"]
```

---

## Skill Directory

> **Recommendation Tiers:** **Essential** (core daily driver) · **High-Impact** (quality, speed & conversion) · **Specialized** (targeted workflows)

<details open>
<summary><strong>1. Shopify &amp; E-Commerce (7 skills)</strong></summary>

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `shopify` | **Essential** | **Official unified Shopify AI Toolkit.** Admin/Storefront GraphQL, Liquid, theme blocks, Hydrogen, Shopify Functions, Polaris extensions, Flow, metafields, and Shopify CLI. |
| `shopify-liquid-themes` | **Essential** | Generates `.liquid` sections, blocks, and snippets with valid `{% schema %}` JSON, `LiquidDoc` headers, translation keys, and scoped CSS/JS. |
| `liquid-theme-standards` | **High-Impact** | Enforces BEM naming, design tokens, CSS custom properties, Web Components, defensive CSS, and progressive enhancement. |
| `liquid-theme-a11y` | **High-Impact** | Implements **WCAG 2.2** accessibility for product cards, carousels, cart drawers, price displays, filters, forms, and modals. |
| `shopify-theme-optimization` | **High-Impact** | Speeds up Shopify storefronts: Core Web Vitals, Liquid render efficiency, responsive image loading, and mobile UX. |
| `shopify-liquid` | *Legacy* | Deprecated alias superseded by `shopify` (kept for backward compatibility). |
| `shopify-use-shopify-cli` | *Legacy* | Deprecated alias superseded by `shopify` (kept for backward compatibility). |

</details>

<details>
<summary><strong>2. UI/UX, Brand &amp; Motion Design — Lenis, GSAP &amp; 3D (18 skills)</strong></summary>

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `hallmark` | **Essential** | High-craft website and page design system so new storefronts look custom-designed rather than AI-generated (`/hallmark redesign`, `/hallmark audit`). |
| `ui-ux-pro-max` | **Essential** | Design intelligence engine: 79 styles, 192 product palettes, 74 font pairings, 119 UX guidelines, 105 icons, 17 GSAP presets, and 25 chart types. |
| `frontend-design` | **High-Impact** | Design-lead workflow for distinctive visual identity—intentional typography, palette, and layout tailored to the brand. |
| `design-taste-frontend` | **High-Impact** | Anti-slop polish system: sharp copy, disciplined sectioning, real product UI/imagery, quiet micro-interactions, and browser-verified finish. |
| `landing-page-design` | **High-Impact** | End-to-end system for high-converting landing pages: structure, layout selection, conversion copywriting, visual hierarchy, and CTAs. |
| `responsive-design` | **High-Impact** | Ensures mobile-first layouts, fluid typography, and clean breakpoint behavior across all viewports. |
| `animate-ui` | **Specialized** | Animated UI component patterns for interactive storefronts and web apps. |
| `cinematic-gsap-lenis-motion-system` | **High-Impact** | Combines **GSAP + Lenis** smooth scrolling into a cohesive, agency-grade cinematic motion architecture. |
| `scroll-experience` | **High-Impact** | Crafts scroll-driven storytelling, pacing, and interactive page transitions. |
| `gsap-core` | **High-Impact** | Core GSAP animation patterns (tweens, eases, selectors, cleanup). |
| `gsap-scrolltrigger` | **High-Impact** | Scroll-driven reveals, pinned sections, scrubbers, and storytelling product pages. |
| `gsap-timeline` | **Specialized** | Choreographs complex multi-step GSAP timelines and sequenced hero animations. |
| `gsap-plugins` | **Specialized** | Integrates advanced GSAP plugins (ScrollSmoother, SplitText, Flip, MorphSVG). |
| `gsap-utils` | **Specialized** | Uses `gsap.utils` (`clamp`, `mapRange`, `snap`, `wrap`, `toArray`) for clean motion helpers. |
| `gsap-frameworks` | **Specialized** | Framework-safe GSAP integration (Vue, Astro, Vanilla/Liquid, Hydrogen). |
| `gsap-react` | **Specialized** | React-specific GSAP (`useGSAP`) lifecycle and cleanup patterns for Hydrogen and Next.js. |
| `gsap-performance` | **High-Impact** | Keeps animations at a smooth 60fps using GPU-composited transforms, avoiding layout thrashing. |
| `threejs-skills` | **Specialized** | Builds 3D scenes, WebGL product showcases, and interactive visual experiences with Three.js. |

</details>

<details>
<summary><strong>3. SEO &amp; AI Search (4 skills)</strong></summary>

| Skill | Tier | What It Does & Best Use Case |
| :--- | :--- | :--- |
| `seo-audit` | **Essential** | Full technical and on-page SEO diagnosis: crawlability, indexing, canonicals, `hreflang`, redirects, titles/meta, and Core Web Vitals. |
| `ai-seo` | **High-Impact** | Optimizes brand and product pages for AI search engines and LLM visibility (GEO / AI Overviews / citation readiness). |
| `schema` | **High-Impact** | Implements and validates JSON-LD structured data (`Product`, `Offer`, `Review`, `FAQ`, `BreadcrumbList`, `Organization`). |
| `programmatic-seo` | **Specialized** | Designs scalable SEO landing/collection page templates without thin or duplicate content issues. |

</details>

<details>
<summary><strong>4. Performance Marketing, CRO &amp; Analytics (13 skills)</strong></summary>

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
| `popups` | **Specialized** | High-converting modals, slide-ins, exit-intent offers, and email/SMS capture bars. |
| `reverse-engineer-marketing` | **High-Impact** | Deconstructs competitor funnels, positioning, ad angles, pricing, and retention loops. |

</details>

<details>
<summary><strong>5. Development, QA &amp; Performance (12 skills)</strong></summary>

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

</details>

<details>
<summary><strong>6. Reverse Engineering &amp; Replica Cloning (12 skills)</strong></summary>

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

</details>

<details>
<summary><strong>7. Application, API &amp; Storefront Security (11 skills)</strong></summary>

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

</details>

---

## Team Onboarding & Shopify Partner Security

1. **Prerequisites:** Install **Node.js & npm**, **Git**, and **Shopify CLI** (`brew install shopify-cli` on macOS, or `npm install -g @shopify/cli` on Windows/Linux).
2. **Scoped Partner Access:** Invite each developer as a **Team member** in **Shopify Partner Dashboard → Settings → Team** (never share the Partner Owner login). Grant only the stores/apps they need.
3. **Authenticate per Developer:** Each developer signs into Shopify CLI with **their own Partner Team account**:
   ```bash
   shopify theme list --store <assigned-store.myshopify.com>
   ```
4. **Production Guardrails:** Always pass `--store <store-domain.myshopify.com>` explicitly and push theme changes to an unpublished/staging theme (`shopify theme push --unpublished`) or Development store before publishing live.

---

## Repository Structure

```text
ai-skill/
├── assets/
│   └── banner.svg   # Hero banner
├── install.sh       # macOS / Linux installer (all major LLMs + presets)
├── install.ps1      # Windows PowerShell installer (all major LLMs + presets)
├── README.md        # Documentation & directory
└── skills/          # 77 portable SKILL.md packages
```
