# coffee(7) -- Reconstructed 1990s-Style Linux Coffee Manpage

A mini-project reconstructing a classic 1990s-style Linux manual page about
coffee: the three main cultivated *Coffea* species (Arabica, Robusta, and
Liberica), their botanical and flavour differences, caffeine yields across
different preparations, dosage/roast facts, and classic Unix/Linux humour with
its rumoured enhancements.

## Historical Note

During research across surviving 1990s Linux and Usenet archives, no single
verbatim manpage turned up containing *all* of the remembered elements in one
file. Instead, those threads live across several beloved 1990s classics that
this reconstruction synthesises:

- **`c(1fun)`** from `asr-manpages` (Nick Williams, late 1990s) -- the GNU
  Drink Utilities soft-drink generator (including milk types, Turkish coffee,
  mug sizes, and the removed `-d` decaf option).
- **`coffee(1)`** from Matt Welsh's *Running Linux* (1995) and *Linux Journal*
  (1994) -- the canonical `groff -man` tutorial controlling `/dev/cf0` with
  `-h` and `-b` (burn coffee for your boss).
- **The Linux `Coffee-HOWTO`** (Fotis Georgatos, TLDP, 1998) -- controlling a
  coffee maker via parallel-port relays/TRIACs (`/dev/coffee`), overdose
  symptoms, and expansions.
- **RFC 2324** (1 April 1998) -- Hyper Text Coffee Pot Control Protocol
  (`HTCPCP/1.0`, status `418 I'm a teapot`).
- **Usenet `alt.coffee` / `alt.drugs.caffeine` FAQs** (1990s) -- detailed
  breakdowns of coffee species, extraction physics, and caffeine content in mg
  across preparations.

## Usage

Preview the formatted manpage directly without installing:

```sh
man -l coffee.7
# or
make view
```

Lint with GNU `groff` (both UTF-8 and ASCII targets, all warnings enabled):

```sh
make check
```

Render all formats supported by the tools installed on your system (`txt`,
`ps`, `pdf`, `html`) and display the manpage, build individual formats, or
clean up exports:

```sh
make all
make txt
make ps
make pdf
make html
make clean
```

Install for your own user (no `sudo` required, provided `~/.local/share/man` is
on your `MANPATH` or standard `man-db` search path):

```sh
make install PREFIX=~/.local
man coffee
```

Or install system-wide:

```sh
sudo make install
man coffee
```
