---
name: neubrutalism
description: Build websites and UI in the neubrutalist style (as codified by neubrutalism.com) — thick black borders, hard offset shadows with zero blur, square corners, flat saturated colors, oversized display type over calm body text. Works for a new site from an empty folder, for a new UI inside an existing project (React, Next.js, Vue, Tailwind, shadcn/ui, server templates), and for redesigning an existing generic or AI-looking UI. Use when the user asks for a neubrutalist / neobrutalist / brutalist-style site, page, landing page, portfolio, app UI, component or redesign, or invokes /neubrutalism.
---

# Neubrutalism

Neubrutalism is a **theme layer on a conventional UX skeleton**, not permission to abandon interaction standards. Build normal navigation, predictable information architecture and clear feedback first, then wrap it in the tokens. Explicitness over subtlety, personality over invisibility, memorable structure over perfect polish — intentionally emphatic, never accidentally clumsy.

## Step 1 — Read the project, pick a mode

Before writing anything, look at the working directory: `package.json` (framework, Tailwind, UI library such as shadcn/ui, MUI or Chakra), framework config files, where pages, components and global CSS live, and any existing HTML or templates. Then pick exactly one mode and say which in one line ("Redesign mode: Next.js + Tailwind v4 + shadcn/ui").

| Mode | When | What you build |
|---|---|---|
| **A. New site** | Empty folder, or nothing UI-related exists and the user names no stack | One self-contained `index.html` (see "Mode A — building a standalone page") |
| **B. New UI in an existing project** | The project has a stack (a framework, a backend with templates, an existing app) but no UI for this idea yet | The UI inside that stack, following its conventions |
| **C. Redesign** | The project already has a UI and the user wants it restyled, redesigned, "made neubrutalist", or says it looks generic or AI-made | The same app, with the same content and behaviour, in neubrutalist style |

If it's ambiguous (e.g. a UI exists but the user describes a new product), ask one question: redesign the existing UI, or build a new one next to it?

Then:
1. Work out what the site is for. If the user gave few details, pick a sensible concept and go; don't interrogate. In mode C the content is already there; don't invent a new concept.
2. **Run "Pick a direction first" (below)** for mode A, for new pages in mode B, and for every mode C redesign (use the project's real copy in the mockups). Skip it when the user already named a style or direction, said "just build it" or "skip directions", is asking for a single component, or is making a small edit to a page that's already neubrutalist.
3. Build in the mode's way (below), then run the checklist at the bottom. If a browser tool is available, look at the result at desktop and mobile widths, starting the project's dev server if it has one.

## Mode B — new UI in an existing project

- **Use the project's stack, not a standalone file.** Build pages and components where the project keeps them (e.g. `app/` or `pages/` in Next.js, `src/` in Vite, `templates/` in Flask or Django, `resources/views` in Laravel), using its router, its component patterns, its TypeScript or JS, and its package manager. Don't add a framework or library the project doesn't have.
- **Scope base.css so it can't touch the existing app.** Existing projects often already define `--bg`, `--text`, `--border`, `--shadow` or `--radius` with other meanings (the Vite React starter does), and base.css's element rules (`*` reset, `body`, `section`, `a`, `h1`–`h4`) would restyle every existing page. Copy [base.scoped.css](base.scoped.css) into the project as `neubrutalism.css`, unchanged: it is base.css already wrapped in `@scope (.nb)`, with tokens on `.nb` and dark mode working from either `<html data-theme="dark">` or `.nb[data-theme="dark"]`.
  Import it once (from the new UI's root component or the global stylesheet), and put the new UI inside one `<div className="nb">`. Everything inside is neubrutalist; nothing outside changes. Check this: record a few computed styles of existing elements before and after, and they must be identical.
- **With Tailwind**, expose the tokens to utilities instead of hard-coding values:
  - v4 (`@import "tailwindcss"` in CSS): add `@theme inline { --color-ink: var(--ink); --color-paper: var(--bg); --color-surface: var(--surface); --color-yellow: var(--yellow); --color-pink: var(--pink); --color-blue: var(--blue); --color-green: var(--green); --color-orange: var(--orange); --color-purple: var(--purple); --color-cyan: var(--cyan); --color-red: var(--red); --color-black: var(--black); --color-white: var(--white); --shadow-nb-sm: var(--shadow-sm); --shadow-nb: var(--shadow); --shadow-nb-lg: var(--shadow-lg); }`. Then use `border-3 border-ink shadow-nb bg-yellow`. Fonts go in a **plain** `@theme { --font-display: 'Syne', sans-serif; --font-heading: 'Space Grotesk', sans-serif; --font-sans: 'Inter', sans-serif; --font-mono: 'Space Mono', monospace; }`, because `--font-display: var(--font-display)` in `@theme inline` would reference itself.
  - Tailwind v4 has its own `container` utility, which beats base.css's `.container` and drops the centring. Redefine it: `@utility container { width: 100%; max-width: 1200px; margin-inline: auto; padding-inline: var(--space-md); }`.
  - v3 (`tailwind.config.js`): the same tokens under `theme.extend` (`colors`, `boxShadow`, `fontFamily`, `borderWidth: {3: '3px'}`), and `corePlugins: { container: false }`.
- **With a component library** (shadcn/ui, MUI, Chakra, …), restyle the library's components instead of building a second set next to them: set its radius to 0, its border and ring colours to ink, and its shadows to the hard tokens; edit the variants (e.g. shadcn's `button.tsx` cva) to add the lift and press behaviour.
- **Fonts**: load them the framework's way (`next/font/google` in Next.js; otherwise the `<link>` in the root HTML or layout).

## Mode C — redesign an existing UI

1. **Inventory before touching anything.** List every page and route, shared component, piece of copy, form, interactive behaviour (handlers, state, validation, API calls) and test. This is what must survive.
2. **Keep content and behaviour; replace the styling.** Same routes, same copy (fix only obvious typos), same props and component APIs, same handlers, same accessibility attributes, and the same `data-testid`s and test selectors, so existing tests still pass. Restructuring the layout is allowed (it's a redesign), but nothing the user could click, read or submit disappears.
3. **Strip the old look** while restyling: soft or blurred shadows, gradients (including gradient text), glassmorphism and `backdrop-blur`, rounded corners, pastel-on-white low-contrast text, purple-to-blue "AI" gradients, floating blobs, emoji-as-icons, endless identical centred card rows. Search for them across the codebase (`rounded-`, `shadow-`, `bg-gradient`, `from-`, `backdrop-blur`, `blur-`, `opacity-` on text, `box-shadow`, `border-radius`, `linear-gradient`), not just in the files you happened to open.
4. **Restyle at the source.** Change shared components and global tokens first (button, card, input, layout, theme), then the pages. Don't patch every page with one-off overrides.
5. **Bring base.css in globally, but layered.** The whole app is being restyled, so don't scope it. Replace the old global token and element styles (delete the old conflicting `:root` variables), and copy [base.layered.css](base.layered.css) into the project as `neubrutalism.css`, unchanged: it is base.css already split into `@layer base` (tokens and element resets) and `@layer components` (everything else). With Tailwind, `@import "./neubrutalism.css";` goes right after `@import "tailwindcss";`, plus the `@theme` and `container` additions from mode B. Unlayered, base.css would beat every Tailwind utility; layered, utilities such as `py-24` still win. base.css's bare `section` padding (8rem) still applies to sections without a padding utility, so check the spacing.
6. **Copy rules.** Keep the words; drop decorative emoji (✨ 🚀 🎉 used as icons or sparkle) from the copy and data, or swap them for typographic glyphs (→ ✓ ✕) or numbered labels (`01`). Keep each component's props even when what you pass to them changes.
7. **Long headlines.** `.hero-title` is sized for about three short words. For real, longer headlines add `.hero-title-long`, and check that the longest word fits at 375px. Never let a word break mid-word.
8. **Verify**: run the project's build, type-check, lint and tests. Then grep again for leftover old-look classes and open each page to check that every route renders.

## Mode A — building a standalone page

1. Default output: one self-contained `index.html` (inline `<style>`, Google Fonts `<link>`, vanilla JS only where needed). Use another stack only if the user names one.
2. **Read [base.css](base.css) and inline it in full** as the first thing in `<style>`. It holds the tokens and every canonical component (nav, hero, marquee, card, button, badge, section label, pullquote, stats, form controls, table, toast, alert, dialog, tabs, footer, responsive shadow scaling, reduced motion, dark theme). Use its classes; add page-specific CSS after it, built only from its tokens. **Don't re-declare `display`, `position` or grid columns for base.css classes** (`.hero-decor`, `.nav-links`, `.grid-*`): page CSS comes later and would override base.css's responsive rules. Put any page-specific layout changes in your own media queries. base.css also styles bare `section` (8rem vertical padding) and `h1`–`h4`: if you use `<section>` for a card or window, reset its padding.
3. Add the fonts:
   ```html
   <link rel="preconnect" href="https://fonts.googleapis.com">
   <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
   <link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=Space+Grotesk:wght@400;500;700&family=Inter:wght@400;500&family=Space+Mono:wght@400;700&display=swap" rel="stylesheet">
   ```

## Pick a direction first

Build three small, real mockups of the same page, let the user pick one, and only then build the full site.

**1. Make 3 distinct directions** as separate self-contained files `directions/a.html`, `directions/b.html` and `directions/c.html`, in a scratch folder: next to the page in Mode A, but outside the app's source tree in Modes B and C (e.g. `.neubrutalism-directions/`), so they can't confuse the framework or linters. Each one inlines base.css and contains a **hero plus one content section only**, using the same real copy from the request, so the comparison is about style, not content. Each mockup must pass the accessibility rules, because the chosen one becomes the real site.

Pick the 3 that fit the request best from this list (or invent one), and push each all the way:

- **Classic**: the neubrutalism.com look as in "Typical landing page anatomy": yellow hero, rotated decor cards, marquee, card grids.
- **Poster**: giant display type (8–12vw), one huge CTA, almost no imagery, big flat accent blocks.
- **Bento**: a dense grid of bordered cards in mixed sizes (stats, tags, badges, mini-charts); dashboard feel.
- **Zine / editorial**: a collage of rotated stickers, "tape" strips, mixed type sizes and off-grid placement, with readable text.
- **Retro OS**: window chrome with title bars, close boxes, menu bars and desktop icons; the page is a desktop.
- **Swiss-brutal**: strict grid, monochrome plus one accent, thick rules, big numbered sections, almost no shadows.

The directions must differ in **layout structure, type scale, border and shadow weight, and palette**, not just colour. Change weight by overriding tokens in that file's own `:root` (e.g. `--border: 6px solid var(--ink)`), never with one-off values. Every direction keeps square corners, zero-blur shadows and flat fills. If two mockups could be mistaken for each other, redo one.

**2. Show them.** Write `directions/index.html`: a plain viewer with three labelled iframes (`A — Poster`, etc.), side by side on wide screens and stacked on narrow ones, each about 800px tall. Open it in the browser if a browser tool is available; otherwise give the user the path. Some previews show local files as snapshots that can't load iframes; if the frames are blank, serve the folder (`python3 -m http.server`) and open it on localhost.

**3. Ask.** One question, "Which direction?", with options A, B and C (label: the direction's name; description: what makes it different). Use AskUserQuestion if it's available, otherwise ask in plain text. Accept mixes such as "A's layout with C's colours".

**4. Build** the full page in the chosen direction, starting from its mockup file and extending it with the full anatomy. Keep `directions/` so the user can go back to the other options; in Modes B and C ask whether to delete it or `.gitignore` it.

## The grammar

**Border** — one canonical stroke: `3px solid` ink on cards, buttons, inputs, nav pieces. `2px` for badges, section labels, dividers. `4px` for the nav's bottom edge, hero bottom, footer top, section separators. Borders are semantics: container, interactive, focus, selected or error. If one means none of those, remove it.

**Shadow** — hard offset, **blur always 0**, always down-right, same ink colour as the border. Four tiers: `sm 3px` (badges, inputs, labels), `md 5px` (cards, buttons), `lg 8px` (hover state, hero cards), `xl 12px` (dialogs: `.nb-dialog`). Never soft rgba shadows. Not everything gets a shadow; if every chip and tooltip shouts, the hierarchy collapses. Shadows shrink on small screens (base.css does this).

**Corners** — `border-radius: 0` everywhere. Only exception: the user explicitly asks for the "cute-alism" subtype.

**Colour** — categorical, not ambient. Off-white `#FFFDF5` page + black structure + **1–3 loud accents** (yellow `#FFD23F`, pink `#FF6B6B`, blue `#74B9FF`, green `#88D498`, orange `#FFA552`, purple `#B8A9FA`, cyan `#7FDBDA`). Use the `-light` tints for whole section backgrounds and pullquotes, the loud accents for the hero band, badges, buttons and highlighted cards. Flat fills only: **no gradients, glass, blur or translucency**. The one allowed exception is the faint dot-grid texture (`.pattern-dots`, 3% opacity).

**Type** — loud by scale and weight, never by ornate letterforms.
- Display (Syne 800, line-height 0.9–1, tracking −0.03 to −0.04em): hero title, big stat numbers, wordmark, marquee. Hero titles are huge (`clamp(3.5rem, 10vw, 9rem)`), often uppercase, often broken onto stacked lines (`NEU<br>BRUTAL<br>ISM`). Headlines longer than about three short words get `.hero-title-long` too; the longest word must fit at 375px, never broken mid-word.
- Headings (Space Grotesk 700, line-height 1.15, −0.02em).
- Body (Inter 400, 1.125rem, line-height 1.7, max ~70ch) is **boring on purpose**; the contrast between loud display and calm body is the trick.
- Mono (Space Mono): section labels like `01 — FEATURES`, badges, stat labels, meta, code. Uppercase with wide tracking.
- Other valid pairings: Bebas Neue / Plus Jakarta Sans 700 / DM Sans / JetBrains Mono, or Archivo Black / Outfit 700 / Inter / Space Mono.

**Interaction** — the button pattern is always: border + flat fill + hard shadow. **Hover**: `translate(-2px,-2px)` and the shadow grows to `lg`. **Active**: `translate(2px,2px)` and the shadow disappears, so it physically presses in. `.card` lifts the same way on hover (as upstream); give cards that aren't clickable `.card-flat` so they don't promise a click. Inputs on focus get a blue outline, a bigger shadow and a 1px lift. Nav links get a border, small shadow and yellow fill on hover. Text links: 2px underline, yellow background on hover; text selection is yellow.

**Layout** — "broken but not random." A real grid underneath (`max-width: 1200px`, generous `8rem` section padding). Disrupt it only at the **macro** level: decorative cards stacked beside the hero, each rotated a few degrees (−3°, 2°, −1°) with `shadow-lg`; overlapping panels; a rotated sticker badge; full-bleed colour bands separated by 4px rules; a black marquee strip under the hero. Keep the **micro** level mechanically aligned: labels, fields, buttons, nav and reading order. Once disruption hurts comprehension it's sabotage, not expression.

**Restraint** — one border system, one shadow behaviour, one loud display scale. If every component tries to be the poster, nothing is legible.

## Typical landing page anatomy (as on neubrutalism.com)

Skip link → sticky white nav (display-font wordmark, 4px bottom border) → yellow hero (dot texture, pink badge, giant stacked display title, heading-font subtitle, a black `btn-primary` and a `btn-yellow`, rotated decorative cards with `aria-hidden="true"` and class `hero-decor`) → black marquee strip (`aria-hidden`) → sections, each opening with a mono `.section-label` then an h2 and a `.section-intro`, on alternating `--bg` / `-light` tint backgrounds → card grids, stats, pullquote → final CTA band in an accent colour → black footer with yellow links and yellow uppercase column headings.

## Accessibility (non-negotiable)

- Body text ≥ 4.5:1, large text ≥ 3:1. **Black text on every accent passes; white text on any accent fails.** Never yellow text on white. Grey text no lighter than `#767676` on white.
- UI component boundaries ≥ 3:1 (the black borders handle this).
- Visible focus on everything: `outline: 3px solid var(--blue)` with `outline-offset` so the thick border doesn't swallow it (base.css sets it globally).
- Never use colour alone for state; add text, an icon or a border change.
- Real hit areas ≥ 24×24px (aim for 44px). The visual bulk of a border isn't the clickable area.
- Semantic HTML, one `h1`, alt text, `aria-hidden` on decorative cards and marquees, and a skip link. `prefers-reduced-motion` stops the marquee and the hover and press transforms (base.css does this).

## Calibrate to context

Full volume for portfolios, creator sites, SaaS and product landing pages, dev tools, events and web3. Turn it down (same tokens, calmer layout, fewer accents, smaller shadows) for cart and checkout, dashboards, dense tables (`.nb-table` in a `.nb-table-wrap`), settings and long-form reading: loud hero, calm flows. For banking, insurance, healthcare or government, say that neubrutalism tends to read as unserious there, and offer **soft neubrutalism**: the same border and shadow grammar with muted colour and generous spacing. If the user wants dark mode, set `data-theme="dark"` on `<html>`. Borders and shadows go light, accents stay loud, and anything with an accent fill keeps black text (`.on-accent`).

## Done checklist

- [ ] base.css in place (A: inlined; B: `base.scoped.css` imported, UI wrapped in `.nb`, host styles unchanged; C: `base.layered.css` imported as `neubrutalism.css`, old-look grep clean, tests pass); every border, shadow and radius comes from a token; no blurred shadows, gradients (beyond the dot texture) or rounded corners.
- [ ] 1–3 accents, not the whole palette.
- [ ] Display font only on hero, headlines, stats and the wordmark; body text calm at 1.125rem / 1.7.
- [ ] Buttons lift on hover and press on active; every interactive element shows a blue focus ring.
- [ ] Every text/background pair passes contrast (black on accent, never white on accent).
- [ ] One or two intentional macro "breaks"; nav, forms and labels aligned.
- [ ] Works at 375px: no horizontal scroll (watch shadows and rotated elements), the hero title fits, grids collapse to one column, decorative hero cards hidden.
