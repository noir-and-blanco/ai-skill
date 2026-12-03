# Shopify Antigravity Skills Pack

A curated collection of Antigravity skills for automated **Shopify store, theme, and app development**, UI/UX design, conversion optimization, and team engineering workflows.

## Included Skills (23)

### Core Shopify Development
- `shopify` — General Shopify development workflows
- `shopify-use-shopify-cli` — Running Shopify CLI commands safely and accurately
- `shopify-liquid` — Liquid templating language patterns
- `shopify-liquid-themes` — Shopify theme architecture, sections, blocks, and schemas
- `shopify-theme-optimization` — Theme speed, Core Web Vitals, image loading, and mobile UX
- `liquid-theme-standards` — Theme coding standards and conventions
- `liquid-theme-a11y` — Storefront accessibility standards

### UI/UX, Storefront Design & Growth
- `hallmark` — High-craft website/page design
- `ui-ux-pro-max` — UI/UX design intelligence
- `frontend-design` — Polished custom storefront UI sections
- `design-taste-frontend` — Elevated frontend design direction
- `landing-page-design` — Landing page architecture and layout
- `cro` — Conversion rate optimization
- `web-perf` — Frontend performance optimization
- `seo-audit` — Technical SEO auditing

### Automated Engineering & Team Workflow
- `brainstorming` — Requirement discovery and design before coding
- `writing-plans` — Multi-step implementation planning
- `executing-plans` — Structured plan execution
- `systematic-debugging` — Root-cause debugging
- `verification-before-completion` — Mandatory verification before finishing tasks
- `requesting-code-review` — Pre-merge code review checks
- `receiving-code-review` — Handling code review feedback rigorously
- `github` — GitHub PRs, issues, and CI workflows via `gh` CLI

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

# OR symlink them (recommended if you want updates via `git pull`)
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
