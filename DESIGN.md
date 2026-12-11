---
name: Lifetracker
description: "The Daily Sheet: a group's day printed on one tear-off calendar leaf, in black and calendar red on a maroon pad, with colour kept for activities."
colors:
  red: "#D42A1F"
  red-text: "#B3221A"
  board: "#5A1016"
  pad-ink: "#F3D9C8"
  act-1-ultramarine: "#2B4BD8"
  act-2-rust: "#C2410C"
  act-3-forest: "#12733A"
  act-4-magenta: "#C2187A"
  act-5-violet: "#6A4BC9"
  act-6-ochre: "#86600A"
  act-7-teal: "#0B6E6E"
  act-8-slate: "#5B6472"
  act-9-cerulean: "#0369A1"
  act-10-umber: "#723F1D"
  act-11-khaki: "#4B4F17"
  act-12-plum: "#86198F"
  ink: "#16130F"
  sheet: "#F3F1EB"
  well: "#E9E5DB"
  hair: "#D3CEC3"
  muted: "#6B655C"
  white: "#FFFFFF"
typography:
  display:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "132px"
    fontWeight: 900
    lineHeight: 0.76
    letterSpacing: "-0.02em"
    fontFeature: "'tnum'"
    fontVariation: "'wdth' 62"
  headline:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "52px"
    fontWeight: 900
    lineHeight: 0.92
    letterSpacing: "-0.01em"
    fontVariation: "'wdth' 66"
  timer:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "46px"
    fontWeight: 800
    lineHeight: 1
    fontFeature: "'tnum'"
    fontVariation: "'wdth' 68"
  now:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "34px"
    fontWeight: 900
    lineHeight: 1.02
    fontVariation: "'wdth' 78"
  month:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "28px"
    fontWeight: 900
    lineHeight: 1
    fontVariation: "'wdth' 72"
  field:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "28px"
    fontWeight: 800
    lineHeight: 1.35
    letterSpacing: "0.12em"
    fontFeature: "'tnum'"
    fontVariation: "'wdth' 80"
  title:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "22px"
    fontWeight: 900
    lineHeight: 1.35
    letterSpacing: "0.02em"
    fontVariation: "'wdth' 75"
  rank:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "22px"
    fontWeight: 900
    lineHeight: 1.35
    fontFeature: "'tnum'"
    fontVariation: "'wdth' 65"
  row:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "18px"
    fontWeight: 800
    lineHeight: 1.35
    fontVariation: "'wdth' 78"
  cell:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 800
    lineHeight: 1.1
    fontVariation: "'wdth' 86"
  button:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 800
    lineHeight: 1.35
    letterSpacing: "0.04em"
  body:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "16px"
    fontWeight: 400
    lineHeight: 1.35
  tab:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "15px"
    fontWeight: 700
    lineHeight: 1.35
  control:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "14px"
    fontWeight: 700
    lineHeight: 1.35
  small:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: 1.35
  label:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "13px"
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "0.1em"
  masthead:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "13px"
    fontWeight: 800
    lineHeight: 1.35
    letterSpacing: "0.16em"
    fontVariation: "'wdth' 70"
rounded:
  square: "0px"
spacing:
  tight: "8px"
  cell: "10px"
  block: "12px"
  gutter: "18px"
  section: "22px"
  loose: "26px"
  page: "30px"
components:
  pad-strip:
    backgroundColor: "{colors.board}"
    textColor: "{colors.pad-ink}"
    typography: "{typography.masthead}"
    height: "56px"
    padding: "0 10px 0 18px"
  sheet:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.ink}"
    rounded: "{rounded.square}"
    width: "480px"
    padding: "0 18px 28px"
  date-numeral:
    textColor: "{colors.red}"
    typography: "{typography.display}"
  activity-cell:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.ink}"
    typography: "{typography.cell}"
    rounded: "{rounded.square}"
    padding: "10px 10px 9px"
    height: "78px"
  activity-cell-running:
    backgroundColor: "{colors.act-1-ultramarine}" # always the running activity's own ink; ultramarine shown
    textColor: "{colors.white}"
  stop-button:
    textColor: "{colors.ink}"
    rounded: "{rounded.square}"
    size: "44px"
  stop-button-active:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.sheet}"
  range-toggle-option:
    textColor: "{colors.ink}"
    typography: "{typography.control}"
    height: "34px"
    padding: "0 13px"
  range-toggle-option-selected:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.sheet}"
  rank-tab:
    textColor: "{colors.muted}"
    typography: "{typography.tab}"
    height: "42px"
    padding: "0 1px"
  rank-tab-selected:
    textColor: "{colors.ink}"
  ranking-row:
    textColor: "{colors.ink}"
    typography: "{typography.row}"
    height: "54px"
  time-strip:
    backgroundColor: "{colors.well}"
    height: "18px"
  button-primary:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.sheet}"
    typography: "{typography.button}"
    rounded: "{rounded.square}"
    height: "54px"
    width: "100%"
  button-outline:
    textColor: "{colors.ink}"
    typography: "{typography.control}"
    rounded: "{rounded.square}"
    height: "36px"
    padding: "0 12px"
  button-outline-disabled:
    textColor: "{colors.muted}"
  code-field:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    typography: "{typography.field}"
    rounded: "{rounded.square}"
    height: "52px"
    width: "100%"
  inline-field:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    rounded: "{rounded.square}"
    height: "44px"
  status-banner:
    backgroundColor: "{colors.red}"
    textColor: "{colors.white}"
    typography: "{typography.control}"
    padding: "8px 18px"
  sheet-total:
    textColor: "{colors.ink}"
    typography: "{typography.timer}"
  cell-field:
    backgroundColor: "{colors.well}" # empty cells; filled cells take their activity's ink
    rounded: "{rounded.square}"
    gap: "2px"
  sheet-legend-row:
    textColor: "{colors.ink}"
    typography: "{typography.tab}"
    rounded: "{rounded.square}"
    height: "50px"
---

# Design System: Lifetracker

## Overview

**Creative North Star: "The Daily Sheet"**

The system is the Tamil daily tear-off calendar that hangs on a kitchen wall: a maroon pad board holding one newsprint leaf per day, perforated along its top edge and printed in two inks. Today's leaf carries a huge red day numeral and, under it, the group's day: what you are on right now and for how long, a ruled grid of activities to tap, and a ranked list where every friend's day is printed as ink bands on one shared 24-hour axis. When a new day starts, yesterday's leaf tears off the pad and falls away.

Density is that of a printed form, not an app dashboard. One grotesque family (Archivo) is pulled to its narrowest, heaviest cuts for everything that is counted, and content is split by printed rules rather than boxes, with square corners throughout. Chrome is printed in black and calendar red only; every other hue on the leaf belongs to an activity, so colour always means "time spent on that". The leaf is a single phone-width column on the maroon board, readable in two seconds while walking.

The world refuses the category default for habit and time trackers: rounded pastel tiles, ring charts and a grouped list of cards. Time is drawn as bands you can compare, never tabulated as a spreadsheet of numbers.

**Key Characteristics:**
- A maroon pad board with one perforated newsprint leaf, centred and capped at 480px.
- Two chrome inks (black and calendar red) plus a darker red for small type.
- Eight activity inks, assigned by list position; colour appears only where an activity is.
- Archivo at condensed heavy widths with tabular figures for every number people compare.
- Printed rules instead of cards, square corners everywhere, perforation holes as the only curves.
- One shared time axis for every band; a running band has a torn right edge.
- A tear-off animation the first time the app opens on a new day.

## Colors

Two inks on newsprint, a maroon pad behind it, and a quarantined series of twelve activity inks.

### Primary
- **Calendar Red** (#D42A1F): the calendar's second ink. The day numeral, rank numerals, the emphasised word in page titles, the red "now" line on time strips, the focus ring, text selection, the input caret, the underline under text links, the strike-through on hidden admin rows, the checkbox accent and the status banner fill.
- **Deep Calendar Red** (#B3221A): the same red darkened for small type: weekday and week number in the date block, your own name in the ranking, error messages, the arrow on name-pick rows.

### Secondary
- **Pad Maroon** (#5A1016): the pad board behind the leaf, the page background on every width, the perforation holes, the PWA theme and splash colour.
- **Pad Blush** (#F3D9C8): text and line icons printed on the maroon pad strip.

### Tertiary
The activity inks, in assignment order. Activity *n* in the admin list (hidden ones included, so an ink never moves) takes ink *n*, wrapping after twelve.
- **Ultramarine** (#2B4BD8), **Rust** (#C2410C), **Forest** (#12733A), **Magenta** (#C2187A), **Violet** (#6A4BC9), **Ochre** (#86600A), **Teal** (#0B6E6E), **Slate** (#5B6472), **Cerulean** (#0369A1), **Umber** (#723F1D), **Khaki** (#4B4F17), **Plum** (#86198F): the running cell's fill, the current-activity name, the rank-by tab underline, the bands on time strips and week bars, and the "doing now" line under each friend's name.

### Neutral
- **Press Black** (#16130F): all body text, every structural rule, outlined control strokes, and the solid fill of the primary button and the selected range option.
- **Newsprint** (#F3F1EB): the leaf itself; also text on black fills.
- **Strip Well** (#E9E5DB): the empty track of every time strip and week bar.
- **Hairline** (#D3CEC3): the light rule between ranking and admin rows, quarter-day ticks inside the strip, inline-field underlines, disabled control strokes.
- **Faded Ink** (#6B655C): secondary text: "since 9:23 PM", unselected rank-by tabs, hints, footer, axis ticks, placeholders.
- **White** (#FFFFFF): text on an activity-ink fill and on the red banner, and selected-text colour.

### Named Rules
**The Two-Ink Rule.** Chrome is printed in Press Black and Calendar Red only. Every other hue on the leaf is an activity's ink and means time spent on that activity; there is no blue link, green success or amber warning.

**The Small Red Rule.** Calendar Red holds 4.48:1 on Newsprint, so it sets type only at 22px heavy and above (day numeral, rank numerals, title emphasis) and otherwise marks non-text (now line, focus ring, underlines). Red text smaller than that uses Deep Calendar Red (5.88:1).

**The Ink Order Rule.** An activity keeps one ink everywhere it appears, taken from its position in the list. Every ink in the series holds at least 4.5:1 as text on Newsprint and under white text, and inks 9 to 12 sit at least ΔE2000 16 from every other ink, the reds and Pad Maroon; a new ink must pass both before it joins.

## Typography

**Display Font:** Archivo (variable, width 62 to 125, weight 400 to 900, from Google Fonts) with system-ui, sans-serif
**Body Font:** Archivo, the same file, at normal width
**Label/Mono Font:** none; labels are Archivo, tracked and uppercase

**Character:** One grotesque family that behaves like a calendar printer's type case: counted things are squeezed narrow and set black, so a 132px numeral still leaves room beside it, while sentences stay at normal width and regular weight. The width axis is set with `font-stretch` percentages, which map one-to-one onto Archivo's `wdth` axis.

### Hierarchy
- **Display** (900, 132px, 0.76, width 62%, tabular): the day numeral in Calendar Red. One per leaf.
- **Headline** (900, 52px, 0.92, width 66%, uppercase): page titles on join, pick and admin ("Join your group"); one word may take Calendar Red.
- **Timer** (800, 46px, 1, width 68%, tabular): the running timer; its h/m units drop to 22px 700 Faded Ink.
- **Now** (900, 34px, 1.02, width 78%): the current activity's name, printed in that activity's ink.
- **Month** (900, 28px, 1, width 72%, uppercase): the month name in the date block.
- **Field** (800, 28px, width 80%, 0.12em, uppercase, tabular): typed group and admin codes.
- **Title** (900, 22px, width 75%, 0.02em, uppercase): section heads ("Most Study", "Activities", "People").
- **Rank** (900, 22px, width 65%, tabular): rank numerals in Calendar Red.
- **Row** (800, 18px, width 78%): friend names in the ranking; totals add tabular figures. The "doing now" line under each name is 14px 700 at the same width.
- **Cell** (800, 17px, 1.1, width 86%): activity names in the grid.
- **Button** (800, 17px, 0.04em, uppercase): the full-width primary button.
- **Body** (400, 16px, 1.35): lead paragraphs, capped at 34ch. Hints and error lines run at 15px.
- **Tab** (700, 15px): rank-by tabs; their totals drop to 600.
- **Control** (700, 14px): range toggle, Save/Add, footer links, banner (600).
- **Small** (400, 14px): "since" lines, footer and notes.
- **Label** (700, 13px, 0.1em, uppercase): form labels and the weekday and week lines of the date block.
- **Masthead** (800, 13px, width 70%, 0.16em, uppercase): the group line on the pad strip.

### Named Rules
**The Condensed Numeral Rule.** Every number people compare (date, timer, ranks, totals, tab counts, codes) is set in tabular figures, and the bigger it is, the narrower it is.

**The Printed Caps Rule.** Uppercase is reserved for printed headings, form labels, the masthead, the date block and typed codes. Names, activity names and sentences stay exactly as typed.

## Layout

A single column, never wider than 480px, centred on the maroon board; on a desktop the board shows on both sides and the leaf reads like a calendar pinned to a wall. The leaf keeps an 18px side gutter and respects the phone's safe-area insets at top and bottom. There are no width breakpoints.

The board view is one scroll in a fixed order: the 56px pad strip, the date block (22px above, 12px below the numeral), the now row (at least 92px), the 3-column activity grid (cells at least 78px tall, placed at mid-screen thumb height), the ranking head (title left, Today/Week toggle right), the rank-by tabs (a horizontal scroller that bleeds to the leaf's edges), the ranking rows (at least 54px) with the time axis under them, and the footer 26px below. Join, pick and admin pages start 30px down with a headline and a lead.

Ranking rows and the axis share one four-column grid (20px rank, up to 104px name, flexible strip, 62px total, 8px gaps), so axis ticks sit exactly under the strip. Every tap target is at least 44px; hover tints apply only on devices that hover.

## Elevation & Depth

Flat print on a lifted leaf. Inside the sheet everything is flat ink on paper: hierarchy comes from rule weight and type weight, never from layers. The only shadows are physical: the leaf lifts off the pad board, and the leaf that tears away casts a shadow while it falls.

### Shadow Vocabulary
- **Sheet lift** (`box-shadow: 0 24px 60px -24px rgba(0,0,0,.55)`): the newsprint leaf resting on the maroon pad.
- **Tear lift** (`box-shadow: 0 10px 18px -8px rgba(0,0,0,.35)`): yesterday's leaf as it tears off over today's date block.

### Named Rules
**The Rules-Not-Boxes Rule.** Content is separated by printed rules, never by cards, tinted panels or shadows. Rule weight carries rank: 2px Press Black closes a block (under the date, under admin section heads, above the name list), 1px Press Black separates sections and grid cells, 1px Hairline separates rows.

## Shapes

Square everywhere: no element has a rounded corner, and fields set a zero radius explicitly so phones don't round them. The only curves in the system are the perforation: a row of 3px-radius holes every 14px punched along the top edge of the leaf (and of the leaf that tears away), drawn in Pad Maroon so the board shows through.

A running band on a time strip ends in a torn right edge, a 4px zigzag cut, so "still running" reads by shape and not by hue alone. Outlined controls (stop, range toggle, Save) use a 1.5px Press Black stroke; fields are a single bottom rule. Icons are inline line drawings with a 2px round-capped stroke in the current text colour (back chevron, admin sliders, name-pick arrow); the stop control is a filled square.

## Components

### Pad Strip (Navigation)
The pad's printed header, outside the leaf.
- **Style:** Pad Maroon, 56px tall plus the top safe area, 18px left inset; the group line ("Lifetracker · 4 in group") in the masthead style in Pad Blush.
- **Actions:** on the board, one 44px admin-sliders link on the right. On admin and on a friend's sheet that link gives way to a back chevron on the left, before the group line. Icons are 22px line drawings.
- **Status banner:** when a tap fails to save or the server can't be reached, a full-width Calendar Red strip with white 14px text appears between the pad strip and the leaf.

### Date Block (signature)
The calendar leaf's face.
- **Layout:** the day numeral at Display size in Calendar Red on the left, bottom-aligned with a three-line stack 14px to its right: weekday (Label, Deep Calendar Red), month (Month, Press Black), "Week 50" (Label, Deep Calendar Red). A 2px Press Black rule closes it.
- **Tear-off:** the first time the app opens on a new day, a copy of yesterday's block, perforated and lifted, peels off over today's: it pivots from its top-right corner and travels 24px left and 150% up while turning -11 degrees and fading, over 1.1s on `cubic-bezier(.3,.1,.2,1)` after a 0.35s pause. It is skipped entirely under reduced motion.

### Now Row
- **Layout:** the current activity (emoji and name, Now style, in its ink) with "since 9:23 PM" in Small Faded Ink beneath; the Timer on the right; a 44px square stop control at the end.
- **Idle:** "Not tracking" in Press Black with a hint line, and no stop control.
- **Stop:** 1.5px Press Black square with a filled square glyph; pressing fills it Press Black with a Newsprint glyph.

### Activity Grid (Buttons)
The primary action: one tap switches activity, and the old one stops by itself.
- **Shape:** a 3-column ruled grid, 1px Press Black between cells and below the grid, no outer side borders, square cells at least 78px tall with 10px padding.
- **Content:** the admin's emoji (24px) top-left, the activity name (Cell style) bottom-left. Emoji are the group's own content; the chrome never uses emoji.
- **Running:** the cell fills solid with its activity's ink and the name turns white.
- **Hover / Press:** hover tints the cell 9% of its ink into Newsprint; press tints it 22%. The fill eases over 0.12s, and a tap gives a 12ms vibration where the phone supports it.

### Range Toggle and Rank-by Tabs (Chips)
- **Range toggle:** two options (Today, Week) inside a 1.5px Press Black outline with 2px inner padding; options are 34px tall, Control style. The selected option fills Press Black with Newsprint text.
- **Rank-by tabs:** one tab per visible activity (emoji, name, the group's total for it), 42px tall, 16px apart, scrolling sideways. Unselected tabs are Faded Ink; the selected tab turns Press Black and gains a 3px underline in its activity's ink. Tabs underline and never fill, so a solid activity-ink fill always means "running".

### Ranking Rows and Time Strip (signature)
Each friend's day printed on one shared time scale.
- **Row:** rank numeral (Rank, Calendar Red), the name (Row style; your own name in Deep Calendar Red) with what they're doing now beneath it in that activity's ink ("Study · 7m") or "Not tracking", the strip, and the total right-aligned. Rows are split by 1px Hairline, opened and closed by 1px Press Black.
- **Today strip:** an 18px Strip Well track spanning midnight to midnight, with Hairline ticks every 6 hours. Each session is a band in its activity's ink placed at its real time; a running band ends in the torn edge. A 2px Calendar Red line marks now and stands 4px proud of the track above and below.
- **Week bar:** the same track scaled to the longest weekly total in the group; the ranked activity's segment leads in full ink, every other activity follows at 28% opacity, so the bar and the number agree.
- **Axis:** tick labels (12a, 6a, 12p, 6p, 12a) at 11px in Faded Ink, sharing the rows' column grid so they sit under the strip. Shown for Today only.
- **Opens a sheet:** every row is a link to that friend's sheet; hover underlines the name in Calendar Red, press tints the row Strip Well.

### Friend Sheet (signature)
One friend's time, printed as an amount. Reached from a ranking row; the back chevron returns.
- **Head:** the name in the Headline style, a "Now on …" line beneath in Faded Ink with the activity in its ink, then the total in the Timer style beside the shared Today/Week toggle, over "tracked today, of 24 hours" / "tracked this week, of 7 days". A 2px Press Black rule closes it.
- **Caption:** 15px 700, at least 52px tall. By default it names the leader and their share; a tie on the minutes shown names everyone level ("Fun and Study, 37m each"). With an activity picked it reads "Study · 10h 37m, 50% of tracked time · 4 sessions, longest 5h".
- **Cell field:** square Strip Well cells, 2px apart, filled column after column with activity blocks sorted largest first. Today is 32×3 (a cell is 15 minutes), Week is 28×6 (a cell is an hour). Neither side is 24 or 7, so the field reads as an amount and never as a clock. Each activity rounds on its own, so equal times get equal cells and every listed activity gets at least one. A "1 square = 15 min" key sits beneath in 11px Faded Ink.
- **Legend:** two columns of rows, 50px tall: a 12px ink square, emoji and name, then the duration right-aligned (17px 800, width 78%, tabular). Entries under a minute are left out. Picking a row underlines it 3px in its ink and turns its name that ink. Other rows turn Faded Ink and their squares fade to 30%; in the field, the other activities' cells fade to 16% while empty cells stay.
- **Motion:** on opening, or on a range change, the Calendar Red now-line sweeps across the filled columns at 34ms a column. Each column prints in behind it (opacity and scale, 0.28s ease-out). The line rests at the fill's edge and lifts away over 0.28s, while the total counts up on an ease-out that lands with the last column. Refreshes redraw without motion, and reduced motion skips the sweep and the print-in.

### Buttons
- **Primary:** full width, 54px, Press Black fill with Newsprint text in the Button style; 18px above it. Disabled drops to 50% opacity.
- **Outline (Save / Add):** 36px tall, 12px side padding, 1.5px Press Black stroke, Control style. Disabled turns the stroke Hairline and the text Faded Ink. The empty "add" row's button fills Press Black once it has a name to add.
- **Text link:** footer actions in Control weight, Press Black, underlined 3px below the baseline in Calendar Red.
- **Focus:** every control shows a 3px Calendar Red outline, offset 2px.

### Inputs / Fields
- **Code field:** no box, a 2px Press Black bottom rule, 52px tall, transparent on the leaf, typed codes in the Field style with a Calendar Red caret. Focus turns the rule Calendar Red. The form label above is the Label style, 6px above the field; errors sit beneath in Deep Calendar Red, 15px 600.
- **Inline field (admin):** a 1px Hairline bottom rule, 44px tall, 17px 700, placeholders in Faded Ink; focus turns the rule Calendar Red. The emoji field is a 44px-wide, centred version at 22px.
- **Hidden row:** a hidden activity or person keeps its row, with its name in Faded Ink struck through in Calendar Red.
- **Shown checkbox:** native checkbox, 18px, accented Calendar Red, saves itself on change.

## Do's and Don'ts

### Do:
- **Do** print chrome in Press Black (#16130F) and Calendar Red (#D42A1F) on Newsprint (#F3F1EB), and give every other hue to an activity.
- **Do** assign activity inks by list position from the twelve-ink series, and use that one ink wherever the activity appears: running-cell fill, now name, tab underline, bands, "doing now" line.
- **Do** separate content with printed rules: 2px Press Black to close a block, 1px Press Black between sections, 1px Hairline (#D3CEC3) between rows.
- **Do** draw every time band on one shared axis (24 hours for Today, the group's longest total for Week), and mark a running band with the torn right edge, not with colour alone.
- **Do** set every compared number in condensed heavy Archivo with tabular figures.
- **Do** keep tap targets at 44px or more and the whole app in one column capped at 480px.
- **Do** skip the tear-off, the cell transitions and the friend sheet's sweep and print-in when the person prefers reduced motion.
- **Do** draw a sorted amount (the friend sheet's cell field) on a grid whose sides are neither 24 nor 7, so it can't be read as a clock.

### Don't:
- **Don't** use rounded pastel tiles, ring charts or a grouped list of cards: the category default this world refuses.
- **Don't** round a corner, box a group in a card or tinted panel, or add a shadow inside the leaf; the only shadows are the leaf on the pad and the leaf tearing away.
- **Don't** fill a control solid with an activity ink unless that activity is running; rank-by tabs underline, they never fill.
- **Don't** set Calendar Red text below 22px heavy; small red type uses Deep Calendar Red (#B3221A).
- **Don't** add a hue to chrome: no blue links, green success or amber warning.
- **Don't** show time as a table of numbers; totals sit beside the bands, never instead of them.
