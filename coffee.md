---
title: COFFEE
section: 7
header: Miscellaneous Information Manual
footer: Linux Caffeine Manual
date: 2026-12-29
header-includes:
  - |
    ```{=man}
    .fchar \(de deg\~
    .fchar \[:a] a
    ```
---

# NAME

coffee - botanical taxonomy, caffeine yields, preparation methods, and wetware stimulant interface

# SYNOPSIS

**coffee** [**-h**|**-b**] [**-t** *species*] [**-p** *preparation*] [**-m** *milk*] [**-s**[*n*]] [**-S** *mug_size*] [*cups*]

**/dev/cf0**  
**/dev/coffee**

# DESCRIPTION

**coffee** is a mission-critical organic alkaloid delivery subsystem derived
from roasted seeds of the genus *Coffea*. Its primary active payload,
**caffeine** (1,3,7-trimethylxanthine, *C8H10N4O2*), acts as a competitive
antagonist at central nervous system adenosine receptors, suspending the
**sleep**(3) daemon and converting raw carbohydrates and existential dread into
compilable C code.

Originally documented in scattered 1990s Usenet FAQs, **asr-manpages**, and
parallel-port hardware schematics, this manual page consolidates the three
commercially significant species of coffee, their botanical and organoleptic
differences, empirical caffeine yields across preparation methods, and several
rumoured system enhancements.

By default, invoking **coffee** without arguments attempts to locate the nearest
office carafe. If said carafe has been left on a hotplate since 08:30 with less
than 15 ml of scorched tar remaining, the command exits with **EAGAIN** and a
strong urge to send a terse flame to the department mailing list.

# THE THREE MAIN SPECIES

Although the genus *Coffea* contains more than 120 botanical species, virtually
the entire global supply of programmer fuel comes from three primary cultivated
species. Each exhibits distinct genetics, altitude tolerance, chemistry, and
failure modes.

## 1. Arabica (Coffea arabica)

**Share & Origin**
: Approximately 60–70% of global production. Native to the highlands of Ethiopia
  and Yemen. Uniquely among commercial coffee plants, *C. arabica* is an
  allotetraploid (44 chromosomes instead of 22) and largely self-pollinating.

**Habitat & Temperament**
: Thrives at high altitudes (1,000–2,000 m) in cool, stable tropical climates
  (15–24 °C). Delicate, frost-intolerant, and chronically vulnerable to coffee
  leaf rust (*Hemileia vastatrix*) and the coffee berry borer. In Linux terms,
  Arabica is the Red Hat Linux installation of coffee: polished, dominant in
  polite company, and pampered by setup utilities, yet instantly plunged into
  RPM dependency hell by minor environmental drift.

**Bean & Chemistry**
: Elongated, oval bean with a curved S-shaped centre crease. Contains
  **1.2–1.5%** caffeine by dry weight, roughly twice the sucrose (6–9%) and more
  lipids (15–17%) than Robusta, with lower chlorogenic acids (5.5–8%).

**Cup Profile**
: Smooth, sweet, aromatic, with bright, lively acidity and flavour notes
  spanning berries, citrus, jasmine, caramel, and milk chocolate. Preferred for
  filter brews, hand-poured single-origins, and civilised mornings.

## 2. Robusta (Coffea canephora)

**Share & Origin**
: Approximately 30–40% of global production (heavily grown in Vietnam, Brazil,
  Indonesia, and Uganda). Native to central and western sub-Saharan Africa;
  diploid (22 chromosomes) and cross-pollinated.

**Habitat & Temperament**
: Grows vigorously at low altitudes (0–800 m) in hot, humid conditions
  (24–30 °C) and shrugs off pests and fungi. Its resilience is chemical warfare:
  high concentrations of caffeine and chlorogenic acids function as a built-in
  natural insecticide. In Linux terms, Robusta is Slackware on an unkillable 486
  in a broom closet—not pretty, impervious to neglect, and still answering pings
  long after everything else has panicked.

**Bean & Chemistry**
: Smaller, rounder, stubbier bean with a straight centre crease. Packs
  **2.0–2.7%** caffeine by dry weight (occasionally exceeding 3.0%)—roughly
  **double** the caffeine of Arabica. Lower sugars (3–7%) and lipids (10–12%),
  higher chlorogenic acids (7–10%).

**Cup Profile**
: Heavy-bodied, low-acidity, earthy, woody, and unapologetically bitter (ranging
  from dark baker's chocolate and toasted peanuts to burnt bicycle inner tube if
  poorly processed). Prized in traditional Italian espresso blends for
  generating thick, tiger-striped *crema* and a decisive 03:00 on-call beeper
  kick, as well as forming the backbone of commercial instant coffee.

## 3. Liberica (Coffea liberica)

**Share & Origin**
: Less than 2% of global production (often closer to 1%). Native to West and
  Central Africa (notably Liberia), and famously cultivated in the Philippines
  (where it is revered as *Kapeng Barako*) and Malaysia.

**Habitat & Temperament**
: Towering, hardy trees reaching 9–20 m in height—often requiring ladders to
  harvest—that tolerate hot, humid lowlands and poor soils where Arabica would
  promptly file a bug report and die. In Linux terms, Liberica is Plan 9 or GNU
  Hurd: mythologically rare, architecturally oversized, passionately evangelised
  by a tiny priesthood, and utterly baffling to everyone else in the break room.

**Bean & Chemistry**
: Conspicuously large, elongated, asymmetric, teardrop-shaped bean with a jagged
  crease and a slight hook at one end. Caffeine sits at approximately
  **1.2–1.5%** by dry weight—comparable to or slightly below Arabica, despite
  its intimidating size.

**Cup Profile**
: Intensely polarising. Bold, smoky, woody, and darkly floral, with unmistakable
  notes of jackfruit, dried dark fruit, and spice, backed by a syrupy body.
  First-time drinkers either swear lifelong allegiance or check whether someone
  accidentally steeped cedar shavings in the pot.

## Taxonomic Footnote: Excelsa

*Coffea excelsa* was long argued to be a fourth distinct species, until
botanists reclassified it in 2006 as a variety of Liberica (*Coffea liberica*
var. *dewevrei*). Traders and roasters continue to list it separately for its
tart, fruity complexity. Debating whether Excelsa is "really" Liberica yields
roughly the same productive output as debating **vi**(1) versus **emacs**(1).

# SPECIES COMPARISON

The table below summarises the operational specifications of the three primary
species:

| Attribute | Arabica | Robusta | Liberica |
| :--- | :--- | :--- | :--- |
| Global share | 60–70% | 30–40% | < 2% |
| Altitude (m) | 1000–2000 | 0–800 | 0–600 |
| Caffeine (% dry) | 1.2–1.5% | 2.0–2.7% | 1.2–1.5% |
| Sugars / lipids | High | Low | Moderate |
| Bean shape | Oval, S-crease | Round, straight | Large, hooked |
| Acidity | Bright / high | Low | Low / tart |
| Primary notes | Fruit, sweet | Earthy, bitter | Smoky, woody |
| Sysadmin tier | Red Hat | Slackware | Plan 9 / Hurd |

# PREPARATIONS AND CAFFEINE CONTENT

The total caffeine delivered to the user's bloodstream depends on the species
blend, dose mass, grind fineness, water temperature, contact time, and serving
volume. The following table gives typical yields for standard preparations using
medium-roast 100% Arabica (Robusta-heavy blends may increase yields by 30–70%):

| Preparation | ml / oz | Caffeine (mg) | mg/100ml |
| :--- | ---: | ---: | ---: |
| Espresso (single) | 30 / 1.0 | 60–80 | 200–267 |
| Espresso (double) | 60 / 2.0 | 120–160 | 200–267 |
| Espresso (Robusta) | 30 / 1.0 | 80–115 | 267–383 |
| Ristretto | 20 / 0.7 | 45–65 | 225–325 |
| Lungo | 90 / 3.0 | 75–105 | 83–117 |
| Moka pot | 60 / 2.0 | 80–110 | 133–183 |
| Turkish / Ibrik | 60 / 2.0 | 50–80 | 83–133 |
| Drip / Filter | 240 / 8.0 | 95–165 | 40–69 |
| Percolator | 240 / 8.0 | 80–135 | 33–56 |
| French press | 240 / 8.0 | 80–120 | 33–50 |
| Cold brew (diluted) | 240 / 8.0 | 150–240 | 63–100 |
| Instant (1–2 tsp) | 240 / 8.0 | 60–90 | 25–38 |
| Decaffeinated | 240 / 8.0 | 2–5 | 1–2 |
| Black tea (ref.) | 240 / 8.0 | 40–70 | 17–29 |
| Cola (ref.) | 355 / 12.0 | 34–46 | 10–13 |

## Preparation Notes

**Drip / Filter (Hand-poured or Auto-drip)**
: Gravity-fed single-pass extraction through paper or metal mesh. The paper
  filter traps most diterpenes (cafestol and kahweol), producing a clean cup
  with surprisingly high total caffeine due to generous serving volume and
  multi-minute contact time. The canonical workhorse for kernel compilations.

**Espresso (Single, Double, Ristretto, Lungo)**
: Water at 92–94 °C forced through finely ground, tamped coffee at ~9 bar for
  25–30 seconds. Highest caffeine *concentration* per millilitre, yet a classic
  Usenet myth-buster applies: a single 30 ml espresso shot delivers **less total
  caffeine** than a full 240 ml mug of drip coffee. Choose a *doppio* (or an
  Italian Robusta blend) when facing a midnight server crash.

**Percolator**
: Continuously cycles boiling water up a central riser tube and back through the
  grounds like an unguarded **while(1)** loop. Extracts plenty of caffeine
  alongside bitter tannins and volatile oils, frequently scorching delicate
  aromatics. Produces an unmistakable 1970s machine-room bouquet.

**French Press (Cafetiere / Plunger)**
: Full-immersion steeping (typically 4 minutes) followed by a coarse metal mesh
  filter. Because no paper firewall intervenes, oils and fine silt pass directly
  into the cup, yielding rich body and a light sludge layer at the bottom of the
  mug.

**Moka Pot (Stovetop)**
: Steam pressure (1.5–2 bar) drives hot water upward through a medium-fine bed.
  Stronger than drip, softer than true 9-bar espresso, and famous for gurgling
  like an overheating SCSI disk when extraction completes.

**Turkish / Greek / Ibrik**
: Ultra-fine powder simmered in an unfiltered brass or copper pot. As
  immortalised in **c**(1fun), this is the only type of coffee boiled
  deliberately; adding sugar or cardamom is advised to avoid grimaces. Do not
  drink the final centimetre of sediment, though experienced sysadmins have been
  known to read the grounds as core dumps.

**Cold Brew**
: Coarse grounds steeped in cold water for 12–24 hours. High grounds-to-water
  ratios produce a smooth, low-acid liquid that conceals massive caffeine
  payloads behind deceptive drinkability. Drinking undiluted cold-brew
  concentrate directly from the pitcher is undefined behaviour.

**Instant (Soluble)**
: Industrially brewed coffee (frequently Robusta-heavy) dehydrated by
  spray-drying or freeze-drying. Offers *O(1)* startup latency and minimal
  hardware dependencies, traded against a modest caffeine dose and measurable
  emotional regret.

**Decaffeinated**
: Beans stripped of 97–99% of their caffeine via Swiss Water, supercritical CO2,
  or solvent extraction. Not strictly zero caffeine, and widely regarded as a
  no-op; see **BUGS** regarding the deprecated **-d** flag.

## Grind and Extraction Parameters

Typical desk-reference starting values (ratios are dry coffee to water by mass):

| Method | Grind | Temp (°C) | Time | Ratio |
| :--- | :--- | ---: | ---: | ---: |
| Turkish / Ibrik | Powder | 90–95 | 2–3 min | 1:10 |
| Espresso | Fine | 92–94 | 25–30 s | 1:2 |
| Moka pot | Med-fine | 95–98 | 3–5 min | 1:7 |
| Drip / Filter | Medium | 92–96 | 3–5 min | 1:16 |
| French press | Coarse | 93–96 | 4 min | 1:15 |
| Cold brew | Ex-coarse | 4–20 | 12–24 h | 1:8 |

# ROASTING AND EXTRACTION MYTHS

**Does dark roast have more caffeine than light roast?**
: Caffeine is remarkably heat-stable (melting around 235–238 °C), so very little
  is destroyed during normal roasting. However, darker roasting drives off
  moisture and expands bean volume, creating a measurement paradox:

  - Measured **by scoop (volume):** light-roast beans are denser, so more bean
    mass fits in the scoop, yielding slightly *more* caffeine.
  - Measured **by weight (grams):** dark-roast beans have lost more water, so
    more individual beans are needed per gram, yielding slightly *more*
    caffeine.

  Moral: measuring coffee with scoops instead of a calibrated gram scale is
  equivalent to relying on uninitialised stack memory.

**Does darker taste mean stronger stimulant?**
: No. Bitterness comes primarily from roast-derived phenylindanes and
  chlorogenic acid lactones, not caffeine alone. A bright, floral light-roast
  filter mug can quietly out-caffeinate an ashy dark-roast cup.

# DOSAGE AND OVERDOSE

Caffeine has an average human plasma half-life of roughly **4–6 hours** (longer
in slow CYP1A2 metabolisers; shorter in smokers). A 16:00 double espresso
therefore leaves roughly half its payload still polling your adenosine receptors
at 21:00–22:00.

**0–50 mg**
: Placebo / tea threshold. Adequate for reading email; insufficient for
  **gdb**(1).

**100–200 mg**
: Nominal operating range. Restores syntax highlighting in the human visual
  cortex.

**300–400 mg/day**
: Recommended daily ceiling for healthy adults (EFSA / FDA). Optimal for
  emergency bug fixes and release freezes.

**> 500 mg (single session)**
: Overclocked territory: tachycardia, trembling hands, audible colours, and
  typing at 160 WPM while introducing subtle off-by-one bugs in every third
  patch.

**LD50 (150–200 mg/kg)**
: Approximately 10–14 g of pure caffeine for a 70 kg adult, or roughly 80–120
  mugs of brewed coffee consumed in one sitting. In practice, water intoxication
  or catastrophic bladder overflow triggers an immediate SIGKILL long before
  lethal alkaloid toxicity is reached. (Do **not** experiment with pure
  anhydrous caffeine powder.)

# ENHANCEMENTS

Rumoured and documented extensions to the canonical 1990s coffee subsystem
include:

**Remote Coffee Control (Running Linux, 1995)**
: Queues requests to */dev/cf0* with **-h** (hot; cold is the default) and
  **-b** (burn coffee—especially useful when executing **coffee** on behalf of
  your manager).

**GNU Drink Utilities Compatibility (asr-manpages / c(1fun))**
: Supports milk modifiers (**-m** *cold*|*hot*|*frth*|*none*|*goat*, where
  *none* is recommended for deadlines and *goat* leaves the implementation to
  your imagination), sugar counts (**-s**[*n*]), and mug sizes (**-S** *1*–*6*;
  size 6 is contraindicated with **n**(1) due to risk of drowning).

**Parallel-Port Hardware Interfacing (Linux Coffee-HOWTO, 1998)**
: Drives a standard drip brewer via 0–5 V parallel-port pins coupled to a relay
  or opto-isolated TRIAC circuit on */dev/coffee*. The ambitious reader may
  consult the HOWTO's Turing-complete coffee machine appendix, though wiring
  mains AC while sleep-deprived is strongly discouraged.

**Network Protocol Support (RFC 2324, 1998)**
: Implements HTCPCP/1.0 (Hyper Text Coffee Pot Control Protocol) via the
  **BREW** and **WHEN** methods. Attempting to brew coffee against a teapot
  server MUST return status **418 I'm a teapot**.

**Biochemical & Culinary Tuning**
: Adding crushed green cardamom pods to Turkish or Moka preparations softens
  perceived harshness; drinking a glass of cold water alongside espresso (or
  switching to black tea after midday) reduces jitter without throttling
  throughput; grinding whole beans immediately before brewing preserves volatile
  aromatics that otherwise oxidise within 15 minutes.

# OPTIONS

For compatibility with historical **coffee**(1) and **c**(1fun) wrappers:

**-h**
: Brew hot coffee. (Cold is the historical default of **coffee**(1), which
  explains a great deal about 1990s server rooms.)

**-b**
: Burn coffee deliberately. Recommended only when invoked via **sudo**(8) for
  upper management.

**-t** *species*
: Select bean species (following the historical **coffee**(1) type flag):
  *arabica*, *robusta*, *liberica*, or *blend*.

**-p** *preparation*
: Select brewing method: *drip*, *espresso*, *doppio*, *percolator*,
  *frenchpress*, *moka*, *turkish*, *coldbrew*, or *instant*.

**-m** *milk*
: Milk additive: *cold*, *hot*, *frth*, *cream*, *none*, or *goat*.

**-s**[*n*]
: Specify the number of sugars (compatible with **c**(1fun)). Omitted defaults
  to zero; passing **-s** without a number defaults to one. Excessively large
  values trigger dental and metabolic warnings.

**-S** *size*
: Vessel capacity from **1** (demitasse) to **6** (industrial bucket).

# EXAMPLES

Brew two hot mugs of single-origin Arabica filter coffee:

```sh
coffee -h -t arabica -p drip 2
```

Emergency 03:00 server crash recovery (two double Robusta espressos, no milk):

```sh
coffee -h -t robusta -p doppio -m none 2
```

Deliberately boiled Turkish coffee with two sugars:

```sh
coffee -h -p turkish -s2 1
```

Execute **coffee** on behalf of upper management:

```sh
sudo coffee -b 1
```

# ENVIRONMENT

**COFFEE_SPECIES**
: Default species if **-t** is omitted (defaults to *arabica*, falling back to
  *robusta* between 01:00 and 05:30 local time).

**CAFFEINE_MAX**
: Daily intake soft limit in milligrams (default: **400**). Exceeding this
  threshold emits warnings on *stderr* and accelerates cursor blink rate.

**JAVA_HOME**
: Frequently mistaken for a coffee configuration variable; in reality it points
  to a JVM and will not brew anything drinkable.

# FILES

*/dev/cf0*
: Traditional remote coffee machine device node.

*/dev/coffee*
: Parallel-port relay interface documented by the Linux Coffee-HOWTO.

*~/.coffeerc*
: Per-user default species, grind setting, and milk preferences.

# EXIT STATUS

**0**
: Fresh cup dispensed; wetware clock synchronised.

**1**
: Carafe empty; perpetrator left 10 ml to avoid resetting the pot.

**2**
: Water reservoir dry or beans unground.

**42**
: Optimal balance of Arabica aromatics and Robusta torque achieved.

**118**
: (Mod 256 projection of HTTP 418) Target device is a teapot.

# BUGS

- Classic circular dependency: writing code requires **coffee**, yet acquiring
  **coffee** requires leaving the keyboard, which breaks deep hack mode.
- A **-d** (decaf) option existed in earlier releases but was removed following
  threatened litigation arising from an unfortunate practical joke involving
  misuse during a production kernel upgrade.
- Tolerance scales logarithmically with uptime; prolonged reliance on
  high-Robusta emergency patches eventually turns baseline alertness into
  expiring shareware.
- May require human intervention when bean hopper or office morale is exhausted.

# HISTORY

Inspired by 1990s Linux and Unix folklore, including Matt Welsh's **coffee**(1)
example in *Running Linux* (1995), Nick Williams's **c**(1fun) in *asr-manpages*
(late 1990s), Fotis Georgatos's *Linux Coffee-HOWTO* (1998), RFC 2324 (1998),
and the classic Usenet *alt.coffee* / *alt.drugs.caffeine* FAQs. Reconstructed
and expanded for modern terminals.

# SEE ALSO

**man**(7), **tea**(7), **sleep**(3), **rtfm**(1), **cron**(8)

RFC 2324, *Hyper Text Coffee Pot Control Protocol (HTCPCP/1.0)* (1 April 1998).

# AUTHOR

Täpp-Anders Sikvall <anders@sikvall.se>

# COLOPHON

Freely after an old man page from the 1990s that I have tried to recreate to the
best of my memory from those days.
