<div align="center">

<img src="./assets/banner.svg" alt="Noir & Blanco Universal AI Skills Pack" width="100%" />

<br />

[![Skills](https://img.shields.io/badge/Skills-86_Curated-111111?style=for-the-badge)](./CATALOG.md)
[![OS](https://img.shields.io/badge/OS-macOS_%7C_Linux_%7C_Windows-6E40C9?style=for-the-badge)](#quick-install)
[![LLMs](https://img.shields.io/badge/LLMs-Claude_%7C_Codex_%7C_Cursor_%7C_Antigravity_%7C_OpenCode-0A66C2?style=for-the-badge)](#supported-llms)

</div>

---

## Quick Install

Works across **macOS, Linux, and Windows** and follows the open **`SKILL.md`** standard for **Claude Code, Codex, Cursor, Antigravity, and OpenCode**.

**Universal (Any OS via `npx skills`):**
```bash
npx skills add noir-and-blanco/ai-skill -g -y
```

**macOS / Linux (`install.sh`):**
```bash
git clone https://github.com/noir-and-blanco/ai-skill.git && cd ai-skill && chmod +x install.sh
./install.sh --target all --symlink
```

**Windows PowerShell (`install.ps1`):**
```powershell
git clone https://github.com/noir-and-blanco/ai-skill.git; cd ai-skill
.\install.ps1 -Target all
```

---

## Departments & Role Presets

Install everything with `--all`, or pick a single department preset (`--<preset>` on macOS/Linux, `-Preset <preset>` on Windows).  
See **[CATALOG.md](./CATALOG.md)** for the full 86-skill breakdown.

| Department | Count | Preset | Highlights |
| :--- | :---: | :--- | :--- |
| **[Shopify & E-Commerce](./CATALOG.md#1-shopify--e-commerce-7)** | 7 | `shopify` | `shopify`, `shopify-liquid-themes`, `liquid-theme-a11y`, `shopify-theme-optimization` |
| **[UI/UX, Brand & Motion](./CATALOG.md#2-uiux-brand--motion-design-20)** | 20 | `design` / `motion` | `hallmark`, `ui-ux-pro-max`, `cinematic-gsap-lenis-motion-system`, `gsap-*`, `threejs-*` |
| **[SEO & AI Search](./CATALOG.md#3-seo--ai-search-5)** | 5 | `seo` | `seo-audit`, `ai-seo`, `schema`, `structured-data-audit`, `programmatic-seo` |
| **[Marketing, CRO & Analytics](./CATALOG.md#4-performance-marketing-cro--analytics-14)** | 14 | `marketing` | `ads`, `ad-creative`, `cro`, `ab-testing`, `conversion-tracking`, `emails`, `react-email` |
| **[Dev, Headless & QA](./CATALOG.md#5-development-headless--qa-17)** | 17 | `dev` | `gstack`, `vercel-react-best-practices`, `supabase`, `ai-sdk`, `playwriter`, `web-perf` |
| **[Reverse Eng. & Cloning](./CATALOG.md#6-reverse-engineering--replica-cloning-12)** | 12 | `clone` | `reverse-engineer-anything`, `replica-recon` → `replica-launch` |
| **[App & Storefront Security](./CATALOG.md#7-application-api--storefront-security-11)** | 11 | `security` | `testing-api-security-with-owasp-top-10`, `testing-for-xss-vulnerabilities`, `implementing-secrets-scanning-in-ci-cd` |

---

## Supported LLMs

Pass `--target <name>` (macOS/Linux) or `-Target <name>` (Windows):

| Target | Path |
| :--- | :--- |
| `all` | Installs into **all 6** directories below |
| `claude` | `~/.claude/skills` |
| `codex` | `~/.codex/skills` |
| `cursor` | `~/.cursor/skills` |
| `antigravity` *(default)* | `~/.gemini/config/skills` |
| `opencode` | `~/.config/opencode/skills` |
| `agents` | `~/.agents/skills` |

> Use `--path ./.agents/skills` (or `-CustomPath .\.agents\skills`) to scope skills to a single project repo.

---

## Shopify Team Security

* **Never share a Partner Owner login** — invite each developer as a **Team member** in **Shopify Partner Dashboard → Settings → Team** with only the stores/apps they need.
* **Authenticate per developer** — each teammate signs into `shopify` CLI with their own Partner Team account (`shopify theme list --store <store>.myshopify.com`).
* **Protect live stores** — always pass `--store` explicitly and push to an unpublished theme (`shopify theme push --unpublished`) or dev store first.
