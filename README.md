# neubrutalism — a Claude Code skill

Ask Claude for a website and get real neubrutalism: thick black borders, hard zero-blur shadows, square corners, flat loud colors, giant display type over calm body text. The rules and the CSS come straight from [neubrutalism.com](https://neubrutalism.com)'s own design system.

## Install

In Claude Code:

```
/plugin marketplace add not-oleh/neubrutalism
```
```
/plugin install neubrutalism@neubrutalism
```

Then start a new session.

**Without the plugin system:** copy `skills/neubrutalism/` into `~/.claude/skills/` (all projects) or `.claude/skills/` in a project.

**Claude.ai (web and desktop chat):** zip the `skills/neubrutalism/` folder and upload it under Settings → Capabilities → Skills.

## Use

```
/neubrutalism:neubrutalism landing page for my habit-tracking app
```

Or just ask for "a neubrutalist portfolio site". The skill triggers on its own.

It reads your project first and works in one of three modes:

- **New site**: empty folder → a self-contained `index.html`.
- **New UI in an existing project**: builds inside your stack (React, Next.js, Vue, Tailwind, shadcn/ui, server templates), scoped with `@scope (.nb)` so your existing pages don't change.
- **Redesign**: restyles an existing generic or AI-looking UI in place. It keeps your content, routes, behaviour and tests, and strips the gradients, blur and rounded corners.

For a new page, Claude first builds **three small mockups in different directions** (for example Poster, Bento, Retro OS), shows them side by side and asks which one you want. Only then does it build the full site. Skip this step by naming a direction or saying "just build it".

## What's inside

| File | What it is |
|---|---|
| `skills/neubrutalism/SKILL.md` | The rules: workflow, the grammar (borders, shadows, color, type, layout), accessibility, when to tone it down, and a done checklist |
| `skills/neubrutalism/base.css` | Drop-in tokens and components (nav, hero, marquee, cards, buttons, badges, forms, table, toasts, alerts, dialog, tabs, footer, dark theme, responsive shadow scaling), adapted from neubrutalism.com |
| `skills/neubrutalism/base.scoped.css` | The same CSS wrapped in `@scope (.nb)`, for adding a UI to an existing app without touching its other pages. Generated: after editing `base.css`, run `scripts/build-scoped.sh` |
| `skills/neubrutalism/base.layered.css` | The same CSS split into `@layer base` / `@layer components`, for restyling a whole existing app so Tailwind utilities still win. Generated: run `scripts/build-layered.sh` |
| `scripts/check-css.sh` | Fails if `base.scoped.css`, `base.layered.css` or an example's inlined copy no longer matches `base.css`. Runs in CI on every push |
| `examples/stampede/` | A test landing page built with the skill, plus three direction mockups in `directions/` |

## The rules in one breath

3px black borders · `5px 5px 0 0 #000` shadows, blur always 0 · `border-radius: 0` · no gradients · 1–3 accents on an off-white base · Syne / Space Grotesk / Inter / Space Mono · lift on hover, press on click · black text on accents (contrast ≥ 4.5:1) · broken-but-not-random layouts.

## Credits

The design system, tokens and component CSS are adapted from [neubrutalism.com](https://github.com/neubrutalism/neubrutalism.com) (MIT). See [NOTICE](NOTICE).

## License

MIT. See [LICENSE](LICENSE).
