# Tailwind and shadcn/ui

Read this when the project uses Tailwind or a component library. Copy the snippets as they are, then adjust paths.

## Tailwind v4: expose the tokens

Put these in the global stylesheet, after `@import "tailwindcss";` and the `neubrutalism.css` import:

```css
@theme inline {
  --color-ink: var(--ink); --color-paper: var(--bg); --color-surface: var(--surface); --color-surface-2: var(--surface-2);
  --color-yellow: var(--yellow); --color-pink: var(--pink); --color-blue: var(--blue); --color-green: var(--green);
  --color-orange: var(--orange); --color-purple: var(--purple); --color-cyan: var(--cyan); --color-red: var(--red);
  --color-black: var(--black); --color-white: var(--white);
  --shadow-nb-sm: var(--shadow-sm); --shadow-nb: var(--shadow); --shadow-nb-lg: var(--shadow-lg); --shadow-nb-xl: var(--shadow-xl);
}
/* plain @theme: `--font-display: var(--font-display)` inside @theme inline would reference itself */
@theme { --font-display: 'Syne', sans-serif; --font-heading: 'Space Grotesk', sans-serif; --font-sans: 'Inter', sans-serif; --font-mono: 'Space Mono', monospace; }
/* Tailwind's own `container` beats base.css's .container and drops the centring */
@utility container { width: 100%; max-width: 1200px; margin-inline: auto; padding-inline: var(--space-md); }
```

Then write `border-3 border-ink shadow-nb bg-yellow font-heading`. With `next/font`, point the `@theme` fonts at the variables it creates (`--font-display: var(--font-syne)`). Attach the `next/font` `.variable` classes to `<html>` (plain `@theme` resolves them on `:root`), or declare those fonts in `@theme inline`.

**Mode B (`base.scoped.css`) + Tailwind v4:** import it as `@import "./neubrutalism.css" layer(components);`. It is unlayered, so without the layer its resets beat Tailwind's `@layer utilities` and wipe out `p-*`/`m-*`.

## Tailwind v3

The same tokens under `theme.extend` in `tailwind.config.js` (`colors`, `boxShadow`, `fontFamily`, `borderWidth: { 3: '3px' }`), plus `corePlugins: { container: false }`.

## shadcn/ui

Restyle shadcn's own components; never build a second button or card next to them.

- **Mode B** (scoped, the rest of the app must not change): leave shadcn's `:root` tokens alone. Add the variants below as **new** ones (`nb`, `nbSecondary`, …) and use them only inside `.nb`.
- **Mode C** (redesign): replace the variants below, and remap shadcn's tokens in `globals.css`.

**Portals in Mode B.** `Dialog`, `Popover`, `DropdownMenu`, `Select`, `Tooltip` and `Sheet` (Radix, and MUI, Chakra and Headless UI too) render into `document.body`, outside `.nb`, so they lose the tokens and the scoped styles. Portal them into an element inside `.nb`, which also picks up a scoped `data-theme`. Don't put `className="nb"` on the content: its page styles (`background: var(--bg)`, the 1.125rem body size) are unlayered and beat the content's Tailwind classes.

```tsx
const [portal, setPortal] = useState<HTMLElement | null>(null)
<div className="nb">{/* … */}<div ref={setPortal} /></div>
// add a `container` prop to the wrapper (dialog.tsx, popover.tsx, …) and pass it to <DialogPrimitive.Portal container={container}>
<DialogContent container={portal}>…</DialogContent>
```

### globals.css (Mode C)

base.css defines `--border` (a full border shorthand) and `--radius`, which shadcn also uses with other meanings. **Delete shadcn's old `:root` and `.dark` blocks**, then:

```css
@import "tailwindcss";
@import "./neubrutalism.css"; /* base.layered.css, unchanged */
/* keep the other @imports shadcn added, e.g. tw-animate-css */

@custom-variant dark (&:where([data-theme=dark], [data-theme=dark] *)); /* `dark:` follows base.css's switch */

/* shadcn's names on top of the neubrutalism tokens; --border and --radius stay base.css's */
:root {
  --background: var(--bg); --foreground: var(--text);
  --card: var(--surface); --card-foreground: var(--text);
  --popover: var(--surface); --popover-foreground: var(--text);
  --primary: var(--black); --primary-foreground: var(--white);
  --secondary: var(--yellow); --secondary-foreground: var(--black);
  --muted: var(--surface-2); --muted-foreground: var(--text);
  --accent: var(--yellow-light); --accent-foreground: var(--text);
  --destructive: var(--pink); --destructive-foreground: var(--black); /* never white on an accent */
}

@theme inline {
  --color-background: var(--background); --color-foreground: var(--foreground);
  --color-card: var(--card); --color-card-foreground: var(--card-foreground);
  --color-popover: var(--popover); --color-popover-foreground: var(--popover-foreground);
  --color-primary: var(--primary); --color-primary-foreground: var(--primary-foreground);
  --color-secondary: var(--secondary); --color-secondary-foreground: var(--secondary-foreground);
  --color-muted: var(--muted); --color-muted-foreground: var(--muted-foreground);
  --color-accent: var(--accent); --color-accent-foreground: var(--accent-foreground);
  --color-destructive: var(--destructive);
  --color-border: var(--ink); --color-input: var(--ink); --color-ring: var(--blue);
  --radius-sm: 0; --radius-md: 0; --radius-lg: 0; --radius-xl: 0;
  /* + the Tailwind v4 token block above */
}

@layer base {
  * { @apply border-border; } /* drop shadcn's outline-ring/50: base.css's solid blue focus ring stays */
  body { @apply bg-background text-foreground; }
}
```

Dark mode goes on `<html data-theme="dark">` (the `:root` aliases resolve there). With `next-themes`, use `<ThemeProvider attribute="data-theme">`.

### button.tsx

Keep the file's imports and `Button` function; replace `buttonVariants`:

```tsx
const press =
  "border-3 border-ink shadow-nb transition-[translate,box-shadow] duration-100 " +
  "hover:shadow-nb-lg motion-safe:hover:-translate-x-0.5 motion-safe:hover:-translate-y-0.5 " +
  "active:shadow-none motion-safe:active:translate-x-0.5 motion-safe:active:translate-y-0.5"

const buttonVariants = cva(
  "inline-flex min-h-11 items-center justify-center gap-2 whitespace-nowrap rounded-none font-heading font-bold " +
    "focus-visible:outline-3 focus-visible:outline-offset-3 focus-visible:outline-blue " +
    "disabled:pointer-events-none disabled:opacity-50 disabled:shadow-none " +
    "[&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4",
  {
    variants: {
      variant: {
        default: `${press} bg-black text-white`,
        secondary: `${press} bg-yellow text-black`,
        destructive: `${press} bg-pink text-black`,
        outline: `${press} bg-surface`,
        ghost: "border-3 border-transparent hover:border-ink hover:bg-yellow hover:text-black",
        link: "underline decoration-2 underline-offset-4 hover:bg-yellow hover:text-black",
      },
      size: {
        default: "px-6 py-3 text-base",
        sm: "px-4 py-2 text-sm",
        lg: "px-8 py-4 text-lg",
        icon: "size-11",
      },
    },
    defaultVariants: { variant: "default", size: "default" },
  }
)
```

Sizes never set a shadow: `cn()`'s tailwind-merge doesn't know the `shadow-nb*` names, so two of them on one button could both apply.

### card.tsx

Change only the class strings:

- `Card`: `"flex flex-col gap-6 bg-surface border-3 border-ink py-6 shadow-nb"` (no `rounded-*`, no `shadow-sm`)
- `CardTitle`: `"font-heading text-xl font-bold leading-tight"`
- Clickable cards add the lift: `motion-safe:hover:-translate-x-0.5 motion-safe:hover:-translate-y-0.5 hover:shadow-nb-lg transition-[translate,box-shadow]`.

### Everything else

Same recipe: `rounded-none`, `border-3 border-ink` (`border-2` on badges), a hard `shadow-nb-sm` on inputs and badges, black text on every accent fill, and the blue focus outline. Inputs: `focus-visible:outline-3 focus-visible:outline-blue focus-visible:shadow-nb`.
