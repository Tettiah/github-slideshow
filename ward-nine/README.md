# The Last Shift at Ward Nine

A narrative psychological-horror text adventure for **Grant Searle's Z80 BASIC 4.7b**
(the NASCOM-derived Microsoft BASIC used by his 9-chip Z80 machine, the RC2014 and similar).
It's written to fit a **32K RAM** machine.

St. Jude's Sanatorium, 02:14. You're the new night resident, sent to audit Ward Nine.
Your ledger, your instruments and a brass galvanometric meter strapped to your wrist.
Nothing here is what you were told.

| File | What it is |
|---|---|
| `WARDNINE.BAS` | **Load this one.** Packed build: no REMs, no spare spaces, CRLF line endings, every line ≤ 72 chars. |
| `WARDNINE_SRC.BAS` | Readable, commented master source. Edit this one, then repack. |
| `tools/pack.py` | Builds `WARDNINE.BAS` from the source, re-points jumps that landed on REM lines, checks line lengths and estimates tokenized size. |
| `tools/msbasic.py` | Test interpreter for this BASIC dialect (2-char variable names, run-once FOR loops, ?FC/?BS/?UL errors, keyword crunching with no spaces needed). |

## Loading it

1. Reset the board. At `Memory top?` press **RETURN**.
2. Type `NEW`.
3. Paste `WARDNINE.BAS` from your terminal **with a transmit delay**. BASIC tokenizes each line as it
   arrives and will drop characters if you blast it. About 1 ms per character and 100–200 ms per line
   works (Tera Term: *Setup → Serial port → Transmit delay*).
4. `RUN`.

**Memory:** the packed program is about 27.6 KB tokenized. With arrays (~2.3 KB), the `CLEAR 800`
string space and the stack, that leaves roughly 1 KB of headroom on a 32K board. These are estimates
from the packer and test interpreter, not a measurement on a real ROM. If you ever hit
`?OM Error`, change line 30 to `CLEAR 600`. Don't load `WARDNINE_SRC.BAS` on a 32K machine: the REMs
and spaces push it over.

Lowercase input is fine. The parser takes two words (`TAKE CARD`, `X MIRROR`, `SET DIAL 90`,
`INSERT 3`, `GO NORTH`, `PICK UP THE NOTE`, `LOOK AT ROD`). Type `HELP` in game.

## Systems

**Galvanometer.** The status line shows clock, stability and static charge:

```
[02:31] STAB #######... 72%  CHG 33%  LAMP 35
```

- **Stability** drains when you read incriminating evidence (first read only), stand in darkness
  (−6 a turn without a lamp, −1 with one), get spotted by orderlies, botch procedures or breathe
  anaesthetic gas.
- **Static charge** builds every turn, faster beside the Engine and the electrotherapy array. At 100%
  it discharges through you (−20 stability). `GROUND` at a copper rod (West Corridor, East
  Corridor, Engine Vault) bleeds it off and steadies you. `BREATHE` helps a little, but not while
  charge is high.
- **Sensory collapse** at 0%: you're sedated and wake on the Reception bench at 02:14, the clock
  reset and the ledger open "at the same page". Items and progress persist. The **third** collapse
  ends the game.

**Gaslight.** Dark rooms (both corridors, the carbolic baths, the lift) need your lamp lit. It burns
1 gas per turn. `REFILL LAMP` at the main in Reception (unlimited) or from a canister. **Orderlies**
patrol the corridors. When you hear hobnails, a lit lamp means you'll be seen next turn. Douse it
and they walk past.

## Map

```
                 [7 RECORDS ARCHIVE]
                        | (brass keycard)
[4 LAVAGE]--[2 WEST COR.]--[1 RECEPTION]==airlock==[3 EAST COR.]--[5 CARBOLIC BATHS]
                 |  (steam)                             |
             [8 LIFT CAGE]                [10 ELECTROTHERAPY THEATRE]
                 | down                                 | (magnetic bolt)
     [9 WARD NINE: ENGINE VAULT]               [6 SURGEON'S OFFICE]
```

Dark rooms: 2, 3, 5, 8. Grounding rods: 2, 3, 9. Card readers: 1 (terminal), 9 (Engine reader).

## Puzzle chain

| # | Where | Do | Unlocks |
|---|---|---|---|
| 1 | West Corridor | Light lamp, take **Card #01 OBSERVATION** | — |
| 2 | Lavage Ward | `TURN VALVE` (bleed pressure) **then** `USE SCALPEL` on the pump. Prying first scalds you (−15). Take **Card #02 GASTRIC FLUSH** | — |
| 3 | Reception | `INSERT 1` | East airlock opens |
| 4 | Reception | `INSERT 2` | Steam rerouted, lift works |
| 5 | Electrotherapy | Plate reads `RELEASE AT 1#0 V`, gauge reads 60, ledger margin says "twice the Leyden reading", so `SET DIAL 120` (115–125 works; 126–140 surges charge; >140 gas, −25) | Surgeon's Office |
| 6 | Surgeon's Office | Take **orbitoclast**, **Card #03 LOBOTOMY**, the **note** | — |
| 7 | Carbolic Baths | `USE ORBITOCLAST` on Specimen 1-B. Per the note: point **3** (under the upper lid), **2** taps, sweep **1** (toward the temple). A wrong step costs −10; retry | Brass keycard |
| 8 | Reception → north | Keycard opens Records. Take **Card #04 MASTER OVERRIDE** | — |
| 9 | Lift → down | Engine reader: `INSERT 1`, `2`, `3`, `4` *in order of treatment*. Wrong order: sequence fault, gas, −20, start over | Ending |

Feeding each card to the Reception terminal also prints a tape fragment of Subject 0001's record.

## Foreshadowing ladder (subtle → explicit)

1. The Reception clock reads 02:14 and never moves. The carriage driver wouldn't take your fare.
2. Ledger entries dated 1851 in your own hand; "appointed this week".
3. `X ME`: brass rings set into both wrists "for the meter". Meter serial No. **0001**.
4. Duty roster: night resident scraped out. Pigeonhole RESIDENT: decades of dust.
5. Patient journal in your handwriting: "I tell them I am expected upstairs."
6. Tape #01: "CARRIES LEDGER. LEDGER PERMITTED. DO NOT CORRECT." Tape #02: "ASKS FOR LEDGER."
7. Electrotherapy cuffs set to your wrist size. Mirror: scar under the left eyelid.
   Tape #03: "LEUCOTOMY, LEFT … RE-SEED FROM ROUTINE 'RESIDENT'."
8. Discharge certificates signed with your name, dated 1851 to now. Empty staff drawer.
9. Admission file, Subject 0001: admitted 02:14, "convinced of a medical appointment. Carries a
   ledger. Indulge it." Schematic: "the subject will not perceive the seam."
10. The crypt figure breathes in time with you.
11. **Ending:** override rejected. No resident has ever been on duty. Subject 0001 "Patient Zero",
    self-designation *Dr. (your name)*. Every memory is flagged SYNTH., delivered via cranial and
    wrist ports. The clamps close, then the loop restarts: cycle 4118, 02:14, a carriage at the gate.

There is no good ending. The other one (three sedations) gets you carried down and re-seeded.

## State reference (for modders)

| Var | Meaning |
|---|---|
| `R` | room 1–10 · `S` stability · `Q` static charge · `G` gas · `L` lamp lit · `T` minutes past midnight |
| `M` | collapses · `P` cards accepted at the Engine reader · `AP` orderly approaching |
| `O(1..12)` | object location: room #, `0` carried, `-1` hidden, `-2` used up |
| `F(1)` airlock · `F(2)` lift steam · `F(3)` archive · `F(4)` mag-bolt · `F(5)` card #02 freed · `F(6)` valve bled · `F(7)` keycard extracted · `F(8..11)` terminal tapes read |
| `EX(h)` | first-read flags for the stability cost of scenery handler *h*. `EX(29)` = first descent |

Text tables (rooms, objects, verbs, scenery nouns, ambient lines, tape printouts) are `DATA` from
line 9000. `#` at the end of a tape string is replaced by the player's surname.

## Rebuilding and testing

```sh
python3 tools/pack.py WARDNINE_SRC.BAS WARDNINE.BAS     # build + size/line-length check
python3 tools/msbasic.py WARDNINE.BAS                   # play it on your PC
python3 tools/msbasic.py WARDNINE.BAS commands.txt      # scripted run, one input per line
```

Keep source lines ≤ 72 characters (the ROM's input buffer). Only the first **two** characters of a
variable name count, and the ROM crunches keywords inside names, so `TOTAL` or `STOP2` break things.
`FOR` bodies always execute once. Statements after a false `IF … THEN` on the same line are skipped.

## Spoiler walkthrough

```
(name) · RETURN · LIGHT LAMP · W · TAKE CARD · GROUND · W · TURN VALVE · USE SCALPEL ·
TAKE CARD · TAKE CANISTER · E · E · INSERT 1 · INSERT 2 · E · N · SET DIAL 120 · N ·
TAKE ORBITOCLAST · TAKE CARD · TAKE NOTE · S · S · GROUND · E · USE ORBITOCLAST · 3 · 2 · 1 ·
W · GROUND · W · N · TAKE CARD · S · W · GROUND · N · D · GROUND ·
INSERT 1 · INSERT 2 · INSERT 3 · INSERT 4
```
