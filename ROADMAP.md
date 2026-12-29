# The House of Twelve Fortnite roadmap

The first Fortnite release is the full Zodiac Wing. It has twelve chambers in six Day and Night pairs, solo and two-player co-op, the split Codex bridge, three difficulty paths, twelve sigils, the Ophiuchus finale, and the optional relic collection and projection room. The finish line is a published island that can be joined and completed in Fortnite.

The House of Twelve brief and Codex handoff govern the puzzle structure. The cover art sets the look of the house. The twelve chambers, finale, and projection room sit inside a connected observatory estate with a roofed arrival court and landscaped grounds. The full Libra lock, the other original Zodiac lock chains, and the solo teammate roster still need source recovery. Prototype answers and room layouts are development decisions recorded where they are used.

The native Easy preview spans all twelve Zodiac chambers, from the observatory forecourt to the enclosed Serpent Court and its sanctuary. The optional relic hunt opens the Projection Room from the first foyer. See the [native relic playtest](#native-relic-hunt-and-projection-room) for the latest Fortnite result.

## Sessions

| Session | Create | Completion evidence | Release points |
| --- | --- | --- | ---: |
| 1. Stage 1 source and layout | The session roadmap, the Easy Aries–Libra controller, original sounds and room effects events, and a blockout of the two rooms and their routes. | Source, editor wiring, local gameplay and audio checks, and a collision check of the exported FBX. | 6 |
| 2. Stage 1 playable build | A UEFN island project with a playable foyer, Cold Forge, Hall of Scales, bridge, and paired exits. Import the Verse and audio and place their devices. | Build Verse Code succeeds. Solo and two-player Fortnite sessions clear both rooms, including both solve orders, a wrong input, and a reconnect. | 10 |
| 3. Stage 1 art and interaction | A readable calendar, four forge drums, copper scales and pan motion, Codex consoles, doors, visual effects, and gold-and-blue room lighting inspired by the cover art. | In-game captures and controller playtests show readable controls and distinct feedback for a successful action, mistake, and reset. | 8 |
| 4. Zodiac progression | A reusable controller for pair activation, the sigil ledger, stage transitions, round resets, and difficulty selection. | Earn 2 for the foyer selector and local checks that its locked setting reaches both current pairs. Earn 6 after live campaign tests cover resets, ordered gates, one award per pair, and the finale opening at twelve. | 8 |
| 5. Taurus and Scorpio | The second pair, including its room art, locks, clues, bridge, sigils, and difficulty layers. | Earn 2 for import-ready Easy and Intermediate routes verified with local solo and co-op checks. Earn 7 when Expert is ready and all three paths pass both play modes in Fortnite. | 9 |
| 6. Gemini and Sagittarius | The third pair, including its room art, locks, clues, bridge, sigils, and difficulty layers. | Complete the pair in Fortnite in both play modes and verify the clues at each difficulty. | 9 |
| 7. Cancer and Capricorn | The fourth pair, including its room art, locks, clues, bridge, sigils, and difficulty layers. | Complete the pair in Fortnite in both play modes and verify the clues at each difficulty. | 9 |
| 8. Leo and Aquarius | The fifth pair, including its room art, locks, clues, bridge, sigils, and difficulty layers. | Complete the pair in Fortnite in both play modes and verify the clues at each difficulty. | 9 |
| 9. Virgo and Pisces | The sixth pair, including its room art, locks, clues, bridge, sigils, and difficulty layers. | Complete the pair in Fortnite in both play modes and verify the clues at each difficulty. | 9 |
| 10. Solo and difficulty finish | Three-teammate switching, onboarding, and the full Easy, Intermediate, and Expert routes across all pairs. | Finish the Zodiac Wing solo using the authored teammate abilities. Confirm that difficulty changes the reasoning path and preserves puzzle answers. | 6 |
| 11. Ophiuchus and relics | The thirteenth door, Ophiuchus finale, 26 relics, and the optional projection room. | Complete the finale with twelve sigils. Verify the projection room unlock separately with all relics. | 6 |
| 12. Release candidate | The enclosed observatory estate and its exterior setting, full-campaign playtests, controller and text readability checks, performance and memory passes, and final listing media based on the playable island. | Verify that every intended arrival and route stays inside the playable enclosure. Reproduce the release tests through Fortnite and clear UEFN validation and Creator Portal requirements for the build. | 7 |
| 13. Fortnite release | Publish the island through Creator Portal and verify the published version. | Join through the published island code in Fortnite and verify the start, progression, and finale. | 4 |

The weights total 100. Points are earned when their stated evidence is recorded. Each session report states what was completed, what comes next, and the percentage of the Zodiac release earned so far.

## Session 1 report

- **Completed** The Easy paired-room Verse source, presentation events, ten original Stage 1 WAVs, and a foyer-to-exit blockout with 20 device landmarks. Local simulations covered duplicate effects, both solve orders, and player departures and rejoins. The WAVs decode as 48 kHz mono PCM. Reimporting the FBX preserved the 30 collision volumes, including clear routes from the foyer to each room and a landing reachable through either open exit.
- **Next** Assemble and compile Stage 1 in UEFN, then play it solo and with a second player in Fortnite. The current Cloud desktop runs Linux. This step needs access to a Windows machine with UEFN and Fortnite installed.
- **Overall completion** 6% of the Zodiac release. Session 1 earns all six source and asset points. Live build, playtest, and release points are pending.

## Session 2 preparation report

- **Completed** Published the game framework and Verse source to GitHub. Built and locally checked Libra's scale props and the code that moves them. The FBX checks confirmed the beam pivot, hanging pan pivots, and room collision. Simulated input covered both tilt directions, equal weights, and rapid changes. The meshes and audio are in the development workspace.
- **Next** Assemble the Stage 1 island in UEFN and verify both rooms, the moving scales, and the paired exits in solo and two-player Fortnite sessions. The live session requires a connected Windows workstation with UEFN and Fortnite.
- **Overall completion** 6% of the Zodiac release. Session 2 points are earned after the live build and playtests.

## Campaign progression preparation report

- **Completed** Added the shared Verse controller for the six Zodiac pairs and linked the Aries–Libra controller to it. Local simulations cleared all six pairs in order, exercised duplicate and out-of-order completions, restored the shared count for returning players, and opened the Ophiuchus entrance at twelve sigils. The standalone Stage 1 route passed both solve orders as well.
- **Next** Use the [Stage 1 Verse source](uefn/Verse) to assemble and compile the first playable island in UEFN, then verify solo and co-op in Fortnite. Live checks need access to a Windows workstation with UEFN and Fortnite.
- **Overall completion** 6% of the Zodiac release. The campaign prep is source work. Live gate verification and the difficulty selector remain part of Session 4.

## Stage 1 difficulty preparation report

- **Completed** Added a prototype Intermediate route. Each wing verifies two records, spots a decoy, and recovers a hidden Codex page for the other wing. The final apparatus uses the same answers as Easy. Local device simulations passed both solve orders and a partner leaving mid-puzzle. The Blender blockout marks the six record and drawer locations, all reachable before the exits open.
- **Next** Compile Stage 1 in UEFN and play Easy and Intermediate solo and in co-op in Fortnite. The live checks require a connected Windows workstation with UEFN and Fortnite. Expert remains in the difficulty milestone.
- **Overall completion** 6% of the Zodiac release. The new preparation work is ready for the first live build and playtests.

## Cold Forge presentation preparation report

- **Completed** Modeled the seven-day calendar, four numbered drums, and hearth details. The optional Verse-controlled pointer advances with the weekday selection and returns to Monday when the forge resets. Local checks exercised the pointer and existing puzzle routes. The Blender FBX reimport verified the pointer pivot, exported labels, and clear approaches to the controls.
- **Next** Use a local Windows desktop session to assemble and compile Stage 1 in UEFN. Run Easy and Intermediate in Fortnite with one player, then with two accounts and two players. Check label readability, pointer direction, both solve orders, and rejoining.
- **Overall completion** 6% of the Zodiac release. The live build, gameplay checks, and presentation acceptance checks are pending.

## Codex drawer preparation report

- **Completed** Added a physical Codex cabinet to each wing. On Intermediate, verifying both records slides out the tray and folio. Collection activates after the slide and removes the folio from the scene. Local device simulations covered premature pickup, repeat confirmation, the wrong wing, and a player departure. The exported meshes passed visibility and approach checks in Blender.
- **Next** Compile in UEFN and run the solo Fortnite playtest on Easy and Intermediate. Verify record order, the drawer reveal and pickup, the bridge exchange, and the paired exits. Invite the second player once the solo routes pass.
- **Overall completion** 6% of the Zodiac release. The live build and playtest milestones are pending.

## Paired exit presentation report

- **Completed** Modeled the Aries and Libra double doors with individual hinge pivots and split zodiac medallions. Both room solves start the four leaves together. The exit barriers release and the stage awards its two sigils after the doors finish. The Blender reimport verified the pivots, the clearance around the arches, and an open route from either wing to the landing. Local simulations covered both solve orders, missing or interrupted leaves, a departure during the opening, and Stage 2 activation.
- **Next** Import and compile the updated kit in UEFN. Test the full solo route through both exits on Easy and Intermediate, then repeat with two players in Fortnite.
- **Overall completion** 6% of the Zodiac release. Live UEFN and Fortnite verification are pending.

## Taurus and Scorpio preparation report

- **Completed** Built the Easy prototypes for Taurus's Vault of Offerings and Scorpio's Witness Archive, with a shared foyer, bridge clues, puzzle controls, and paired exits. Added a campaign roster that carries Day and Night assignments across pairs and lets a remaining player continue after a departure. Reimported the Stage 2 FBX and checked access to all controls. Local simulations passed both solve orders in solo and co-op and advanced the shared ledger from two to four sigils.
- **Next** Compile and play the two-pair route in UEFN and Fortnite, solo first. Verify the landing transfer, both Stage 2 entrances, the clue exchange, and role continuity. Stage 2's Intermediate and Expert paths remain in the difficulty work.
- **Overall completion** 6% of the Zodiac release. Stage 2's room names and puzzles are prototypes. The live milestones still need in-game evidence.

## Foyer selection and Stage 2 Intermediate report

- **Completed** Added a foyer selector that locks Easy or Intermediate at Begin and applies the choice to both pairs. Built Taurus and Scorpio's Intermediate records, decoys, drawers, and folio pickup using the shared study code. Both difficulty routes kept the existing Vault and Archive solutions. Local checks cleared both solve orders in solo and co-op and verified that either campaign mode progresses from zero to four sigils. The Blender reimports confirmed accessible selector controls, records, and drawers.
- **Next** Compile the two-pair kit in UEFN. Verify the selector and both difficulty routes in a solo Fortnite session, then repeat in co-op. Expert and the remaining Zodiac pairs still need production work.
- **Overall completion** 10% of the Zodiac release roadmap. This session earns 2 points for local foyer selection and 2 for the Stage 2 Easy and Intermediate package, in addition to the 6 earned in Session 1. Live playtest points are pending.

## Aries and Libra Expert report

- **Completed** Built a standalone Expert prototype with nine steps and three decoys per chamber. Each player authenticates two engraved registers. Both bridge signals must arrive before the final apparatus responds. The forge keeps Tuesday and Drum IV. Libra keeps its provisional three weights per pan. Local simulations cleared both solve orders solo and in co-op, including a partner departure, and verified a single two-sigil award. The Expert FBX reimport preserved all four collision volumes and clear approaches to the twelve register keys and two relay buttons.
- **Next** Build Taurus and Scorpio's Expert evidence, relay, and import assets. In UEFN, assemble the Aries–Libra kit, compile all three paths, and complete the solo Fortnite tests before bringing in a second player.
- **Overall completion** 10% of the Zodiac release roadmap. The build and playtest gates require evidence from UEFN and Fortnite. The release goal stays active through all twelve chambers, Ophiuchus, the relic hunt, and island-code verification.

## Taurus and Scorpio Expert report

- **Completed** Built the standalone Expert route. Taurus reconstructs the witness order from the bell ledger and gate entries. Scorpio uses crate weights and a threshold rule to work out what Taurus must keep. The nine-step routes add three decoys per chamber and require both signals at the bridge. The original Stage 2 prototype solutions carry through all three difficulties. Local simulations passed both relay and solve orders solo and in co-op, including a partner leaving mid-puzzle. Blender verified all eighteen evidence plates, the fourteen Expert controls, and the existing apparatus and exit routes after FBX reimport.
- **Next** Build the Gemini–Sagittarius Easy prototype, including the two room locks, bridge clues, and the first blockout. In a connected UEFN session, compile the Aries–Libra and Taurus–Scorpio builds. Start live testing with the first pair solo before bringing in a second player.
- **Overall completion** 10% of the Zodiac release roadmap. The remaining Taurus–Scorpio points are earned after both play modes pass in Fortnite on all three difficulties. Both Expert builds currently run as standalone pair tests.

## Gemini and Sagittarius Easy report

- **Completed** Built the Twin Lantern Hall and Archer's Meridian as provisional locks for the recovered third pairing. The Twin Legend and shared watch rule guide the two lanterns. The Archer's chart and the second page guide the metal and element selectors. Local simulations checked every apparatus combination, both send and solve orders in solo and co-op, and a partner departure and return. The linked Easy simulation cleared the first three controller pairs to reach six sigils. Blender reimport verified the evidence plaques, eight controls, paired approaches, and thirty collision boxes.
- **Next** Build the Gemini–Sagittarius Intermediate records, decoys, and hidden folios around the same answers. Once UEFN is connected, compile the first three Easy pairs, start with a solo Fortnite run, and then repeat with two players.
- **Overall completion** 10% of the Zodiac release roadmap. The third pair earns its nine points after all difficulty routes pass the live Fortnite checks in both play modes.

## Gemini and Sagittarius Intermediate report

- **Completed** Built four engraved records and two Codex drawers for the third pair. Gemini follows the closed seal and notched sighting arm. Sagittarius authenticates the Dawn watch and matches the Dusk token. Each wing has one broken-seal decoy. Each player verifies both records and recovers a folio before sending the page. The apparatuses use the Easy answers. Local solo and co-op simulations passed both solve orders, drove both drawers through a 38 cm reveal, and reached six sigils in a linked Intermediate campaign. Blender verified both closed folio positions and the approaches to the four study stations, two pickups, and base controls after FBX reimport.
- **Next** Build the Gemini–Sagittarius Expert environmental evidence, three decoys per chamber, and shared signal lock. In a connected UEFN session, compile the first three pairs and start the live checks solo before moving to co-op.
- **Overall completion** 10% of the Zodiac release roadmap. The third pair's milestone still requires all difficulty routes in Fortnite in both play modes.

## Gemini and Sagittarius Expert report

- **Completed** Built the standalone Expert route with four wall references, four registers, and three decoys per chamber. The orbital stops, sight rail, lantern window, and watch relief identify the six register marks in each wing. Both bridge signals unlock the original lantern and sighting apparatuses. Local simulations passed both signal orders and both solve orders, solo and in co-op, including a partner departure and rejoin. Blender verified the four references, eighteen register rows, fourteen buttons, and the paths to both exits after FBX reimport.
- **Next** Build the Cancer–Capricorn Easy prototype with its two locks, bridge clues, and Blender blockout. Once the native editor is connected, create a blank UEFN island named `HouseOfTwelve`, import and wire the Stage 1 kit, build Verse, and launch the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The first three pairs have local prototypes across all three difficulties. UEFN compilation and the live Fortnite milestones are pending.

## Cancer and Capricorn Easy report

- **Completed** Built the Tide Cistern and Summit Winch as provisional rooms for the fourth pair. Their split Codex pages use a lunar metal chart and tide gauge in Cancer and a planetary metal chart and anchor diagram in Capricorn. Local simulations checked every lock setting, both page and solve orders in solo and co-op, a departure and rejoin, and the linked Easy route to eight sigils. Blender reimport confirmed 34 collision hulls, 33 device landmarks, and routes to all eleven controls and both exits.
- **Next** Build the Cancer–Capricorn Intermediate evidence and Codex recovery. When the native UEFN editor is available, create the blank `HouseOfTwelve` island, wire and compile Stage 1, and run its solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The Cancer–Capricorn milestone requires all three difficulty routes and successful solo and co-op Fortnite playtests.

## Cancer and Capricorn Intermediate report

- **Completed** Added the Rigging Warrant, Hook Survey, Inlet Charter, and High Water Roll. Each wing has one broken-seal decoy. Two verifications and a folio recovery unlock its bridge page, and the base apparatuses keep their answers. Local simulations covered 16 scenarios across solo and co-op, both resolve orders, both partner roles leaving and rejoining, and the linked Intermediate route to eight sigils. Blender verified all four records, eighteen device and prop landmarks, two concealed folios, and the approaches after reimporting the six new collision hulls.
- **Next** Build Cancer–Capricorn Expert with wall evidence, three decoys per chamber, and a shared signal lock. When the native UEFN editor is visible, create `HouseOfTwelve`, import and wire Stage 1, build Verse, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The fourth pair's milestone requires all three paths and live solo and co-op verification.

## Cancer and Capricorn Expert report

- **Completed** Built the standalone Expert route with the Cliff Survey, Summit Standard, Valve Diagram, and Tide Standard. The four registers each accept one three-mark sequence. Three competing rows per wing can be ruled out from the wall evidence. Local simulations checked all 108 three-mark inputs, both signal and solve orders in both play modes, and either player's departure and return. Both signals are required before the apparatuses will respond. The original lock answers passed, and Intermediate now checks for the local folio as well as the incoming page. Blender verified all four wall references, eighteen register rows, fourteen Expert buttons, and both exit routes after FBX reimport.
- **Next** Create the blank `HouseOfTwelve` island in UEFN when the editor is connected, then import Stage 1, build Verse, and run the solo Fortnite playtest. Build the Leo–Aquarius Easy prototype with its two apparatuses, split Codex clues, and room blockout while editor access is pending.
- **Overall completion** 10% of the Zodiac release roadmap. The first four pairs have all three local difficulty prototypes. The Cancer–Capricorn milestone requires live solo and co-op checks of all three routes.

## Leo and Aquarius Easy report

- **Completed** Built the Sun Gallery and Windwell as provisional rooms for the recovered fifth pairing. A shadow chart and lens samples lead Leo to the lion seal. An elemental vent chart and flume map guide Aquarius's well. Local simulations verified every lock setting, both page and solve orders, either partner's departure and return, and a solo and co-op Easy clear through ten sigils. Blender reimport confirmed 31 collision hulls and 33 device landmarks, with approaches to all five clue stations, eight controls, and both exits.
- **Next** Build the Leo–Aquarius Intermediate evidence and hidden folios. Once the native UEFN editor is reachable, create the blank `HouseOfTwelve` island, record its exact editor version, import and wire Stage 1, build Verse, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The fifth pair's milestone requires all three difficulty paths and live solo and co-op Fortnite tests.

## Leo and Aquarius Intermediate report

- **Completed** Added the Vent Charter, Arch Tally, Mirror Writ, and Lens Inventory. Each wing verifies two records and rules out one broken-seal decoy. Recovering the folio allows its bridge page to be sent. Both apparatuses require their local folio and incoming clue. Local solo and co-op simulations reached ten sigils in the linked Intermediate campaign, exercised both record and solve orders, and passed both player departure cases. Blender reimport verified six collision hulls, eighteen placements, both drawer poses, and routes to the clue stations, pickups, and exits.
- **Next** Build the Leo–Aquarius Expert route with environmental clues, three decoys per room, and the shared bridge lock. When the native UEFN editor is reachable, create `HouseOfTwelve`, record the exact editor version, compile Stage 1, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The fifth pair's milestone requires all three paths and live solo and co-op Fortnite tests.

## Leo and Aquarius Expert report

- **Completed** Built the standalone Expert route with four wall references for vent heights, flume arches, shadow lengths, and shutter rays. Each wing rules out three competing rows and files six marks before sending its signal. Local simulations checked all 108 three-mark inputs, both signal and solve orders, and either partner leaving and rejoining. Both signals unlock the original apparatuses. Blender reimport verified the four references, eighteen register rows, twenty device placements, and approaches to all controls and both exits.
- **Next** Build the provisional Virgo–Pisces Easy route with two apparatuses, two Codex clues, and the sixth pair's room blockout. When the native UEFN editor is reachable, create `HouseOfTwelve`, record the exact editor version, import and compile Stage 1, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The first five pairs have three local difficulty prototypes. The fifth pair's milestone requires all three paths to pass in solo and co-op in Fortnite.

## Virgo and Pisces Easy report

- **Completed** Built the provisional Herbarium and Twin Current. Virgo compares leaf arrangements and files the specimen in its elemental drawer. Pisces interprets the spring and sea directions for the two fish. Their shared clear finishes the six-pair Easy route. Local solo and co-op simulations reached twelve sigils, held the Ophiuchus gate after the first Stage 6 lock, and opened it after the second. Blender verified 37 collision hulls, 37 placements, ten controls, and both routes through the threshold into the antechamber.
- **Next** Build the Virgo–Pisces Intermediate evidence and hidden folios. When the native UEFN editor is reachable, create `HouseOfTwelve`, record the exact editor version, import and compile Stage 1, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. All twelve chambers now have a linked Easy source prototype. The Ophiuchus finale and live Fortnite verification remain release milestones.

## Virgo and Pisces Intermediate report

- **Completed** Built the River Warrant, Bronze Run, Specimen Index, and Drawer Register. Each wing verifies two records, rules out one broken-seal decoy, and recovers a folio. Local solo and co-op simulations verified both record and solve orders, partner departures, and the linked Intermediate campaign through twelve sigils. The Ophiuchus threshold opens after both Stage 6 locks clear. Blender reimport verified the four records, both drawer poses, six collision hulls, eighteen placements, and the approaches to the pickups and antechamber.
- **Next** Build the Virgo–Pisces Expert wall evidence and bridge lock for standalone play. When the native UEFN editor is reachable, create `HouseOfTwelve`, record the exact editor version, import and compile Stage 1, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The Easy and Intermediate source routes reach the Ophiuchus threshold in local tests. The finale, Expert campaign integration, and live Fortnite verification remain pending.

## Virgo and Pisces Expert report

- **Completed** Built the standalone Expert route with four wall references for channel counts, river features, pressed leaves, and elemental layers. Each wing rules out three false entries before sending its signal. Local simulations checked all 108 three-mark inputs across the four registers, both signal and solve orders in solo and co-op, and either player's departure and return. Both signals are required and the apparatuses retain the original prototype answers. Blender reimport verified all four wall references, eighteen register rows, twenty placements, and paths to both exits and the Ophiuchus threshold.
- **Next** Add Expert to the campaign foyer and verify the six-pair route to twelve sigils. The Intermediate and Expert overlays share placement space in Stages 3 through 5. Set up their visibility and collision to follow the selected difficulty. When the native UEFN editor is reachable, create `HouseOfTwelve`, record the exact editor version, import and compile Stage 1, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. Every pair has all three local difficulty prototypes. The linked Expert route, live Fortnite verification, and release remain pending.

## Linked difficulty report

- **Completed** Added the Expert choice to the campaign foyer, split the first two Codex cabinets into Intermediate overlays, and bound overlay visibility and collision to the selected difficulty in Verse. In twelve local campaigns, Easy, Intermediate, and Expert each reached twelve sigils in solo and two-player play with both solve orders. Ophiuchus held until the second Stage 6 lock. The chooser held its setting through a run and reset for a fresh round. Blender reimport verified the new four-button lectern, both separate archive meshes, and the Stage 1 and Stage 2 approaches.
- **Next** Build the three-teammate solo switching prototype and its onboarding, with the new roles and abilities marked as provisional. When native UEFN is reachable, create `HouseOfTwelve`, record the exact editor version, import and compile Stage 1, and run the solo Fortnite playtest.
- **Overall completion** 10% of the Zodiac release roadmap. The linked routes reach the Ophiuchus entrance in local simulations. Solo teammate abilities, the Ophiuchus finale, relics, live Fortnite verification, and publication remain pending.

## Solo teammate report

- **Completed** Added the provisional Reader, Mechanist, and Keeper roles. Solo players switch at any of thirteen stations, with one shared active role across all six pairs. In twelve local campaign playthroughs with the stations wired, both play modes cleared all three difficulties and both solve orders. Wrong-role interactions left puzzle state intact. Both Stage 1 partner departures and returns preserved the selected role, current settings, and one sigil award per pair. Blender verified the station's labels, controls, simple collision, and placements.
- **Next** Build the Ophiuchus chamber beyond the twelve-sigil door, its prototype finale puzzle, and the release completion flow. Keep relic collection independent of the finale. When native UEFN is reachable, create `HouseOfTwelve`, record the exact editor version, import and compile Stage 1, and run the solo Fortnite playtest first.
- **Overall completion** 10% of the Zodiac release roadmap. The local routes reach the Ophiuchus threshold with teammate switching. The finale, relic hunt, live Fortnite verification, and publication remain pending.

## Ophiuchus finale report

- **Completed** Built the provisional Serpent Court after the twelve-sigil door. Both wings share relief clues, align the serpent's head and tail, and seal the sanctuary together. The team can return to Stage 6 or explicitly finish the run. Twelve full local campaigns cleared the finale across all three difficulties, both player counts, and both solve orders. The tests covered approaches before twelve sigils, both players returning, wrong marks, one victory event, and a fresh round. Blender reimport verified the room's collision, carved clues, twenty-six placements, and the gated sanctuary approach.
- **Next** Build the shared relic collection and projection room, place two original relics in each ordinary chamber, and record the decisions for the last two. Connect routes for players returning from the finale to search the wing. When native UEFN is reachable, create the blank `HouseOfTwelve` island, record its editor version, assemble and compile Stage 1, and run solo first in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. A complete local prototype run now ends at Ophiuchus. Relics, native UEFN compilation, live Fortnite playtests, and verified publication remain pending.

## Relics and projection report

- **Completed** Built the shared 26-relic hunt, backtracking routes, and a projection room with six original stills. Each ordinary chamber has two relics. The Stage 3 landing and Serpent Court are provisional locations for the other two. Local solo and co-op simulations covered all three difficulties, unique credit per relic, late joins, and round resets. The projection room opened on the 26th relic before Ophiuchus was solved. A separate run completed Ophiuchus with zero relics. Blender checks verified the exports and walkable approaches.
- **Next** Prepare the release candidate and its live test checklist. The first editor session will create `HouseOfTwelve` in native UEFN, record the editor version, assemble Stage 1, build Verse, and run the solo Fortnite playtest. Once solo passes, test Stage 1 in co-op and integrate the rest of the wing.
- **Overall completion** 10% of the Zodiac release roadmap. The remaining release points require UEFN compilation, Fortnite playtests, release checks, or verified publication.

## Live build preparation report

- **Completed** Prepared the native build and release checklist with Stage 1 solo first, the six full-wing playthroughs across three difficulties, reconnect and optional relic checks, memory and publishing checks, and a published-code verification. Audited the Verse device and movement calls against Epic's API reference. Planned eight zone origins, reimported 20 room and overlay meshes to verify separate footprints, and extracted 581 room-relative placements from Blender. The local campaign and relic regressions passed again.
- **Next** Develop the Stage 1 lighting and legibility pass around the gold Day Wing and blue Night Wing treatment. With a native UEFN session connected, create `HouseOfTwelve`, record the editor version, build Verse, assemble Stage 1, and run the solo Fortnite checks before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite tests, release checks, and verified publication are pending.

## Stage 1 lighting and legibility report

- **Completed** Built warm and cool lighting for the Cold Forge and Hall of Scales, with separate task lights for clues and controls. Modeled original sun and crescent sconces, two entrance signs, and a foyer relief with all twelve Zodiac signs. Added matte title insets to the Expert registers. Blender verified the five fixture exports, all 28 lighting and fixture placements, player-height sightlines, and the Expert overlay collision and controls. The private kit includes the native placement and lighting settings.
- **Next** Assemble Stage 1 in native UEFN when the editor connection is available. Record the editor version, build Verse, and run the solo Fortnite playtest with a controller before co-op. Develop the matching atmosphere and clue lighting for Taurus and Scorpio in Blender while the native editor is pending.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 art points require in-game readability and feedback checks in Fortnite.

## Stage 2 lighting and clarity report

- **Completed** Built the bronze Vault and blue Witness Archive lighting, reused the House sconces, and modeled the Taurus and Scorpio crests and the apparatus bezels. Moved the Crown, Key, and Bell emblems to the pedestal fronts for player-height visibility. Blender verified 38 room-relative light and fixture placements, the six independent gameplay indicators, both seals and Codex drawers, and all four Expert registers. The local campaign and relic regression passed.
- **Next** Extend the lighting and clue checks to Gemini and Sagittarius. With native UEFN connected, assemble Stage 1, record the editor version, build Verse, and capture the solo controller playtest before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. The lighting is ready for native placement and tuning. Live UEFN compilation, Fortnite playtests, and verified publication are pending.

## Stage 3 lighting and clue readability report

- **Completed** Lit the Twin Lantern Hall and Archer's Meridian and built original entrance crests and a shared foyer relief. Verified 54 lighting and fixture placements in Blender. Matched renders distinguished all eleven selection indicators, and player-height checks covered both clue plaques, the Codex readouts and folios, and all eight Expert registers and references. The local campaign, finale, and relic checks passed.
- **Next** Light the Cancer and Capricorn chambers and check their clues, controls, and difficulty overlays from the player approach. When native UEFN is connected, create the island, record the editor version, build Verse, and run Stage 1 solo in Fortnite before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. The 100-point milestones still require evidence from the native build, Fortnite playtests, and publishing.

## Stage 4 lighting and feedback report

- **Completed** Lit the Tide Cistern and Summit Winch and built their entrance crests, a shared relief, and a gauge bezel. Verified 57 placements, player-height views of the clues and Codex, all six gauge bands, three weights, and both anchor indicators in Blender. The local campaign and relic checks passed. In Stage 5 preflight, brought the Windwell's sight glass forward from its housing and verified its visibility from the aisle.
- **Next** Light the Sun Gallery and Windwell. Check the mirror, lens, vent, and flume selections and both success lights under the room lighting. With native UEFN connected, create the island, record the editor version, build Verse, and run Stage 1 solo before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. UEFN compilation, Fortnite playtests, release checks, and verified publication are pending.

## Stage 5 lighting and feedback report

- **Completed** Lit the Sun Gallery and Windwell and built their entrance crests, a shared foyer relief, and a low lens-bench bezel. Verified 61 placements and the player-height clue and Codex views. Matched Blender renders distinguished all twelve selections and both success cues. The local apparatus, campaign, finale, and relic checks passed.
- **Next** Light the Herbarium and Twin Current and check their clues, success indicators, and the route to the Ophiuchus door. In the first native UEFN session, create the island, record the editor version, build Verse, and playtest Stage 1 solo before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. Full-wing compilation, live Fortnite tests, release checks, and verified publication are pending.

## Stage 6 lighting and Ophiuchus approach report

- **Completed** Lit the Herbarium, Twin Current, and Ophiuchus approach. Added two success medallions, a serpent crest, and a plaque marking the twelve-sigil requirement. Blender verified 73 placements, all fourteen gameplay lights, the evidence views, and the approach to the departure and return pads. The six-pair audit verified 311 lighting and fixture placements, and the local campaign tests confirmed the Ophiuchus gate opens on the second Stage 6 clear.
- **Next** Light the Serpent Court and check the relief exchanges, the sanctuary reveal, the Finish Run controls, and the optional Projection Room. In the first native UEFN session, create the island, record the editor version, compile Verse, and playtest Stage 1 solo before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. Full-wing native compilation, Fortnite playtests, release checks, and verified publication are pending.

## Serpent Court and Projection Room lighting report

- **Completed** Lit both Serpent Court wings, the sanctuary reveal, the Finish Run control, and the optional Projection Room. Added an original bronze frieze and brass aisle lamps. Blender verified 54 placements, readable reliefs, all six selection states, and distinct artwork on all six stills. The layout audit now covers 365 light and fixture placements across eight zones. Local campaign and relic checks passed, including the gallery opening before Ophiuchus and finishing with zero relics.
- **Next** Audit the full import kit for native setup gaps. With native UEFN connected, create the island, record the editor version, compile Verse, and assemble and playtest Stage 1 solo before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. Full-wing native compilation, Fortnite playtests, release checks, and verified publication are pending.

## Device wiring and Stage 1 preflight report

- **Completed** Checked 622 device assignments against the current Verse declarations, asset paths, and placement sheets. Built eight wall-mounted Intermediate record stations for Aries, Libra, Taurus, and Scorpio, each with separate display and control positions. Blender verified all 24 new placements and the Cold Forge approach. The private kits include the assignment sheets, and the local campaign and relic checks passed.
- **Next** With native UEFN connected, create `HouseOfTwelve`, record the editor version, compile Verse, and assemble Stage 1. Use the focused kit for the solo Fortnite playtest and verify its paths and controls before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. The next release points require native UEFN compilation and live Fortnite playtests.

## Spawn, gates, and travel report

- **Completed** Set starting dimensions for 26 native Barriers and documented the Spawn Pad and Teleporter settings. Checked foyer, chamber, landing, and return access against the exported collision for all three difficulties. The gate boxes overlap the jambs and lintels, and the walking model stayed inside each room. Each of the twelve travel directions has one assigned receiver. Local tests also covered both Stage 1 solve orders, the four moving leaves, and the full campaign and relic routes.
- **Next** Create the native island, record its UEFN version, and compile the Verse source. Assemble Stage 1 with the saved settings and verify the two spawns, both exits, and the solo route in Fortnite. Bring in the second player after solo passes.
- **Overall completion** 10% of the Zodiac release roadmap. The first live build and Fortnite playtest evidence are pending.

## Paired gate presentation report

- **Completed** Built a shared bronze Day gate and silver Night gate for Stages 2 through 6. Verified 20 hinge positions and ten frame placements in Blender. In local tests, the later pairs kept their Barriers active until the last leaf finished, then awarded two sigils and advanced once. Both solve orders, a damaged leaf, player departures, the full campaign, and the relic routes passed local checks.
- **Next** Create the native UEFN island, record its editor version, and compile the current Verse source. Assemble Stage 1 and verify the solo route first in Fortnite. Test co-op and mount the shared gates when integrating the later pairs.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and verified publication are still pending.

## Thirteenth Door presentation report

- **Completed** Built provisional bronze and indigo sanctuary doors for the Ophiuchus finale. Blender verified both hinge poses and 2.29 meters of clearance between the open leaves. Local tests passed both seal orders, player departures during the swing, a blocked leaf, and a round change. The Barrier, reveal light, and Finish Run now wait for both leaves to finish moving. The full campaign and relic simulations passed again.
- **Next** Create `HouseOfTwelve` in native UEFN, record the editor version, and compile the 28 Verse files. Assemble Stage 1 and play it solo in Fortnite before inviting a second player. Check the sanctuary animation, victory cue, and fresh-round reset when the full wing is installed.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and verified publication are still pending.

## Foyer and Stage 1 onboarding report

- **Completed** Added mode-specific instructions to the foyer selector and the Stage 1 solo and co-op greetings. The guidance directs players to the bridge on Easy, records on Intermediate, and registers on Expert. Local tests verified the selector before and after Begin, both wing assignments, partner departure and rejoin, and the effective mode in a standalone test. Built a provisional bronze slate frame and checked all six readouts from both foyer spawn approaches in Blender. The campaign, finale, and relic simulations passed again.
- **Next** Create `HouseOfTwelve` in native UEFN, record the version, and compile the current Verse. Play Stage 1 solo first and verify the starting prompt, wing signs, and first puzzle action at each difficulty. Bring in a second player after solo passes.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and verified publication are still pending.

## Stage 1 restart report

- **Completed** Added explicit cleanup and reset for Stage 1. Six consecutive local runs on the same devices covered Easy, Intermediate, Expert, and a new roster. The round reset restores the forge, scales, pages, registers, and doors, removes the prior button handlers, and resets the standalone sigil tracker. Local tests stopped a round before Begin, during a Codex drawer move, and partway through a paired gate opening. The next run cleared once. The campaign, relic, sanctuary, and shared gate simulations passed again.
- **Next** Create the native `HouseOfTwelve` island, record its UEFN version, and compile Verse. In the first solo Fortnite session, restart during a drawer reveal and gate opening, then check the replay and invite a second player after solo passes. Extend the same restart checks to the later pairs during full-wing integration.
- **Overall completion** 10% of the Zodiac release roadmap. The first native build, live playtests, release checks, and verified publication are still pending.

## Full Zodiac replay report

- **Completed** Extended round cleanup to Taurus through Pisces and restored the Ophiuchus door poses on restart. Six consecutive local campaigns on the same devices covered all three difficulties and both play counts. Each run reset the relic count, chamber controls, and finale, awarded twelve sigils, and finished once. Local motion tests restarted every later pair and the sanctuary during a door move and then cleared the new run. Blender rechecked the packaged gate and sanctuary meshes.
- **Next** Create `HouseOfTwelve` in native UEFN, record the editor version, and compile Verse. Start with the Stage 1 solo playtest, then add the second player. Verify the same-session restart and full-wing progression in Fortnite after assembling the rest of the island.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and verification of the published island remain pending.

## Campaign resume report

- **Completed** Added a prototype **Resume the run** console to the first foyer. The console sends a player to the current pair's foyer once the team clears Stage 1, and to the Serpent Court at twelve sigils. Local checks covered all six destinations and a Stage 4 co-op rejoin with six sigils and one seal already set. The player kept their wing assignment and the pair cleared once. Blender verified the console approach from both spawn pads across all three difficulty layouts.
- **Next** Create `HouseOfTwelve` in native UEFN, record the editor version, and compile the 28 Verse files. Run Stage 1 solo in Fortnite before bringing in a second player. During full-wing integration, verify the resume console after a co-op rejoin and a solo visit to the Projection Room.
- **Overall completion** 10% of the Zodiac release roadmap. The native build, live Fortnite playtests, release checks, and published-island verification are pending.

## Stage 1 split clue report

- **Completed** Built two engraved rule plates into the Cold Forge and the Hall of Scales and revised the pages exchanged at the bridge. The Cold Forge uses the recovered Tuesday and Emperor IV lore. The plate presentation and Libra's copper balance are prototypes. Blender verified both plates from player height, and local campaign, replay, rejoin, and relic tests passed.
- **Next** Create `HouseOfTwelve` in native UEFN, record the editor version, and build Verse. Run Stage 1 solo first and confirm both plates and incoming pages can be read with the Fortnite camera. Then run co-op and verify both players can derive their answers from the rule and the page their partner sends.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, solo and co-op Fortnite playtests, release checks, and verification of the published island are pending.

## Campaign arrival guidance report

- **Completed** Added personal directions at the six active arrivals from Taurus and Scorpio through the Serpent Court. Normal portal travel and the foyer resume console reuse the existing Stage 1 HUD. Local tests covered both co-op assignments, solo travel, round resets, and a Stage 4 rejoin where the returning Night player got the Summit Winch direction and kept the team's progress. The device audit verified the HUD assignment and all six receivers.
- **Next** Create `HouseOfTwelve` in native UEFN, record the editor version, and compile Verse. Run Stage 1 solo first, then co-op. After connecting the full wing, verify the directions on both normal portal travel and the resume route in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and verification of the published island are pending.

## Zodiac asset import report

- **Completed** Audited all 100 Zodiac FBXs in Blender. Cleaned 43 exports, removing 2,254 zero-area or near-zero-area triangles and repairing collapsed UVs. Compared the reimports against the previous kit and verified the visible surfaces, existing valid UVs, material assignments, pivots, and 285 collision hulls. Added the cleanup to the Blender exporter for future revisions.
- **Next** Create `HouseOfTwelve` in native UEFN and record the editor version. Import the Stage 1 shell, overlays, and moving props from the refreshed kit. Verify the materials, collision, and hinges in the editor, compile Verse, and playtest Stage 1 solo before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. Native import and compilation, both Fortnite play modes, release checks, and published-island verification are pending.

## Source recovery and native build handoff

- **Completed** Checked the accessible GitHub repository history, branches, tags, releases, pull requests, and issues against the brief and handoff. The available history starts with this project's framework and later Verse implementation. Recorded the recovered Cold Forge rule and the provisional Zodiac work in the project framework. [Design provenance](https://github.com/HOMELANDAI/HOUSE-OF-TWELVE/blob/main/docs/README.md#design-provenance)
- **Next** The release is waiting on a connected Windows desktop with native UEFN and Fortnite. Create `HouseOfTwelve` there, record the UEFN version, import the Stage 1 kit, compile Verse, and run the solo Fortnite playtest before co-op.
- **Overall completion** 10% of the Zodiac release roadmap. The import kits and development checkpoint are ready for the native build. Live playtests, release checks, and published-island verification remain pending.

## Stage 1 forge effects report

- **Completed** Made one Verse state control the Cold Forge light and its optional looping Embers spawner. A wrong strike cools both effects. Round end and the next start clear them. Local device checks passed for ignition, wrong strikes, relight, success, and restart, and the full campaign and relic regression passed. The binding sheet places the spawner at the existing hearth landmark.
- **Next** Create `HouseOfTwelve` in a connected native UEFN session, record the editor version, and assemble Stage 1 from the refreshed kit. Compile Verse and run the solo Fortnite test first. Check the light and embers together, including a restart while the forge is lit. Begin co-op after solo passes.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, solo and co-op Fortnite playtests, release checks, and published-island verification are pending.

## Campaign rejoin report

- **Completed** Made the progression controller assign wings on joins and release them on departures. The five later pairs read the campaign roster in linked play and manage their own roster in standalone tests. Local checks covered either wing leaving, temporary solo access, and filling the vacancy with six sigils. A Stage 4 rejoin preserved the prior seal and showed the Summit Winch cue after the Stage 1 controller had stopped. The full campaign, relic, gate motion, and sanctuary regressions passed.
- **Next** Create `HouseOfTwelve` in a connected native UEFN session, record the editor version, import Stage 1, and compile Verse. Playtest solo before co-op, then verify both wing departure and rejoin cases after connecting the full campaign.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and published-island verification are pending.

## Hall of Scales reset report

- **Completed** Fixed the Hall of Scales restart. The round reset cancels a queued or active tilt and restores the beam and both pans to their saved neutral poses. Local tests covered 36 tilt and room orientations, rapid input, restarts before and during motion, and the first input in the new round. The full campaign and relic regression passed.
- **Next** Create `HouseOfTwelve` in a connected native UEFN session, record the editor version, import Stage 1, and compile Verse. Run the solo Fortnite playtest first. Restart while the scales are tilting and check all three props at spawn and on the first new weight, then run the co-op test.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and published-island verification are pending.

## Intermediate Codex drawer report

- **Completed** Added a recovery path for a tray or folio that fails to slide open. The shared Intermediate code retries the open pose and keeps the folio collectible if the retry fails. Local simulations passed for both motion failures, a refused retry, a restart during movement, and the full campaign and relic paths. Blender verified that all twelve folios are concealed at rest and visible beneath their pickup markers at the open pose.
- **Next** Create `HouseOfTwelve` in native UEFN, record the editor version, import Stage 1, and compile Verse. Run the solo Fortnite test first. On Intermediate, check that both folios become visible and collectible after the records, including after a same-session restart. Run co-op after solo passes.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and published-island verification are pending.

## Stage 1 limestone report

- **Completed** Built original limestone for the foyer and both Stage 1 chambers. The UEFN kit includes three tileable 1024 × 1024 maps for color, surface relief, and roughness. Blender verified the wall finish against the installed lights, the existing placements, and the collision proxies. The private lighting guide records the material settings and the exact mesh slot.
- **Next** Create `HouseOfTwelve` in native UEFN, record the editor version, import the Stage 1 rooms and limestone maps, and compile Verse. In the solo Fortnite test, check the stone courses and the rule plates under both wings' lighting before testing with a second player.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and published-island verification are pending.

## Stage 1 interaction prompts report

- **Completed** Added Verse prompts for the Stage 1 controls, the shared Intermediate and Expert evidence, the teammate stations, and the campaign foyer. Integrated the incoming UEFN wiring revision and checked the 21 tagged bindings. The weekday wheel and both pans show the action their next press will take. Local tests covered both cycles, a wrong strike, the sealed state, round restart, and the solo and co-op campaign routes. [Native wiring revision](https://github.com/HOMELANDAI/HOUSE-OF-TWELVE/commit/5470c915485f3bc12fab20c72685894097bd2ec6)
- **Next** Open `HouseOfTwelve` in native UEFN, record its version, and compile the merged Verse. Verify the Stage 1 bindings and the prompts from a controller in the solo Fortnite run, including a round restart. Bring in the second player after solo passes.
- **Overall completion** 10% of the Zodiac release roadmap. Native compilation, live Fortnite playtests, release checks, and published-island verification are pending.

## Native Stage 1 tracker and solo logic report

- **Completed** Opened the HouseOfTwelve island in UEFN 44.10 and tested the Easy pair on a private Fortnite server. A temporary test invoked the existing button handlers with a live solo player. It checked both Codex transfers, Aries-first and Libra-first clears, wrong-drum and uneven-scale recovery, zero sigils after reset, and exactly two sigils after each clear, including repeat inputs. The first run found a completed tracker that survived the puzzle reset. The rerun passed after explicitly resetting and reassigning the tracker. The standalone award now sets the shared total, and a player joining after the clear receives that total.
- **Regular build** Removed the temporary test and confirmed a fresh Fortnite start at 0/2. Walked into the Cold Forge and verified the locked exit, the weekday prompt, and the missing-Codex-page response from a physical button press. Reoriented all four native billboards into the chambers and lowered them below the room titles. The status boards include the two lock rules.
- **Next** Complete a player-driven walkthrough of both chambers and exits. Clear with a second Fortnite account, including a disconnect and rejoin mid-pair, before connecting Taurus and Scorpio.
- **Overall completion** 10%. The solo logic test exercised real Verse devices in Fortnite. Full player-driven solo and co-op acceptance, including the physical room interactions, is pending.

## Stage 1 zodiac reliefs report

- **Completed** Built original Aries and Libra lintel reliefs for the Cold Forge and Hall of Scales. The gilt ram and silver scales are two separate UEFN mesh exports with matching accent lights and placement rows. Blender verified visibility from the foyer and both thresholds, sign clearance, UVs, pivots, and collision-free imports. The eight-zone lighting audit passed with 369 placements.
- **Next** Place the reliefs in the native UEFN 44.10 project and verify them from the Fortnite player camera. Walk the Easy pair solo with the standard controls and confirm the sigils reset in a fresh round. Run co-op after the solo clear.
- **Overall completion** 10% of the Zodiac release roadmap. Player-driven Stage 1 acceptance, full-wing playtests, release checks, and published-island verification are pending.

## Expert relay feedback report

- **Completed** The Expert bridge now announces its unlock to both players across all six pairs. Libra's balance board names the full offering so the rule applies to every difficulty. Local simulations checked both signal orders, one cue per relay unlock, the waiting state after the first signal, and either player departing and returning. The full campaign and relic checks passed.
- **Next** Use UEFN 44.10 for the player-driven Stage 1 run. Clear Easy solo with the standard room controls, then verify two-player progress through a reconnect. Include an Expert replay to check the shared unlock cue from both wings.
- **Overall completion** 10% of the Zodiac release roadmap. Player-driven Stage 1 acceptance, full-wing playtests, release checks, and published-island verification are pending.

## Cold Forge control placement report

- **Completed** In the Stage 1 import layout, moved the weekday confirmation in front of the dial and the four drum controls to the player-facing rims. Updated the three Blender scenes and device sheets. With the exits closed, Blender verified clear approaches to all 20 active controls on Easy, 30 on Intermediate, and 32 on Expert. The companion lighting check passed for the room signs and clues.
- **Next** In UEFN 44.10, verify the controls from the Fortnite player camera and complete the player-driven solo clear. Then test the paired exits and two-sigil award with two players, including a mid-pair reconnect.
- **Overall completion** 10% of the Zodiac release roadmap. The private server logic test passed. Player-driven Stage 1 acceptance still needs both play modes.

## Stage 1 reconnect guidance report

- **Completed** Updated Stage 1 so a returning player sees the current task for their wing. The HUD follows the saved folio, page, register, signal, and seal states. Sealing a room before sending its outgoing page calls out the page the partner still needs. Twelve local reconnect runs passed across all three difficulties, both solve orders, and either player's departure. Each run opened the paired exits and awarded two sigils once.
- **Next** Build the latest Verse in native UEFN and complete the player-driven solo clear. Then play with two Fortnite accounts and check the HUD when either player returns after a page, signal, or seal.
- **Overall completion** 10% of the Zodiac release roadmap. Live Stage 1 acceptance, full-wing playtests, release checks, and published-island verification are pending.

## Later Zodiac control placements report

- **Completed** Extended the Blender approach check across Taurus through Pisces. The Crown and Bell reliefs hid their Button mounts in the Vault of Offerings. Aligned all three token controls in front of the reliefs and updated the Stage 2 placement scenes and device sheets. All 341 control checks passed across the three difficulty layouts with the exits closed. The separate Aries and Libra check passed again.
- **Next** Compile the current Verse in UEFN 44.10 and finish the player-driven Stage 1 solo clear, then test two-player play with a mid-pair reconnect. Use the revised Taurus placements when installing Stage 2 and confirm the prompts in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. The placement checks are complete in Blender. The player-driven Fortnite clears and release checks are pending.

## Campaign and relic tracker restart report

- **Completed** Applied the native Stage 1 reset and assignment sequence to the linked sigil and relic trackers. The first player resets the displays if a round starts empty. Later joins receive the team's current totals. The local device model reproduced stale completion on the previous code. Replay checks with the fix passed at 0/12 sigils and 0/26 relics, through both targets again, and for players returning mid-run. The campaign, finale, and projection checks passed. [Native Stage 1 tracker fix](https://github.com/HOMELANDAI/HOUSE-OF-TWELVE/commit/5c4b6cda3f5df5bcf08bcbb0bc43ba986dc1ea6a)
- **Next** Compile the current Verse in native UEFN and complete a player-driven Stage 1 solo clear and two-player reconnect test. When the full wing is linked, verify both HUD counters on a second live run after completing the first.
- **Overall completion** 10% of the Zodiac release roadmap. The linked tracker changes passed local replay checks. Player-driven Fortnite acceptance and verified publication are pending.

## Serpent Court controls report

- **Completed** Added Verse prompts for the Ophiuchus finale. Turn names the next mark, and sealing before sharing a relief reminds the player to send the remaining clue. Twelve local campaign runs passed the prompts, both solve orders, and cooperative finish. Blender verified nine controls before the sanctuary opens and the Finish Run approach after it opens. The door swing and return route checks passed.
- **Next** Build the latest Verse in UEFN and complete the player-driven Stage 1 solo clear and two-player reconnect test. When connecting the full wing, verify the Serpent Court prompts and sanctuary from the Fortnite player camera.
- **Overall completion** 10% of the Zodiac release roadmap. The finale interaction changes passed local checks. Live Fortnite acceptance and verified publication are pending.

## Stage 1 solo Fortnite playtest

- **Completed** Cleared Easy in both seal orders with one player in private Fortnite using the placed Codex and puzzle controls. Both pages arrived, the first seal kept the exits locked, and the second completed the two-sigil tracker. Walked through the Aries exit, across the shared landing, and through the Libra exit.
- **Recovery** Libra rejected a 0–3 weight split and accepted it after correction to 3–3. Striking Drum I after setting Tuesday cooled the forge and returned the wheel to Monday. Re-selecting Tuesday and striking Drum IV completed the Aries seal.
- **Round reset** Restarted on the same server and confirmed 0/2 sigils at spawn, the cold forge back on Monday, the Aries exit locked, and the weekday control waiting for its Codex page.
- **Native project** Reoriented both spawn pads toward their chamber approaches and walked in from each spawn. Moved Libra's status billboard below the beam and set the Aries forge light's reflection intensity to 35%. Set the eleven puzzle buttons to a 0.3-second reset delay. A fresh Fortnite run verified one step per weekday and weight input, the ignition cue, and the wrong-drum reset message. Compiled the reconnect guidance in UEFN 44.10.
- **Overall completion** 10% of the Zodiac release roadmap. Two-player acceptance, including a disconnect and rejoin before the pair is clear, is required before connecting Taurus and Scorpio.

## Standalone pair Tracker report

- **Completed** Applied the native Stage 1 Tracker reset sequence to the five later standalone pairs. Each fresh round resets its two-sigil Tracker. The first arrival handles the reset when a round starts empty, and returning players see the two-sigil total after a clear. Local checks passed for occupied and empty restarts, a departure during the door swing, both seal orders, and the linked campaign.
- **Next** Stage 1 Easy solo cleared both orders in native UEFN 44.10 and Fortnite. Run the two-player Stage 1 acceptance with a mid-pair reconnect before connecting Taurus and Scorpio. [Native solo playtest record](https://github.com/HOMELANDAI/HOUSE-OF-TWELVE/commit/682c97e903a18b7d50127361d285eecd4d2062e9)
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 Easy solo passed. Two-player Stage 1 acceptance remains the last step for the next milestone.

## Taurus and Scorpio control prompts report

- **Completed** Stage 2 now supplies all ten base Button prompts in Verse. The Vault names the next token action, and the Archive marks its record ready after the two witnesses. On Easy and Intermediate, sealing before sending the outgoing page leaves a clear reminder on the HUD and board. Local tests passed both early-seal orders, reconnects, restart, and Expert relay checks. Blender rechecked the player-height views of the Stage 2 controls and clues.
- **Next** Finish the two-player Stage 1 acceptance in native Fortnite, including both seal orders and a mid-pair reconnect. Then connect Taurus and Scorpio and verify their prompts from the Fortnite player camera.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 Easy solo passed in Fortnite. Two-player acceptance is still pending.

## Later Zodiac Codex feedback report

- **Completed** Stages 3 through 6 now name each outgoing page on the bridge Button. The receiving co-op player gets one alert while the page stays available on the board. A sealed room with a pending outgoing page directs the player back to its bridge. Thirty-two local Easy and Intermediate runs passed both play counts and seal orders. The full campaign and Expert relay regressions passed, and Blender rechecked the later control approaches.
- **Next** Complete the two-player Stage 1 clear and mid-pair reconnect in the native Fortnite session. Then connect Taurus and Scorpio and verify the bridge prompts and shared sigils as each later pair is installed.
- **Overall completion** 10% of the Zodiac release roadmap. The native Easy solo clear is recorded. Stage 1 co-op acceptance is pending.

## Later Zodiac apparatus prompts report

- **Completed** Added Verse prompts to the 29 apparatus controls in Stages 3 through 6. Selectors preview their next setting, and each room's controls show its completed state after sealing. Forty-eight local runs passed the complete cycles, both play modes, both seal orders, and round resets across all three difficulties. The campaign regression and Blender approach checks passed again.
- **Next** Finish Stage 1 co-op acceptance in the native Fortnite session, including a mid-pair reconnect. Then connect Taurus and Scorpio and verify the new prompts from the player camera as the later pairs are installed.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 Easy solo passed live. The two-player acceptance is still pending.

## Relic hunt and Projection Room report

- **Completed** Verse names all 26 pickups and labels the Projection Room entry and return controls. The projector Button previews the next still, and the board clears the previous title on a fresh round. Six local hunts passed across all three difficulties and both play modes, including the 26th-relic unlock, all six stills, late joins, and reset. Blender verified 81 player-height approaches to the pickups and projector controls.
- **Next** Complete the Stage 1 two-player Fortnite test with both seal orders and a mid-pair reconnect. Then connect Taurus and Scorpio. Verify the pickup prompts, reel sequence, and return to the foyer in the full-wing playtest.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 Easy solo passed in Fortnite. The next milestone requires live two-player acceptance.

## Stage 1 empty-round Tracker report

- **Completed** Fixed the standalone Stage 1 Tracker for rounds that start before a player arrives. The first arrival resets the previous clear to 0/2. Later joins keep the current total. Local tests passed with a returning or new first player, both seal orders, and a reconnect before and after the clear. Six full-wing replays passed locally. Blender rechecked the planned spawn, barrier, and portal routes.
- **Next** Compile the updated Verse in UEFN and run the private Stage 1 Fortnite co-op test. Record the retained Codex pages and first seal through each reconnect and the two-sigil award after the second seal. Connect Taurus and Scorpio once Stage 1 passes.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 Easy solo passed in Fortnite. The Tracker fix has local verification. Live two-player acceptance is pending.

## Taurus and Scorpio foyer art report

- **Completed** Built an original brass-and-slate astrolabe for the second foyer, inspired by the cover art's zodiac wheel. Twelve engraved signs surround the center, and gold and blue plaques guide players to Taurus and Scorpio. Blender verified both plaques from the arrival area, the wall fit, the FBX, and the existing clue sightlines.
- **Next** Compile the current Verse and finish the private Stage 1 two-player test. Install the astrolabe when connecting Taurus and Scorpio, then read both wing directions from the Fortnite player camera.
- **Overall completion** 10% of the Zodiac release roadmap. The foyer art is ready to import. Stage 1 Easy solo passed in Fortnite, and the next milestone requires live two-player acceptance.

## Native Taurus and Scorpio Easy build

- **Native project** Built the Vault of Offerings and Witness Archive from the Stage 2 room and puzzle designs. Imported the two-room shell with 36 authored collision hulls. Placed the two bridge senders, four Codex and status boards, eight lock controls, entrance and exit barriers, and a two-way portal between the Stage 1 landing and Stage 2 foyer.
- **Verse** Wired the placed devices by tag and linked both pairs to the Zodiac progression controller. The native two-pair build uses a four-sigil tracker and unlocks the Taurus and Scorpio entrances on the Aries–Libra clear. A fully configured six-pair campaign still uses its twelve-sigil tracker.
- **Private Fortnite test** A temporary test invoked the existing Aries and Libra controls to reach 2/4 sigils. Using regular movement and interactions, crossed the portal, exchanged the Stage 2 clues, sealed Scorpio with Moon then Tide, and sealed Taurus after returning the Crown and Bell. The tracker completed, both Stage 2 passages were traversable, and the return portal reached the Stage 1 landing. Removed the temporary test and compiled the regular build with both status boards updated on the second seal.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 2 has an Easy build in UEFN. The later difficulty fixtures and live co-op, including a reconnect, still need acceptance.

## Expert register and relay prompts report

- **Completed** Expert register Buttons show **Register sealed** after completion. In each wing, the relay prompt identifies how many registers remain and changes to **Send signal** when both seal. The player who seals the second register gets one cue to return to the bridge. Local tests covered all six pairs, both register orders, solo and co-op, a wrong mark, and a fresh round. Blender rechecked the control approaches across the wing.
- **Next** Compile the updated Verse in UEFN and complete the Easy Stage 1 co-op test with both solve orders and a mid-pair reconnect. Verify the new prompts from the Fortnite player camera when testing the Expert fixtures, including Taurus and Scorpio.
- **Overall completion** 10% of the Zodiac release roadmap. The linked Stage 2 Easy preview reached four sigils in private Fortnite. Live Stage 1 co-op acceptance is the next milestone.

## Intermediate record prompts report

- **Completed** All 24 Intermediate records show the next option on the selector, the current option on the confirmation Button, and **Record verified** on both after acceptance. Local tests cycled every option across the six pairs and checked wrong choices, drawer access, and round reset. The tagged two-pair preview reached 4/4 on Intermediate and Expert in local solo and co-op tests, including a Stage 2 reconnect. Blender rechecked the player approaches.
- **Next** Compile the update in UEFN and complete Stage 1 Easy co-op with both seal orders and a mid-pair reconnect. Then install both pairs' difficulty fixtures in the tagged preview and verify the labels, folios, and relays in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 Easy solo and the linked Stage 2 Easy preview have recorded Fortnite clears. Live Stage 1 co-op acceptance is pending.

## Gemini and Sagittarius preview integration

- **Completed** Added the third pair to the tagged UEFN preview. Gemini and Sagittarius unlock at 4/6 sigils, and both status boards confirm when the passages open at 6/6. The foyer console resumes at each installed pair and disables after the preview clears. Local solo and co-op runs passed all three difficulties, a Stage 3 reconnect, both preview lengths, and the full twelve-sigil campaign. Blender checked the Stage 2 and Stage 3 portal approaches.
- **Next** Build the current Verse in UEFN, complete Stage 1 co-op in both solve orders, and connect the Gemini and Sagittarius shell, barriers, and portals. Verify the six-sigil route and the Stage 3 reconnect from the Fortnite player camera.
- **Overall completion** 10% of the Zodiac release roadmap. The third-pair integration passed local tests. Live Stage 1 co-op remains the next milestone.

## Native Gemini and Sagittarius Easy build

- **Native project** Built Twin Lantern Hall and Archer’s Meridian from the Stage 3 designs. Imported 34 authored collision hulls and placed the six puzzle controls, two bridge senders, four boards, entrance and exit barriers, and the rifts between the Stage 2 landing and Stage 3 foyer.
- **Verse** Bound the Stage 3 devices by tag and connected their gates to the campaign progression controller. Clearing Taurus and Scorpio opens the Stage 3 entrances. The three-pair build tracks six sigils, and the six-pair configuration tracks twelve.
- **Private Fortnite test** Reached 0, 2, 4, and 6 sigils. A temporary playtest script invoked the existing locks and page exchanges, checked that premature Stage 3 seals kept the total at four, and prepared the Sagittarius sighting. The forward rift reached the Stage 3 foyer. The player activated the final seal in Fortnite, walked through the unlocked Sagittarius exit, and took the return rift to Stage 2. Corrected the shell’s FBX axis alignment, removed the test script, and compiled the regular build.
- **Overall completion** 10% of the Zodiac release roadmap. Higher difficulties and live co-op acceptance, including a reconnect, are pending.

## Tagged assembly through the Serpent Court

- **Completed** Extended tagged assembly to all six pairs and the Ophiuchus entrance. The controller opens the installed pairs in order, and the sixth pair requires the Court gate. Shorter builds stop at their own sigil target. Integrated the native Gemini and Sagittarius revision and verified its 17 tagged puzzle assignments. Local runs cleared the twelve chambers and finished Ophiuchus in solo and co-op on all three difficulties. Blender verified the later foyers, barriers, and portal approaches.
- **Next** Compile the current Verse in UEFN and complete both Stage 1 solve orders with two players and a reconnect. Then place the remaining paired rooms and the Court, wire the gate tags and receivers, and verify full-wing play from zero to twelve sigils in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. The full tagged build has local verification. The native record includes Stage 1 Easy solo and a script-assisted Stage 3 Easy clear to six sigils. Live Stage 1 co-op remains the next milestone.

## Puzzle device wiring for the final three pairs

- **Completed** Added 69 tagged puzzle references across Cancer and Capricorn, Leo and Aquarius, Virgo and Pisces, and the Serpent Court. The editor assignment sheet now checks 126 puzzle references against the placed device types. Local solo and co-op runs used the new tags to clear all six pairs and finish Ophiuchus on Easy, Intermediate, and Expert. Blender verified the gate and portal placements.
- **Next** Compile the updated Verse in the native UEFN project. Record both Stage 1 co-op solve orders and a reconnect, then assemble Cancer and Capricorn and verify the route from six to eight sigils in Fortnite. Use the same assignment sheet to place Leo through the Serpent Court in the following builds.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 co-op acceptance in Fortnite remains the next milestone.

## Tide Cistern feedback

- **Completed** Built a physical gauge pointer and a rising water surface for Cancer. Both follow the existing six gauge bands. Local tests covered all sixteen inlet and drain settings, wrong-wing input, a failed prop move, and round resets. Blender verified the two FBX imports, the gauge alignment, and the views from the player approaches.
- **Next** Compile the current build in UEFN and record both Stage 1 co-op solve orders and a reconnect. Assemble Cancer and Capricorn with the new cistern props, then verify the six-to-eight-sigil route and reset the filled basin in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. Live Stage 1 co-op acceptance remains the next milestone.

## Summit Winch feedback

- **Completed** Built a turning drum and rising load for Capricorn's accepted hoist. Local tests verified simultaneous movement, a refused-move recovery, and resets before and during travel. Blender checked both pivots, the full motion path, the player approach, and all 34 Stage 4 collision hulls.
- **Next** Compile in the native UEFN project and record both Stage 1 co-op solve orders and a reconnect. Assemble the updated Stage 4 room, then play Cancer and Capricorn from six to eight sigils in Fortnite. Verify the hoist and both lowered poses after a fresh round.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Sun Gallery optics feedback

- **Completed** Built the Sun Gallery's turning mirror and lens selection bracket. Local tests verified all sixteen settings, co-op wing restrictions and reconnects, failed movement, and fresh rounds. Blender verified the exported props, their placement, and sightlines to all six lens clues. The full solo and co-op campaign still passed locally on all three difficulties.
- **Next** Compile in UEFN and record both Stage 1 co-op solve orders and a reconnect. Assemble the next two pairs and play from six through ten sigils in Fortnite, checking the new apparatus feedback and round resets.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Windwell feedback

- **Completed** Built the Windwell's three-tier vent shutter, route trace, and primed water effect. Local tests covered all sixteen settings, co-op wing restrictions, reconnects, and round resets. Blender verified which gills open at each tier, the flume clue sightlines, and the flow's fit between the hood and pool. The full wing still passed local solo and co-op runs on all three difficulties.
- **Next** Compile in UEFN and run both Stage 1 co-op solve orders and a reconnect. Assemble Stages 4 and 5, verify the route from six to ten sigils, then confirm the Windwell resets from its primed state in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Twin Current feedback

- **Completed** Mounted independent turning silver and bronze fish and added the joined-pool ribbons. Local tests covered all sixteen heading combinations, role checks, rejected movement, a co-op reconnect, and restarts. Blender confirmed the sixteen poses, the center medallion's clearance, the ribbons' visibility, and all 37 Stage 6 collision hulls. The linked wing still passed local solo and co-op runs on all three difficulties.
- **Next** Compile in native UEFN and record both Stage 1 co-op solve orders and a reconnect. Assemble and play the later pairs in Fortnite. Verify the Stage 6 reset and the Ophiuchus threshold opening at twelve sigils.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Herbarium apparatus feedback

- **Completed** Built three sliding archive drawers from one shared mesh and a brass marker for the chosen specimen. In the prototype Herbarium, only the selected drawer opens. Sealing the archive closes the drawers and retains the specimen marker. Local checks covered sixteen settings, wrong-wing inputs, co-op reconnect, and restart. Blender checked the moving parts and clue sightlines and verified all 38 existing Stage 6 device transforms and 37 collision hulls. Local solo and co-op runs reached the finale on all three difficulties.
- **Next** Compile the current Verse in native UEFN and record both Stage 1 co-op solve orders and a reconnect. Assemble Stages 4 through 6, verify the Herbarium and Twin Current feedback in Fortnite, and reach the Ophiuchus threshold at twelve sigils.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Serpent Court alignment and reveal

- **Completed** Built moving serpent pointers for the two prototype finale locks and wired the sanctuary spotlight to the door and round state. Blender verified all sixteen combinations from both console approaches. Local tests held the light until both doors finished opening, restored the starting marks and darkness on restart, and completed the finale in solo and co-op on all three difficulties.
- **Next** Compile the current Verse in UEFN and verify both Stage 1 co-op solve orders and a reconnect in Fortnite. In the linked build, verify the Serpent Court at twelve sigils, including both seals, the spotlight reset, and the cooperative Finish Run.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Stage 1 co-op acceptance capture

- **Completed** Added an optional Stage 1 log for seals, wing assignments, rejected inputs, and the shared sigil count. Local tests exercised both solve orders, the tagged campaign tracker, mid-pair and post-clear reconnects, and an initially empty round. The private import kits include a log checker for those four acceptance checks.
- **Next** Compile in UEFN and record a private two-player Easy session in Fortnite. Capture both seal orders, the disconnects and rejoins, and both players' HUD and exits. Check the reconnect after a clear and an initially empty round.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Campaign portal signs

- **Completed** Built twelve destination signs and floor inlays for the onward and return rifts, including the Serpent Court. Blender checked the lettering from two viewpoints per sign, walking access on all three difficulty layouts, and each FBX pivot. The import kit includes all twelve room-relative placements.
- **Next** Compile the current build in UEFN and record both Stage 1 co-op solve orders and a reconnect. In the linked build, mount the signs and check their visibility beside the Fortnite rift effects. Follow the return route from the Serpent Court to Stage 1 during the relic run.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Foyer sigil display

- **Completed** Built six prototype inlays for the first foyer's zodiac wheel. Each paired clear lights its Day and Night signs. Local solo and co-op tests matched the shared Tracker through all six pairs, including the first seal, reconnects, and a fresh round. Blender checked the six FBX pivots and the sightlines from both spawn positions.
- **Next** Build the current Verse in UEFN and verify both Stage 1 co-op solve orders and a mid-pair reconnect in Fortnite. In the linked campaign, compare the wheel with the Tracker on a fresh round, after a clear, and after a return to the foyer.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## UEFN world placement sheets

- **Completed** Converted 666 landmarks, 680 Verse assignments, and 372 lighting rows across all eight zones into UEFN world coordinates using the provisional island layout. Added an exporter for measured shell origins and import axes. Blender verified the transforms, including rotated and reflected imports, and the 607 positioned assignments matched their landmarks or lights.
- **Next** Compile the current build in UEFN and verify both Stage 1 co-op seal orders and a mid-pair reconnect in Fortnite. Use the placement sheets to fit the later rooms after verifying the axes and pivots in the editor.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Tagged campaign setup checks

- **Completed** Fixed duplicate entrance and shared Tracker tags in the linked Verse controller. Every Barrier with a duplicate entrance tag stays closed, and the editor log identifies the tag to correct. Local tests covered the first pair, a later pair, the Court entrance, and the shared Tracker. Each corrected setup returned to a twelve-sigil run.
- **Next** Build the current Verse in UEFN and play both Stage 1 co-op solve orders with a mid-pair reconnect in Fortnite. In the full linked build, verify the twelve-sigil target and use the Output Log to diagnose a setup error.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Full-wing playtest traces

- **Completed** Added optional Verse logging for difficulty choice, all six paired clears, shared sigils, player arrivals and departures, and the Ophiuchus finish request. The private log checker recognized all six simulated difficulty and party combinations and rejected incomplete or inconsistent traces.
- **Next** Compile the current Verse in UEFN and verify both Stage 1 co-op solve orders and a mid-pair reconnect in Fortnite. Use the campaign trace and Fortnite victory capture for each later full-wing run.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Native Verse installation kit

- **Completed** Added a Verse installer to both UEFN import kits. It previews changes, backs up existing project sources before replacement, and verifies the installed bytes. Local project fixtures covered all 28 files, repeated imports, duplicate source detection, and rollback on a write failure.
- **Next** Apply the verified Verse kit to the native `HouseOfTwelve` project, build Verse in UEFN, and verify both Stage 1 co-op solve orders and a mid-pair reconnect in Fortnite.
- **Overall completion** 10% of the Zodiac release roadmap. Stage 1 live co-op acceptance remains the next milestone.

## Native Cancer and Capricorn Easy build

- **Native project** Installed the Tide Cistern and Summit Winch with 37 authored collision hulls, two bridge senders, four boards, nine apparatus controls, paired barriers, and a two-way rift to the third pair. Four pairs now load in sequence and share an eight-sigil tracker.
- **Private Fortnite test** A temporary driver exercised the earlier locks and page exchanges. The player crossed the Stage 3 rift at 6/8, operated Capricorn’s Hoist control to earn the final pair of sigils, walked through the unlocked exit, and used the return rift. Cancer’s Silver inlet and level-II solution used the existing lock controls. The Cistern and Summit Winch were captured in Fortnite.
- **Native compile fix** Moved the two playtest logger instances into their Verse devices. The updated source compiles in UEFN and retains the existing optional trace format.

## Stage 1 art and interaction acceptance

- **Cold Forge** Installed the seven-day calendar, working pointer, and four numbered drums. In Fortnite, a weekday input moved the pointer to Tuesday, the forge lit when Tuesday was confirmed, and the wrong drum extinguished it and returned the pointer to Monday. A subsequent correct input resolved the forge. Player-camera captures show the lit and reset states.
- **Hall of Scales** Installed the tilting copper beam and level-hanging pans. The player-camera capture shows the lower left pan at three weights against an empty right pan. Both pans returned to the same height at three weights each. The retest verified the readable weight board, the paired doors opening after both seals, the two-sigil award, and walking through the Libra passage. The art test used a temporary driver for puzzle setup and timing.
- **Overall completion** 18% of the Zodiac release roadmap. Session 3 earns eight points for the installed art and verified live feedback. Live two-player acceptance and a mid-pair reconnect are pending. The fourth pair’s remaining difficulty paths also need live verification.

## Native Leo and Aquarius Easy build

- **Native project** Installed the Sun Gallery and Windwell with 34 authored collision hulls, six puzzle controls, two Codex senders, four boards, paired barriers, and a two-way rift to Cancer and Capricorn. The shared Easy preview now tracks ten sigils across five pairs.
- **Private Fortnite test** A temporary driver exercised the earlier locks and page exchanges and confirmed that premature seals kept the tally at eight. The player crossed into the fifth pair, used the Windwell's Prime button to earn the last two sigils, walked through the Windwell exit, and took the return rift to the fourth pair.
- **Apparatus** The live test confirmed that the mirror turns, the lens bracket slides 132 cm to the Amber position, the vent shutter rises 42 cm to High, and the flume trace shifts 124 cm to the side channel. The first run caught a missing assignment for the primed water prop. The retest confirmed the water display was hidden before priming and visible afterward.
- **Project state** Removed the temporary test driver, verified all 28 installed Verse files against the repository, and compiled the regular build in UEFN. A fresh Fortnite round started at 0/10.
- **Overall completion** 18% of the Zodiac release roadmap. Session 8 points require both live play modes and all three difficulty paths.

## Zodiac estate exterior and enclosure

- **Completed** Built a limestone observatory with a lit zodiac clock, Day and Night banners, eight covered galleries, gardens, and a landscaped approach. The asset kit covers all six pairs, the Serpent Court, and the projection room. The roofed arrival court has two spawn points and an entrance rift into the Stage 1 foyer. Blender checked both spawn approaches, all eight room enclosures, and exterior clearance on the planned layout.
- **Next** Fit the estate to the existing UEFN island and test the entry rift, roof, and walls in Fortnite. Verify both Stage 1 co-op solve orders and a mid-pair reconnect. Extend the five-pair native preview with Virgo and Pisces, then verify the twelve-sigil route to the Serpent Court.
- **Overall completion** 18% of the Zodiac release roadmap. The estate has Blender verification. The release candidate requires native verification of the enclosure and full-wing playtests.

## Virgo, Pisces, and Serpent Court integration

- **Completed** Prepared the import package for extending the native ten-sigil build through the sixth pair and the Serpent Court. The package includes both difficulty overlays, the moving apparatuses and sanctuary doors, assignments for 32 tags, and the four rift routes between Stage 5, Stage 6, and the Court. Blender checked both chamber approaches, the paired exits, and the Court return. Local campaign replays reached twelve sigils and recorded one finish request in each of the six difficulty and party combinations.
- **Next** Install the sixth pair and the Court in UEFN. In Fortnite, verify the `10/12` entry, the second seal opening the outer threshold at `12/12`, the return rift, both sanctuary seals, and the cooperative victory. Fit and test the estate and finish Stage 1 co-op acceptance before recording the six full-wing playtests.
- **Overall completion** 18% of the Zodiac release roadmap. The existing native preview covers five pairs. The sixth pair and finale have local verification and are ready for native integration.

## Native Virgo, Pisces, and the observatory

- **Native project** Installed the Herbarium and Twin Current with 42 authored collision hulls, eight apparatus controls, four clues and status boards, moving archive drawers, a specimen frame, rotating fish, and a joined-current display. The two-way rift links the sixth pair to Leo and Aquarius. The shared Easy Tracker now awards twelve sigils across six pairs and opens the Serpent Court threshold on the landing.
- **Observatory** Fitted a common roof and ceiling over all twelve chambers. The exterior continues through a two-tower façade with a zodiac clock, a stone forecourt, and an alpine landscape with spruces. The two spawn pads sit under the covered arrival pavilion. A two-way rift links the forecourt and the Zodiac foyer. The exterior and pavilion use 19 authored collision hulls.
- **Private Fortnite test** A temporary test driver ran the preceding locks and set up the sixth pair. The player took the rift from the foyer into the forecourt and back, crossed into the sixth pair at 10/12, operated Join Currents to reach 12/12, and walked through the Pisces exit and into the unlocked Serpent Court threshold. The return rift brought the player back to the Leo and Aquarius landing. The retest measured 28 cm of drawer travel and confirmed the two fish turned to opposite headings.
- **Project state** Removed the temporary test driver, verified all 28 native Verse files against the repository, and compiled the regular build in UEFN. A fresh Fortnite round started at 0/12 under the pavilion, and the player followed the forecourt rift into the enclosed foyer.
- **Overall completion** 18% of the Zodiac release roadmap. Session 9 requires both live play modes and all three difficulty paths. The native Ophiuchus finale and relic projection room are still pending.

## Estate calibration and endgame integration

- **Completed** The import kit now calibrates the reference estate and arrival devices from the Stage 1 transform. It compares all eight room pivots against the verified footprint and regenerates the finale rift endpoints from measured room placements. Blender checks covered translated, rotated, and reflected layouts. A focused upgrade for the native twelve-sigil build carries the Serpent Court, all 26 relics, and the Projection Room with its six reels.
- **Next** Wire the Serpent Court beyond the native threshold and add the optional collection and Projection Room. In Fortnite, verify the victory at zero relics and the Projection Room unlock at 26. Complete Stage 1 co-op reconnect acceptance, enclosure checks, and all three live difficulty paths for each play mode.
- **Overall completion** 18% of the Zodiac release roadmap. The recorded native build reached twelve sigils on Easy. The live Court ending, relic hunt, and release playtests still need verification.

## Relic pickup binding validation

- **Completed** Reproduced a setup where two relic slots shared one Button and a single press collected both. The controller now checks pickup and prop locations before enabling the hunt. The local regression rejected the duplicate setup and counted one find per press after correction. The six solo and co-op relic hunts and the full-wing replay checks passed with the fix.
- **Next** Compile the updated source in the native island. Verify the separate Court victory, the full 26-relic hunt and Projection Room, and Stage 1 co-op reconnect in Fortnite.
- **Overall completion** 18% of the Zodiac release roadmap. The pickup fix has local verification and awaits a native Verse build and playtest.

## Stage 1 co-op log verification

- **Completed** The Stage 1 evidence reader accepts separate Fortnite playtest log exports and checks each round within its own file. The local regression verified both seal orders, post-clear reconnect, and delayed arrival across separate exports. It also confirmed that a wrong input during a solo window cannot satisfy co-op recovery.
- **Next** Record both Stage 1 seal orders and reconnects in native Fortnite. Save each complete round, verify the report alongside footage of both HUDs and exits, and continue the Serpent Court and Projection Room checks on the same build.
- **Overall completion** 18% of the Zodiac release roadmap. Stage 1 still needs the live two-player evidence.

## Serpent Court and Projection Room audio

- **Completed** Authored two original sound effects for the sanctuary release and projector advance. The import kit maps them to the existing sanctuary Trigger and Next Reel Button. Local checks verified the audio files, the Court's one-time release event, and reel access after all 26 relics are collected.
- **Next** Bind both Audio Players in UEFN. Verify the sanctuary cue after the second seal, the reel cue at each advance, and the mix from both players' positions in Fortnite. Record the Court victory, the Projection Room unlock, and Stage 1 co-op acceptance in the native build.
- **Overall completion** 18% of the Zodiac release roadmap. The cues are ready to import. Their timing and mix still need the native playtest.

## Creator Portal release preparation

- **Completed** Drafted the Fortnite listing and loading-screen instructions. Created a transparent island logo in Blender using the cover art's gold lettering and Zodiac dial. Prepared the landscape and portrait capture requirements for the covered arrival court and Zodiac foyer.
- **Next** Verify the Serpent Court victory, the 26-relic route, Stage 1 co-op, and the estate enclosure in Fortnite. Capture listing media from the private release candidate after its full-wing playtests, then submit the validated build through Creator Portal.
- **Overall completion** 18% of the Zodiac release roadmap. The listing and logo are prepared. Release points require the native playtests, validation, and published-island verification.

## Full-wing playtest party verification

- **Completed** Corrected the campaign log checker so a co-op run starts with two players. Both must be present at each paired clear and the finish request. The six local difficulty and party replays passed, including mid-run reconnects. In each difficulty, the checker rejected a solo start where a partner joined before the first clear.
- **Next** Record the six native Fortnite runs with the intended party present when choosing Begin. Save each trace with the victory screen and the live observations for the estate, the Court, and the Projection Room.
- **Overall completion** 18% of the Zodiac release roadmap. The full-wing checks still require the native Fortnite sessions.

## Paired-gate sound effects

- **Completed** Created five original gate-release sounds for the pairs from Taurus and Scorpio through Virgo and Pisces. The import guide maps each sound to its pair's existing clear Trigger. In local solo and co-op replays across all three difficulties, each Trigger fired once after both exit barriers released. Reference measurements placed both seal controls within the intended sound range for each pair.
- **Next** Bind the Audio Players in UEFN and check audibility and timing from both wings during the live Fortnite runs. Continue the native enclosure, Serpent Court, and Projection Room checks before release validation.
- **Overall completion** 18% of the Zodiac release roadmap. The audio is ready to import. The native playtests and publication checks are pending.

## Serpent Court geometry fitted to the native island

- **Completed** Built the roofed Day and Night relief stations and the enclosed sanctuary beyond the existing Ophiuchus threshold. The fitted assets include the relief and dial stations, two alignment pointers, two hinged door leaves, and a connecting passage through the rear wall. The import script places the controls, clues, lights, and return rift. Installed the tracked relic-controller source update in the local UEFN project.
- **Verified in Blender** Checked 20 Court collision hulls together with the revised Stage 6 and observatory shells. The covered routes to both relief stations, the sanctuary, and the return rift passed. Both return-rift endpoints sit on the Court side of the twelve-sigil barrier.
- **Next** Import the fitted assets in the native editor, bind the sanctuary props and End Game device, and test the two seals and victory in Fortnite. Then install and test the optional relic hunt and projection room.
- **Overall completion** 18% of the Zodiac release roadmap. The geometry is ready for native integration. The Court victory and Projection Room still require live verification.

## Fitted Court placement export

- **Completed** Synced the fitted Court revision and added support for individually measured landmarks in the private placement exporter. The return-rift and Serpent Frame positions can follow the fitted Windows layout through the placement, binding, and finale sheets. Synthetic placement checks passed for both return endpoints and both relic actors. The existing reference layout, estate, and lighting exports passed again.
- **Next** Record the placed return-rift and relic actors in the fitted UEFN project. Import the remaining Court and Projection Room assets, verify the two seals and victory, and complete the live co-op and full-wing checks.
- **Overall completion** 18% of the Zodiac release roadmap. Native compilation and live acceptance remain the next milestones.

## Expert and Intermediate clue checks

- **Completed** Derived the sequences on all 24 Expert register panels and matched them to the Verse validators. Checked that all 16 engraved Intermediate records in Stages 3 through 6 supply the choices their validators expect. All six local campaign replays passed across Easy, Intermediate, and Expert in solo and co-op.
- **Next** Read the installed panels from a controller in Fortnite and verify their reach, the bridge exchanges, and the full-wing solves. Continue the native Serpent Court, relic, and enclosure checks on the fitted island.
- **Overall completion** 18% of the Zodiac release roadmap. The clue audit covers the authored content. Live Fortnite acceptance is still pending.

## Paired gate and sanctuary motion recovery

- **Completed** Updated the shared Verse gate routine to try the final open transform when an animated swing fails. A refused placement hides the affected leaf so the passage can release. Local tests covered both recoveries, a partner leaving during the move, a round restart, and one reveal or clear per solve. All six local full-campaign replays passed.
- **Next** Compile the gate update with the fitted Court in UEFN. Verify paired-gate and sanctuary opening, round reset, Stage 1 co-op, and the full finale in Fortnite.
- **Overall completion** 18% of the Zodiac release roadmap. The gate update has local verification and awaits the native compile and playtest.

## Native Serpent Court and live campaign progression

- **Completed** Installed the roofed Serpent Court as an extension of the observatory estate. The enclosed entrance, Day and Night relief stations, and sanctuary have fitted collision. Both return rifts are beyond the twelve-sigil barrier. The two dials turn their alignment pointers, two hinged doors guard the sanctuary, and the finish pedestal uses the island's End Game device. Lowered the clue boards to player height and verified the higher-contrast text in Fortnite.
- **Verified in private Fortnite** An instrumented Easy run started at zero, accepted each pair in order, and rejected early and duplicate clears. The shared count advanced by two per pair. The entrance stayed closed at ten and the player walked through both arches at twelve. The test exchanged both reliefs and rejected a wrong alignment. The first seal held the sanctuary closed. The player used the second seal, watched both doors swing open, entered the sanctuary, and used the pedestal to end the match. A second launch reset the sigils and sanctuary. The production controller was restored after testing.
- **Next** Complete an unaided Easy run, including the two-player check. Install the 26 relic placements and verify that collecting them opens the projection room independently of finishing the Court.
- **Overall completion** 24% of the Zodiac release roadmap. Live progression earns the remaining six points for Session 4. Session 11 also requires the live relic and projection-room check.

## Relic collection and Projection Room integration

- **Completed** Prepared a private collection upgrade for the installed Serpent Court. It has all 26 relics, the Projection Room and six original reels, and the placement and binding sheets for both rifts. The projector now reports missing or invalid reels and keeps the collection and room access available. Local checks covered an invalid frame, a shared frame, all six solo and co-op collection runs, and a Court finish with zero relics.
- **Next** Install the collection upgrade on the native twelve-sigil build. In Fortnite, verify the cabinet stays locked at 25, opens at 26, and leads to six distinct reels and an enclosed return route. Complete the unaided solo and co-op runs on the same build.
- **Overall completion** 24% of the Zodiac release roadmap. The Court victory and ordered progression have live evidence. The relic reward still needs the Fortnite playtest.

## Foyer cabinet and final relic clue

- **Completed** Added a clue to the shared cabinet at 25 of 26 relics. It names the missing relic's pair, the Stage 3 landing, or the Serpent Court. Refined the display with a brass frame and a slate backing. Local checks covered each of the 26 possible final finds, the unlock at 26, and the reset between rounds.
- **Next** Install the refreshed collection kit and build Verse in UEFN. Check the cabinet from both sides of the foyer approach, follow its clue through the return rifts, and verify the entry and all six reels in Fortnite. Complete the Stage 1 co-op reconnect test and the unaided full-wing runs.
- **Overall completion** 24% of the Zodiac release roadmap. Session 11 points depend on the live collection and Projection Room checks.

## Native relic hunt and Projection Room

UEFN revision `21378f0b716d09937cc213a77ff28b90841944a92afac18a7cf96d1a557a15ea` was checked in after ending the private Fortnite session. Before the production compile, all 28 native Verse files matched GitHub `main` at `6afb207d0af63f6773ea956b04eb06f633f424c4`.

- **Completed** Fitted the original collection kit to the live UEFN island. Installed 26 original relics with separate pickup Buttons, the shared tracker, and the foyer cabinet. The enclosed screening room has six original reels, its lighting rig, an advance cue, and receive-only teleporters for the trip from the cabinet and back to the foyer. The Serpent Frame sits between the two Day-side Court stations where it can be reached without blocking the dial.
- **Verified in private Fortnite** A script-assisted Easy run rejected an early Court pickup and a duplicate award. At 25/26 the cabinet was locked and its clue named the Serpent Court. The player collected the Serpent Frame with the live Button and entered through the cabinet at 26/26 before using either sanctuary seal. The projector cycled all six reels and wrapped to the first. The test fixture used the return controller and verified that it landed inside the foyer. The temporary test code was removed after the run.
- **Next** Run the full Easy route unaided in Fortnite, verify the co-op and reconnect cases with a second player, and exercise the other difficulty paths. Check the return Button during ordinary play.
- **Overall completion** 30% of the Zodiac release roadmap. The separate native Court victory and relic unlock satisfy the six Session 11 points.

## Projection Room solo and co-op verification

- **Completed** Added optional playtest logs for the cabinet and Return to Foyer buttons, both receivers, and each reel advance. The log matches a button press to the same player's arrival. Local checks covered a full reel cycle and a player continuing to watch after their partner returned to the foyer. The update uses the installed devices.
- **Verified in private Fortnite** The staged solo run started with the cabinet locked at 25/26. The player used the actual Serpent Frame pickup and cabinet button to enter at 26/26. A Next Reel press could be reported twice, including on consecutive simulation updates. The projector now ignores repeat events from the same player for 0.1 seconds. Six separate presses advanced through reels 2, 3, 4, 5, 6, and 1 in order. The physical Return to Foyer button landed the same player inside the foyer with all 26 relics. The temporary staging code was removed and the production Verse compiled in UEFN.
- **Next** Complete a full unaided Easy run in Fortnite. Then repeat with two players, check that each can return independently, and verify the co-op reconnect.
- **Overall completion** 30% of the Zodiac release roadmap. The unaided runs and release validation still need native evidence.

## Co-op reconnect guidance

- **Completed** Added a HUD cue for a returning player that names the active chambers and directs them to **Resume the run** in the first foyer. After a partner leaves beyond Stage 1, the remaining player gets a reminder that they can work both wings. Local checks retained the Stage 4 pages, sealed apparatus, and six sigils through a rejoin. They also covered solo returns through the Serpent Court and a completed short preview.
- **Next** Compile the updated campaign controller in UEFN. Complete the unaided Easy solo route, then test both Day and Night disconnects in Fortnite. Check the HUD cues, have the returning player use Resume, and complete the interrupted pair together.
- **Overall completion** 30% of the Zodiac release roadmap. Co-op reconnect and full-wing acceptance still require live verification.

## Projection Room return to the Serpent Court

- **Completed** Connected the Projection Room's foyer receiver to the campaign's Resume guidance. The arriving player sees where to continue after the return completes. Local solo and co-op runs went through the foyer and back to the Court with 26 relics, twelve sigils, and the first seal intact, then finished the finale. The playtest checker can also verify a co-op departure and return at a specified sigil checkpoint.
- **Next** Compile the update in UEFN and play the full Easy route unaided. From the Projection Room, verify the Return to Foyer landing, the personal cue, and Resume back to the Court. Repeat the trip in co-op and test a Stage 4 reconnect.
- **Overall completion** 30% of the Zodiac release roadmap. The new return guidance and full-wing playtests still need live verification.

## Native foyer Resume console

- **Completed** Installed the brass-and-blue Resume console opposite the Projection Room cabinet in the first foyer. The screen names the active destination after a pair clears. The native island has a personal HUD guide and six separate receive-only rifts, with the final one in the Serpent Court’s central aisle. The campaign keeps using manually assigned Resume devices in projects that already have them.
- **Verified** Checked floor and headroom at all six arrivals and at the console approach in UEFN. In a staged solo Fortnite session, the physical Return to Foyer button showed the Serpent Court directions. The physical Resume button landed inside the Court with all 26 relics, twelve sigils, both reliefs, the first seal, and the Tail alignment intact. The player used the second seal, opened the sanctuary, and activated Finish Run. The temporary setup was removed and the compiled production island was checked in as UEFN revision 176.
- **Next** Complete a full unaided Easy route and verify both mid-pair reconnect cases with a second Fortnite player. Check that each player can leave the Projection Room independently and pick up the active pair from the foyer.
- **Overall completion** 30% of the Zodiac release roadmap. The full unaided and two-player runs still need native evidence.

## Later editions

The handoff preserves Twelve Lunar Seals, Twelve Keys of Alchemy, The Great Race, Twelve Lost Dispatches, the Tarot Wing, the Elements Wing, the Pantheon Wing, and the Thirteenth Floor as later work. Each edition can use its own room structure and mechanics.
