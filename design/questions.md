# Design questions

These are things the code needs that the design docs don't answer yet. The code side raises them here instead of inventing canon. Alex takes the Open questions to the design project, the answers go into the Google Docs (linked from `CLAUDE.md`), and then the code follows. Each question is numbered once. Questions are never renumbered or reused, and answered ones stay in the file, so a `Q<n>` always means the same question.

A test (`tests/editor/validation/test_design_questions.gd`) reads this file in CI, so the entry format below is exact.

## Format

```markdown
## Q1. A short title

- **Needed by:** the system that needs the answer (and the milestone, if there is one)
- **Question:** what the docs don't say
- **The docs say:** what they do say, naming the doc and section
- **Suggested default:** what the code would build if it can't wait
- **Status:** Open
```

- **Headings:** each entry starts with a `## Q<n>. Title` heading. Entries run Q1, Q2, Q3 and on, in order with no gaps.
- **Fields:** every entry has the five fields, each once, in any order. A field's text can run onto the following lines.
- **Status** starts with one of these:
  - `Open`: nobody has answered it yet.
  - `Default in use`: the work couldn't wait. The suggested default is built behind a named constant or resource, and each place is marked with a `DESIGN-TBD: Q<n>` comment.
  - `Answered`: the docs now answer it. Name the doc, the section and the date, for example `Answered (Gameplay and Production, Combat, 2026-11-20)`. The code follows by PR and removes its `DESIGN-TBD` comments.
- **What fails the test:**
  - an entry with a missing, repeated or unknown field
  - an unknown status
  - an out-of-order number
  - a `DESIGN-TBD: Q<n>` in `game/`, `editor/`, `scenes/` or `data/` naming a question that isn't here
- **What doesn't fail it:** `DESIGN-TBD` comments still left for an Answered question are listed in the test output as a reminder.

The suggested defaults are the code side's guesses, not canon. Each one is a suggestion until the docs say otherwise. Text in `.tres` files can't hold a comment that survives the editor saving it, so a stand-in for text in `data/` is marked in the script that loads or defines it.

## Q1. What Case 1's memory readings show

- **Needed by:** the prototype's readings (`data/readings/`: Vale, the blank chip, Reyka's deck), surface and deep
- **Question:** What does each reading show, in words, on the surface and deep? What is the detail about the killer the deep chip reading gives for the end of the case?
- **The docs say:** Story, Horror: case 1's fear is "the wipe lived from inside Vale as white spreads over her stall like fog". Surface readings always give every clue a gate needs; deep reads give an extra detail. The routes each reading adds are in the README (a fourth route to "Reyka left" and to "Vale sold a memory that wasn't hers"). No wording.
- **Suggested default:** The playtest's own lines in `data/readings/*.tres` (`surface_text`, `deep_text`), written to test the mechanic.
- **Status:** Default in use, in `game/data/reading.gd`

## Q2. Case 1's reading leftovers

- **Needed by:** bleed-through's false clues (`data/clues/leftover_*.tres`)
- **Question:** What are case 1's leftovers, word for word, and which of them pay off in a later case?
- **The docs say:** Gameplay and Production, Making deductions feel clever, names three: the green door, the four hummed notes, the ring on the thumb. Which pay off, and where, is open.
- **Suggested default:** The three leftover clues in `data/clues/` (`leftover_door`, `leftover_tune`, `leftover_hands`), with the playtest's wording, supporting nothing.
- **Status:** Default in use, in `game/case/case_catalog.gd`

## Q3. What Vale's passenger says and points at

- **Needed by:** the passenger in the market (`DrownedMarket.VALE_POINTS`)
- **Question:** How does Vale, as a passenger, point the way: which clues, and in what words? Does she ever mislead?
- **The docs say:** Story: passengers give testimony, not skills, with their own wants and blind spots; they can point the right way or mislead. Story, Horror: Vale stands at the fog's edge.
- **Suggested default:** She points at the first clue the player hasn't found, in four plain lines, and never misleads.
- **Status:** Default in use, in `game/case/drowned_market.gd`

## Q4. The opening caption on the market floor

- **Needed by:** the caption the first time he steps onto the market floor (`DrownedMarket.MARKET_OPENING`), and the art test's opening thoughts
- **Question:** What does the narration say when case 1 opens?
- **The docs say:** Nothing yet.
- **Suggested default:** One plain line naming the market, Vale's taped stall and the badge reader.
- **Status:** Default in use, in `game/case/drowned_market.gd` and `game/art_test/art_test.gd`

## Q5. Inner-voice lines for bleed-through

- **Needed by:** the lines that play on entering a room at each symptom tier (`MindState.BLEED_LINES`)
- **Question:** What does the detective hear and feel at mild, strong and severe bleed-through?
- **The docs say:** Story: lights flicker into how they looked in a victim's memory, and he hears voices and feels hands that aren't his. No lines.
- **Suggested default:** Three short lines per tier, written to make the tiers felt in a playtest.
- **Status:** Default in use, in `game/mind/mind_state.gd`

## Q6. What loopers say

- **Needed by:** the combat test ground's loopers (`Looper`): the line one says when its rig is pulled, and the flash a grabber's hold pushes into him
- **Question:** What do loopers say, back as themselves, and what does a grabber's flash show?
- **The docs say:** Gameplay and Production, Combat: pulling a rig lets them say one line from their own life; a grabber's hold pushes its loop into him as a flash of someone else's memory. No lines.
- **Suggested default:** A few plain placeholder lines per kind.
- **Status:** Default in use, in `game/world/looper.gd`

## Q7. How thugs, drones and loopers look

- **Needed by:** the hostiles' and loopers' sprites (`Hostile`, `Looper`)
- **Question:** What do case 1's gang, the trap drones and the loopers look like?
- **The docs say:** Sample case: the Drowned Market: a gang renting freezer space in Cold Storage, and trap drones at the dead drop. Gameplay and Production, Combat: loopers come in three kinds (brawler, alarm, grabber). No looks.
- **Suggested default:** Thugs and loopers as flat silhouettes on the cast's body (thugs red), drones as small pixel hulls.
- **Status:** Answered (Sample case: the Drowned Market, Where combat happens, How the hostiles and loopers look, 2026-12-11): no hostile is drawn red. The Cold Storage gang wear freezer jackets with amber headlamps, Reyka's security matte charcoal armor, and the trap drones are small white shells with one lens. Loopers are market-goers with a glowing temple rig, and the three kinds differ only in posture. The stand-ins in `game/world/hostile.gd` and `game/world/looper.gd` stay until the code follows (#43, #39).

## Q8. The evidence tablet's names

- **Needed by:** the tablet's boot screen and tabs (`TabletArt`)
- **Question:** What are the tablet's model name and its casebook's name?
- **The docs say:** Gameplay and Production, The evidence tablet: made by Diligence and issued by the Tracer Bureau; "the names on its screen (Casebook, Field Slate Mk IV) are placeholders".
- **Suggested default:** Casebook and Field Slate Mk IV.
- **Status:** Default in use, in `game/art/tablet_art.gd`

## Q9. What the cast looks like

- **Needed by:** the code-drawn cast (`ArtCast`) and the sprites exported from it
- **Question:** What do the detective, Case 1's people (Osk, the fixer, the maintenance tech, Vale) and the later cast (Leith, Cass, Velvet, Pell) look like?
- **The docs say:** Look and Feel sets the style and palette, and Alex picked the realistic 8-head body at 72 px in the art passes. Story calls Leith "a fogged man in white" in the runner's reading. Cass is nonbinary (they/them). No other looks.
- **Suggested default:** The looks in `game/art/art_cast.gd`, each with a comment on what it leans on.
- **Status:** Default in use, in `game/art/art_cast.gd`

## Q10. What a failed file costs

- **Needed by:** filing on the evidence tablet, for fill-in theories (#31) and the timeline reconstruction (#33)
- **Question:** When the player files a theory or a timeline stretch that doesn't hold, what does it cost them?
- **The docs say:** Hub, Open questions: the cost of a failed file is open and is to be decided at M1. The design rule is that wrong paths cost something real (clearance, a life, intel at the end), never progress.
- **Suggested default:** No cost, behind one named constant, until the M1 playtest decides.
- **Status:** Answered (Hub, Open questions, and Gameplay and Production, Case board, 2026-12-11): a failed file costs nothing until the M1 playtest decides.

## Q11. Case 1's fill-in statements

- **Needed by:** fill-in theories from a word bank (#31), and the full tally at the end of the case (#38)
- **Question:** What are case 1's fill-in statements, what slots does each have, and which words fill them (right and wrong)?
- **The docs say:** Gameplay and Production, Making deductions feel clever and The evidence tablet: theories are statements whose slots the player fills from a word bank that captures add to. One example: "[Reyka] left the stall at [20:14], [two hours] before [Vale] died".
- **Suggested default:** One statement per current theory (six), with words taken from the existing clue text.
- **Status:** Answered (Sample case: the Drowned Market, The board for this case, Fill-in statements, 2026-12-11): five statements, with the right and wrong words for each slot and where each word comes from.

## Q12. Case 1's contradictions

- **Needed by:** pressing contradictions on the Statements tab (#32)
- **Question:** Which statement and capture pairs in case 1 disagree, and what does pressing each one give the player?
- **The docs say:** Gameplay and Production, Making deductions feel clever and The evidence tablet (Statements tab): contradictions are a board action. One pair: Osk's "around ten" against the market cam at 20:14.
- **Suggested default:** Two or three pairs; pressing one adds a note to the board, never a fact on its own.
- **Status:** Answered (Sample case: the Drowned Market, The board for this case, Contradictions, 2026-12-11): two pairs, Osk against the market cam and the fixer against the D. Marr tag; pressing one adds a note, never a fact.

## Q13. Case 1's timeline reconstruction

- **Needed by:** the Timeline tab (#33)
- **Question:** What lanes does case 1's reconstruction have, which slots are fixed and which open, which capture gives each event card, and which blocks confirm into which facts?
- **The docs say:** Gameplay and Production, Making deductions feel clever and The evidence tablet (Timeline tab): one lane per person, event cards of four kinds with trust borders, blocks that confirm into facts. It names 20:14 (cam), "two hours after" (thermal), about 22:15 (heat), Osk's "around ten", and a 22:10 to 22:15 block.
- **Suggested default:** Lanes for Vale, Reyka and "someone"; three blocks, one per true fact's timing.
- **Status:** Answered (Sample case: the Drowned Market, The board for this case, Timeline reconstruction, 2026-12-11): lanes for Vale, Reyka and Someone, and two blocks (Reyka's visit, the visitor); the catalog fact has no block.

## Q14. Case 1's horror beats in detail

- **Needed by:** case 1's remaining horror beats (#39)
- **Question:** Where and when does the knock from the sealed tunnel door come, what does the trap drones' footage of him lead to, and which market stall sold Leith's test batch (where the loopers sway)?
- **The docs say:** Story, Tone: case 1 has four horror beats, including one knock from a sealed tunnel door (atmosphere, not one of the three true-night knocks), the trap drones filming him, and loopers by the stall that sold the test batch. Gameplay and Production, Combat: loopers in case 1 are atmosphere only. Looper looks are Q7.
- **Suggested default:** The knock on first entering the tunnels; the drones' footage turns up in a later case; loopers sway by one stall on the market floor.
- **Status:** Answered (Sample case: the Drowned Market, Horror beats, 2026-12-11): the knock at the flood-tunnel entrance on first arrival, the drones' footage returning in case 2's vault, and the loopers by Fragment.

## Q15. How the rest of case 1's cast looks

- **Needed by:** the code-drawn cast (`ArtCast`) for drawing the rest of case 1's people (#43)
- **Question:** What do Sato, Captain Ruiz, J. Reyka and D. Marr look like?
- **The docs say:** Look and Feel sets the style and palette; Story lists the case 1 cast. Q9 covers the detective and the market's people but not these four. Thugs and drones are Q7.
- **Suggested default:** Looks in `game/art/art_cast.gd`, each with a comment on what it leans on, as Q9 does.
- **Status:** Answered (Story, Case 1 cast, 2026-12-11): a look for each of the four; D. Marr is seen only as hands wearing an ID band, and Ruiz mostly as a call portrait.

## Q16. Saving

- **Needed by:** the title screen, pause menu and saving (#47)
- **Question:** Does the slice save mid-case, when, in how many slots, and what does a save hold?
- **The docs say:** Nothing yet beyond the pillars. Mind carries across cases ("Play again, symptoms carried over").
- **Suggested default:** Save on each room change and on closing the tablet, in one slot, holding the case state, the Mind state and the room; Restart case from the menu clears the case and keeps Mind.
- **Status:** Answered (Gameplay and Production, Case board, 2026-12-11): one autosave slot, saved on each room change, when the tablet closes and right after every file; Restart case keeps the Mind state.
