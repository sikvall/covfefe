# PROJECT.md -- Working Guide for `covfefe` (`coffee(7)`)

This document captures the project rules, architecture, conventions, and
verification workflow so a human contributor or AI agent can continue work
cleanly without breaking formatting, tone, or build outputs.

## 1. Project Overview

`covfefe` is a mini-project reconstructing a 1990s-style Linux manual page
about coffee (`coffee(7)`). It blends accurate reference material (the three
main cultivated *Coffea* species, caffeine yields across preparations, grind
and extraction parameters, roasting/dosage facts) with 1990s Unix/Linux humour
and classic folklore (`Running Linux` `coffee(1)`, `asr-manpages` `c(1fun)`,
the Linux `Coffee-HOWTO`, RFC 2324, and 1990s Usenet coffee/caffeine FAQs).

- **Author:** Täpp-Anders Sikvall `<anders@sikvall.se>`
- **Manual section:** `7` (Miscellaneous Information Manual)
- **Framing:** Living manual (current revision date in YAML front matter,
  preserving 1990s origins in `HISTORY` and `COLOPHON`).

## 2. Single Source of Truth (Golden Rule)

**`coffee.md` is the authoritative original.**

- Always make content, wording, metadata, and table edits in **`coffee.md`**.
- **Never edit `coffee.7` directly** (nor any rendered `coffee.7.{txt,ps,pdf,html}`
  output). All of them are generated from `coffee.md` via `Makefile`.
- When updating `coffee.md`, update the `date:` field in its YAML front matter
  when making substantive revisions, then regenerate `coffee.7` via `make man`
  or `make check`.

## 3. Repository Structure

| File | Role | Edit directly? |
| :--- | :--- | :--- |
| `coffee.md` | Authoritative Markdown source for the manpage | **Yes** |
| `Makefile` | Build, lint, preview, export, and install rules | Yes |
| `README.md` | User-facing overview and usage instructions | Yes |
| `PROJECT.md` | Contributor and agent guide (this file) | Yes |
| `.gitignore` | Ignores generated `coffee.7.{txt,ps,pdf,html}` exports | Yes |
| `coffee.7` | Generated `groff`/`man(7)` page (kept in repo for pandoc-free install) | **No** (generated) |
| `coffee.7.{txt,ps,pdf,html}` | Rendered export formats (gitignored) | **No** (generated) |

## 4. Language, Tone, and Content Rules

- **British English throughout:** Use consistent British spelling (`-ise`,
  `-our`, `-re`), e.g. `flavour`, `humour`, `rumoured`, `centre`, `millilitre`,
  `centimetre`, `behaviour`, `colours`, `civilised`, `evangelised`,
  `polarising`, `summarises`, `immortalised`, `uninitialised`, `metabolisers`,
  `synchronised`, `synthesises`.
- **1990s Unix/Linux voice:** Keep jokes and technical metaphors anchored in
  1990s Linux/Unix culture (e.g. `Red Hat Linux` / RPM dependency hell,
  `Slackware` on a 486, `Plan 9` / `GNU Hurd`, `patch`, `mailing list`,
  `flame`, `setup utilities`, `on-call beeper`, `deep hack mode`, `expiring
  shareware`, `teapot server`). Avoid 2010s/2020s jargon (`commit`, `tooling`,
  `endpoint`, `hotfix`, `flow state`, `paid subscription`, `RTD`, `Gentoo`,
  biohacking buzzwords).
- **Accurate technical core:** Humour should sit on top of accurate coffee
  taxonomy, caffeine chemistry, dosage/half-life numbers, and extraction ratios.
- **Flag conventions:** Keep CLI flags consistent across `SYNOPSIS`,
  `ENHANCEMENTS`, `OPTIONS`, `EXAMPLES`, and `ENVIRONMENT`:
  - `-h` hot, `-b` burn (for management)
  - `-t species` bean species (from `Running Linux` `coffee(1)`)
  - `-p preparation` brewing method
  - `-m milk` milk additive (`cold`, `hot`, `frth`, `cream`, `none`, `goat`)
  - `-s[n]` sugar count (compatible with `c(1fun)`)
  - `-S size` vessel size `1`–`6` (compatible with `c(1fun)`)
  - `-d` remains intentionally absent/deprecated (see `BUGS`).
- **Preserve attribution:** Keep the `AUTHOR` (`Täpp-Anders Sikvall
  <anders@sikvall.se>`) and `COLOPHON` sections intact at the bottom of
  `coffee.md`.

## 5. Markdown and Formatting Constraints

- **No TeX/LaTeX math in Markdown files:** Never use TeX/LaTeX math markup in
  any `.md` file. Use UTF-8 symbols directly (`°`, `–`, `—`, `ä`) in UTF-8
  files like `coffee.md` and `PROJECT.md`, or plain ASCII in ASCII files like
  `README.md`.
- **YAML front matter in `coffee.md`:**
  - `title`, `section`, `header`, `footer`, and `date` populate `.TH`.
  - Keep the `header-includes` raw `man` block defining `.fchar` ASCII
    fallbacks for non-ASCII glyphs (`°` -> `deg `, `ä` -> `a`). If you
    introduce any new non-ASCII glyph in `coffee.md` (other than en/em dashes),
    add a matching `.fchar` fallback and verify with `make check`.
- **Tables and 80-column terminals:**
  - Use standard single-line Markdown pipe tables in `coffee.md`.
  - The `Makefile` unwraps Pandoc's `T{ ... T}` `tbl` text-block wrappers so
    `tbl` auto-sizes columns cleanly; keep table cells single-line and keep
    total rendered table width at or under 71 characters so 80-column terminals
    never trigger `table wider than line width`.

## 6. Build Pipeline and Dependencies

- **Required to regenerate `coffee.7` from `coffee.md`:** `pandoc`
- **Required to view, lint, and render `txt`:** `man`, `groff`, `tbl`, `col`
- **Optional export tools** (auto-detected by `make all`):
  - `ps`: `grops` (`groff -Tps`)
  - `pdf`: `gropdf` (`groff -Tpdf`) or `grops` + `ps2pdf` (Ghostscript)
  - `html`: `grohtml` (`groff -Thtml`) or `pandoc`

### Common Commands

```sh
make view       # regenerate coffee.7 if coffee.md changed, then open in man
make man        # regenerate coffee.7 from coffee.md
make check      # strict groff -ww lint on both UTF-8 and ASCII targets
make all        # build all formats available on this machine, then open in man
make clean      # remove generated txt, ps, pdf, html exports
make distclean  # also remove generated coffee.7
make install PREFIX=~/.local
```

## 7. Verification Checklist Before Committing

After any edit to `coffee.md` or `Makefile`:

1. Run `make check` -- must pass both UTF-8 and ASCII `groff -ww` checks with
   **zero warnings**.
2. Run `lexgrog coffee.7` -- must cleanly parse the `NAME` line.
3. If you touched any table or layout, inspect `MANWIDTH=80 man -l coffee.7` to
   confirm clean wrapping and column alignment.
4. Run `MANPAGER=cat make all > /dev/null && make clean` if you changed
   `Makefile` targets, to confirm every available format builds cleanly.
