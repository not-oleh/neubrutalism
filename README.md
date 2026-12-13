<p align="center">
  <img src="assets/hero.svg" alt="NEUBRUTALISM — a Claude Code skill. Thick black borders, hard zero-blur shadows, square corners, flat loud colors." width="100%" />
</p>

<p align="center">
  <a href=".claude-plugin/plugin.json"><img src="https://img.shields.io/badge/VERSION-1.4.1-FFD23F?style=flat-square&labelColor=000000" alt="Version 1.4.1" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/LICENSE-MIT-88D498?style=flat-square&labelColor=000000" alt="MIT License" /></a>
  <a href="https://github.com/not-oleh/neubrutalism/actions/workflows/check.yml"><img src="https://img.shields.io/github/actions/workflow/status/not-oleh/neubrutalism/check.yml?branch=main&style=flat-square&label=CSS%20SYNC&labelColor=000000&color=74B9FF" alt="CSS Sync CI" /></a>
  <a href="https://neubrutalism.com"><img src="https://img.shields.io/badge/DESIGN%20SYSTEM-NEUBRUTALISM.COM-FF6B6B?style=flat-square&labelColor=000000" alt="neubrutalism.com design system" /></a>
</p>

<p align="center">
  <strong><a href="https://not-oleh.github.io/neubrutalism/examples/kiln/">LIVE DEMO</a></strong> &nbsp;■&nbsp;
  <strong><a href="#01--install">INSTALL</a></strong> &nbsp;■&nbsp;
  <strong><a href="#02--use--three-modes">THREE MODES</a></strong> &nbsp;■&nbsp;
  <strong><a href="#03--pick-a-direction-first">DIRECTIONS</a></strong> &nbsp;■&nbsp;
  <strong><a href="#04--the-grammar">THE GRAMMAR</a></strong> &nbsp;■&nbsp;
  <strong><a href="#05--whats-inside">WHAT'S INSIDE</a></strong> &nbsp;■&nbsp;
  <strong><a href="#06--credits--license">CREDITS</a></strong>
</p>

---

Ask Claude for a website and get **real neubrutalism**: thick black borders, hard zero-blur shadows, square corners, flat loud colors, and giant display type over calm body text. The rules, tokens, and component CSS come straight from [neubrutalism.com](https://neubrutalism.com)'s own design system.

> **Neubrutalism is a theme layer on a conventional UX skeleton** — not permission to abandon interaction standards. Explicitness over subtlety, personality over invisibility, memorable structure over perfect polish.

---

## `01 — INSTALL`

### Claude Code Plugin (recommended)

```bash
/plugin marketplace add not-oleh/neubrutalism
```

```bash
/plugin install neubrutalism@neubrutalism
```

Start a new session and you are ready to go.

<details>
<summary><strong>Other install methods (manual skill folder, Claude.ai &amp; other agents)</strong></summary>

<br />

- **Without the plugin system:** copy [`skills/neubrutalism/`](skills/neubrutalism/) into `~/.claude/skills/` (all projects) or `.claude/skills/` inside a single project.
- **Claude.ai (web &amp; desktop chat):** zip the `skills/neubrutalism/` folder and upload it under **Settings → Capabilities → Skills**.
- **Other coding agents** (Codex, Cursor, Gemini CLI, and anything else that reads the standard `SKILL.md` format): `npx skills add not-oleh/neubrutalism`, or copy `skills/neubrutalism/` into that agent's skills folder.

</details>

---

## `02 — USE & THREE MODES`

Invoke the skill directly — or just ask for *"a neubrutalist portfolio site"* and it triggers on its own:

```text
/neubrutalism:neubrutalism landing page for my local-first CLI debugger
```

Before writing a line of code, Claude reads your workspace (`package.json`, framework configs, stylesheets, existing routes) and automatically picks one of three modes:

<p align="center">
  <img src="assets/modes.svg" alt="Mode A: New Site, Mode B: Add New UI in Existing Project, Mode C: Redesign" width="100%" />
</p>

| Mode | When it triggers | What Claude builds |
| :--- | :--- | :--- |
| **A. New site** | Empty folder or no existing UI stack | One self-contained `index.html` with [`base.css`](skills/neubrutalism/base.css) inlined, Google Fonts, and vanilla JS only where needed. |
| **B. New UI in existing project** | Existing app or framework, no UI for this feature yet | Builds inside your stack (React, Next.js, Vue, Tailwind, shadcn/ui, server templates) using [`base.scoped.css`](skills/neubrutalism/base.scoped.css) wrapped in `@scope (.nb)` so existing pages never change. |
| **C. Redesign** | Existing generic or AI-looking UI to restyle in place | Keeps your routes, copy, handlers, and tests intact; strips gradients, blur, and rounded corners; brings in [`base.layered.css`](skills/neubrutalism/base.layered.css) (`@layer base` / `@layer components`) so Tailwind utilities still win. |

---

## `03 — PICK A DIRECTION FIRST`

For new pages and full redesigns, Claude does not gamble on a single layout. It builds **three distinct, self-contained mockups** (`directions/a.html`, `b.html`, `c.html`) using your real copy, opens them side by side in `directions/index.html`, and asks which direction you want — only then building the full site.

<p align="center">
  <img src="assets/directions.svg" alt="Six built-in visual directions: Classic, Poster, Bento, Zine, Retro OS, and Swiss-Brutal" width="100%" />
</p>

Each direction varies **layout structure, type scale, border/shadow weight, and palette** — not just accent colors. Mix and match freely (*"A's layout with C's colors"*), or skip straight to the build by naming a direction or saying *"just build it"*.

This is the real picker from the example project ([`examples/kiln/`](examples/kiln/)), showing three desktop mockups of the same CLI tool hero:

<p align="center">
  <img src="assets/directions-preview.png" alt="The directions picker: three desktop mockups of the KILN CLI landing page side by side — A Swiss-Brutal, B Bento, and C Retro OS" width="100%" />
</p>

> **[Try the live demo](https://not-oleh.github.io/neubrutalism/examples/kiln/)** (hover, press, dark mode, mobile) and **[the three live mockups](https://not-oleh.github.io/neubrutalism/examples/kiln/directions/)**. Source in [`examples/kiln/`](examples/kiln/).

---

## `04 — THE GRAMMAR`

Every component in [`base.css`](skills/neubrutalism/base.css) is built from strict tokens — no one-off borders, no soft `rgba` shadows, no gradients.

<p align="center">
  <img src="assets/grammar.svg" alt="Neubrutalism Grammar Specimen: color tokens, zero-blur shadow tiers, border weights, and button hover/active interaction states" width="100%" />
</p>

### The rules in one breath

| Rule | Spec |
| :--- | :--- |
| **Borders** | `3px solid #000` default · `2px` badges &amp; dividers · `4px` nav, hero &amp; section rules |
| **Shadows** | Hard offset, **blur always `0`** · `3px` sm · `5px` md · `8px` lg · `12px` xl · shrinks on mobile |
| **Corners** | `border-radius: 0` everywhere |
| **Colors** | Off-white `#FFFDF5` base + `#000` ink + **1–3 loud accents** · flat fills only · faint 3% dot grid allowed |
| **Typography** | `Syne` 800 display · `Space Grotesk` 700 headings · `Inter` 400 calm body (`1.125rem / 1.7`) · `Space Mono` labels |
| **Interaction** | Hover lifts `(-2px, -2px)` with `8px` shadow · Active presses `(+2px, +2px)` with `0px` shadow · `3px` blue focus ring |
| **Accessibility** | Black text on every accent (`≥ 4.5:1` ✓, never white on accent ✕) · skip link · `prefers-reduced-motion` · `data-theme="dark"` |
| **Layout** | Broken at the **macro** level (rotated hero cards, marquee, full-bleed bands); mechanically aligned at the **micro** level |

---

## `05 — WHAT'S INSIDE`

| File | What it is |
| :--- | :--- |
| [`skills/neubrutalism/SKILL.md`](skills/neubrutalism/SKILL.md) | The complete rulebook: mode detection, direction workflow, grammar, Tailwind/shadcn integration, accessibility, calibration, and done checklist |
| [`skills/neubrutalism/base.css`](skills/neubrutalism/base.css) | Drop-in tokens and components (nav, hero, marquee, cards, buttons, badges, forms, table, toasts, alerts, dialog, tabs, accordion, progress, code blocks, footer, dark theme, responsive shadows) |
| [`skills/neubrutalism/references/tailwind-shadcn.md`](skills/neubrutalism/references/tailwind-shadcn.md) | Copy-paste Tailwind v3/v4 tokens and shadcn/ui `globals.css`, `button.tsx`, `card.tsx`, loaded only when the project uses them |
| [`skills/neubrutalism/base.scoped.css`](skills/neubrutalism/base.scoped.css) | Same CSS wrapped in `@scope (.nb)` for Mode B. Generated via [`scripts/build-scoped.sh`](scripts/build-scoped.sh) |
| [`skills/neubrutalism/base.layered.css`](skills/neubrutalism/base.layered.css) | Same CSS split into `@layer base` / `@layer components` for Mode C. Generated via [`scripts/build-layered.sh`](scripts/build-layered.sh) |
| [`scripts/check-css.sh`](scripts/check-css.sh) | CI check that fails if `base.scoped.css`, `base.layered.css`, or any inlined example drifts from `base.css` |
| [`examples/kiln/`](examples/kiln/) | Reference landing page for **KILN** (a local-first SQLite &amp; HTTP CLI debugger), plus its three direction mockups in [`examples/kiln/directions/`](examples/kiln/directions/) |

<details>
<summary><strong>Editing base.css &amp; running CSS sync checks</strong></summary>

<br />

`base.scoped.css` and `base.layered.css` are generated from `skills/neubrutalism/base.css`. After modifying `base.css`, regenerate and verify:

```bash
sh scripts/build-scoped.sh
sh scripts/build-layered.sh
sh scripts/check-css.sh
```

</details>

---

## `06 — CREDITS & LICENSE`

- **Design system, tokens, and component CSS:** adapted from [neubrutalism.com](https://github.com/neubrutalism/neubrutalism.com) (MIT). See [`NOTICE`](NOTICE).
- **License:** MIT. See [`LICENSE`](LICENSE).

<p align="center">
  <img src="assets/footer.svg" alt="NEUBRUTALISM — Explicitness over subtlety. Personality over invisibility. MIT." width="100%" />
</p>
