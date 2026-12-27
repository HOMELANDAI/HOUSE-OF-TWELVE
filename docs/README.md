# The House of Twelve

An eerie escape-room adventure by **HomelandAI**. Twelve strangers awaken in a house that knows when they were born. Each Zodiac chamber turns a sign's fictional blind spot into a lock. Players study the room, interpret its lore, and help a teammate act on a clue they could never find alone.

The first Fortnite release follows the **Zodiac Wing** in Unreal Editor for Fortnite (UEFN). See the [release roadmap](../ROADMAP.md) for the build sessions, acceptance checks, and current completion percentage.

## Design provenance

The Draft 3 brief and Codex handoff establish the six Day and Night pairs, the split Codex, the three-teammate solo structure, and the three difficulty paths. They recover the Cold Forge's Tuesday and Emperor IV solution, name Libra's Hall of Scales, and specify twelve sigils, the Ophiuchus door, and 26 relics that unlock a projection room.

The implemented Hall of Scales solution, the detailed designs for the ten later Zodiac chambers, the three teammate abilities, the Serpent Court puzzle, and the two extra relic locations are provisional development work. The cover art guides the visual treatment. The original floor plan, complete lock chains, and earlier Cold Forge build remain source-recovery items. The repository history records the start of this Fortnite implementation. [Framework commit](https://github.com/HOMELANDAI/HOUSE-OF-TWELVE/commit/683a004) · [First Stage 1 Verse commit](https://github.com/HOMELANDAI/HOUSE-OF-TWELVE/commit/4617bab)

## Zodiac Wing

| Stage | Day Wing | Night Wing |
| --- | --- | --- |
| 1 | Aries · The Cold Forge | Libra · The Hall of Scales |
| 2 | Taurus | Scorpio |
| 3 | Gemini · Twin Lantern Hall | Sagittarius · Archer's Meridian |
| 4 | Cancer · The Tide Cistern | Capricorn · The Summit Winch |
| 5 | Leo · The Sun Gallery | Aquarius · The Windwell |
| 6 | Virgo · The Herbarium | Pisces · The Twin Current |

- **Co-op** assigns one player to each wing. Both hold pages from the Codex that help solve the opposite room. The bridge carries the missing evidence or puzzle piece across the hall.
- **Solo** lets one player switch between a Reader for evidence, a Mechanist for apparatus settings, and a Keeper for final seals. These are provisional abilities based on the handoff's three-teammate rule.
- **Progression** waits for both locks in a pair. The two exits open together and grant two sigils. Twelve sigils open the Ophiuchus door into the Serpent Court.
- **Relics** form an optional collection leading to the projection room. The hunt runs alongside the main progression.

## Puzzle framework

Gather evidence, interpret the lore, coordinate, then resolve the lock. Every room has a readable objective, purposeful clues, apparatus that responds to input, and feedback that makes a mistake recoverable. A room's intended answer remains consistent across difficulty levels.

| Difficulty | Puzzle structure | Evidence |
| --- | --- | --- |
| Easy | Three steps | Codex available |
| Intermediate | Six steps across two threads | Hidden pages and one decoy |
| Expert | Nine steps across three threads plus a meta-lock | Environmental evidence and three decoys |

The Day Wing draws from warm gold and iron. The Night Wing uses blue stone, moonlight, and copper. A successful action should be legible in the room itself through changes to the machinery, lighting, or sound.

## Fortnite implementation

Verse owns the stage state, including each wing's role, received clues, and solved locks. A stage validates both chambers before reporting completion. The Zodiac progression controller accepts each pair in order, grants two shared sigils per accepted clear, and opens both entrances to the next pair. The sixth clear opens the Ophiuchus entrance. UEFN devices present this state through the Codex boards, props, audio, and barriers.

The campaign foyer supports Easy, Intermediate, and Expert when their devices are installed. The party locks its choice for the round, and Verse enables the matching overlay props and their collision before the first pair opens. The native Easy island includes all six pairs. A script-assisted private Fortnite playtest verified the ordered sigil ledger through twelve, after which the player entered the Court and used the finish pedestal. The full six-pair campaign has reached the Ophiuchus threshold in local solo and two-player simulations on all three difficulties. [Campaign Verse source](../uefn/Verse/house_of_twelve_zodiac_progression.verse)

The solo teammate stations share one active role across the campaign. Changing role preserves puzzle progress. The progression controller assigns the Day and Night wings across all twelve chambers and the Serpent Court. When one player leaves, the other keeps their wing and can switch teammates to work both sides. A returning player fills the vacant wing and receives the current sigil count. [Campaign controller](../uefn/Verse/house_of_twelve_zodiac_progression.verse) · [Teammate controller](../uefn/Verse/zodiac_solo_team.verse)

The Cold Forge calendar pointer follows the selected weekday and returns to Monday on a forge reset. Its model and the numbered drum meshes are in the private UEFN import kit.

The Stage 1 rule plates are a presentation prototype. The Cold Forge plate tells players when to light the forge and which figure to strike for. The other wing's page supplies the recovered lore connecting Mars to Tuesday and the Emperor to IV. Libra's prototype plate defines an equal split, and the page supplies the six copper weights. [Stage 1 Verse source](../uefn/Verse/house_of_twelve_stage_one.verse)

On Intermediate, verifying both records opens that wing's Codex drawer. The tray and folio move together, then the assigned player can collect the folio and send the page at the bridge. The drawer meshes and device placements are in the import kit.

On Expert, the players authenticate two engraved records per chamber and send signals across the bridge. The four registers use Sun, Moon, and Star marks. Three decoys in each wing can be ruled out from their punch marks. The two signals open the apparatus controls and supply the same answers used in the other modes. [Expert bridge source](../uefn/Verse/zodiac_expert_registers.verse)

When both Stage 1 rooms are solved, the Aries and Libra doors swing toward the shared landing. The paired barriers release and the two sigils are awarded after the leaves finish opening. The native island also has the seven-day calendar and the moving copper balance, which follow the live puzzle state.

Stage 2 pairs Taurus's Vault of Offerings and Scorpio's Witness Archive. Each wing holds a clue for its partner. On Intermediate, players verify two records to recover a folio before exchanging pages. The campaign carries the Day and Night assignments across pairs. [Stage 2 Verse source](../uefn/Verse/house_of_twelve_stage_two.verse)

Taurus–Scorpio Expert uses a bell ledger, gate entries, crate weights, and a threshold rule. The first register on each side gives the order for the second. When both relays are sent, the paired apparatuses accept the same token and witness solutions used in the other modes. [Stage 2 Expert source](../uefn/Verse/stage_two_expert_evidence.verse)

Stage 3 pairs the Twin Lantern Hall with the Archer's Meridian. Gemini uses the twin legend and an incoming watch rule to set two lanterns. Sagittarius uses the Archer's chart and an incoming sighting rule to set the meridian. On Intermediate, each wing checks two engraved records, spots a broken-seal decoy, and recovers a hidden folio before it can send its page. Linked Easy and Intermediate tests reach six sigils when both chambers clear. [Stage 3 controller](../uefn/Verse/house_of_twelve_stage_three.verse) · [Intermediate evidence source](../uefn/Verse/stage_three_codex_records.verse)

Stage 3 Expert uses four wall references for orbital directions, the sight rail, the lantern window, and the twins' watch. Players match each reference to its register, reject three decoys per wing, and commit both bridge signals to unlock the two apparatuses. [Stage 3 Expert source](../uefn/Verse/stage_three_expert_evidence.verse)

Stage 4 pairs Cancer's Tide Cistern with Capricorn's Summit Winch. The cistern gauges the difference between the selected inlet and drain. The winch combines a counterweight and an anchored climbing path. The split Codex gives each side the rule for its apparatus. On Intermediate, the Rigging Warrant, Hook Survey, Inlet Charter, and High Water Roll lead to the two hidden folios. Local campaign checks reach eight sigils on both difficulties. [Stage 4 controller](../uefn/Verse/house_of_twelve_stage_four.verse) · [Intermediate evidence source](../uefn/Verse/stage_four_codex_records.verse)

Stage 4 Expert uses engraved anchor positions, lever states, hauling rules, and fill rules. Matching the four wall references to their registers rules out three decoys in each wing. Both signals are required before the cistern and winch will respond. [Stage 4 Expert source](../uefn/Verse/stage_four_expert_evidence.verse)

Stage 5 pairs Leo's Sun Gallery with Aquarius's Windwell. Leo uses a shadow chart and three lens samples to focus the lion seal. Aquarius uses an elemental vent chart and a flume map to prime the well. On Intermediate, each wing verifies two engraved records and recovers a folio before sending its clue. The linked Easy and Intermediate simulations reach ten sigils when both chambers clear. [Stage 5 controller](../uefn/Verse/house_of_twelve_stage_five.verse) · [Intermediate evidence source](../uefn/Verse/stage_five_codex_records.verse)

Stage 5 Expert uses vent heights, arch counts, shadow lengths, and ray counts to identify and order the marks in four registers. The wall evidence rules out three competing entries in each wing. Both signals unlock the original apparatuses. [Stage 5 Expert source](../uefn/Verse/stage_five_expert_evidence.verse)

Stage 6 pairs Virgo's Herbarium with Pisces's Twin Current. Virgo uses specimen leaves and the earth association to file the pressed plant. Pisces uses the river chart to turn the two fish toward different destinations. On Intermediate, the River Warrant, Bronze Run, Specimen Index, and Drawer Register lead to the two hidden folios. The linked Easy and Intermediate simulations clear all twelve rooms and open the Ophiuchus threshold at twelve sigils. [Stage 6 controller](../uefn/Verse/house_of_twelve_stage_six.verse) · [Intermediate evidence source](../uefn/Verse/stage_six_codex_records.verse)

Stage 6 Expert uses channel counts, river features, pressed leaves, and elemental layers to read four registers. Each wing rules out three false entries before sending its signal. The two signals unlock the original apparatuses. [Stage 6 Expert source](../uefn/Verse/stage_six_expert_evidence.verse)

The native Easy island begins under the observatory's arrival pavilion. The forecourt rift leads into the foyer, and the twelve Zodiac rooms share a roof. Collecting twelve sigils opens the covered passage into the Serpent Court. The sanctuary doors open after both seals. [Native Court and Fortnite playtest](../ROADMAP.md#native-serpent-court-and-live-campaign-progression)

In the provisional Serpent Court finale, each wing shares a relief that identifies the other wing's alignment. Both seals open the sanctuary. Players can return to the wing or choose to finish the run for the team. [Ophiuchus controller](../uefn/Verse/house_of_twelve_ophiuchus.verse)

The native Easy island includes 26 original relics, with two in each chamber and two provisional extra placements. The shared cabinet points to the missing relic's area at 25 of 26. Finding all 26 opens the enclosed Projection Room and its six original reels through the first foyer. Players can search earlier rooms through the return rifts and visit the Projection Room before finishing the Court. [Relic controller](../uefn/Verse/house_of_twelve_relics.verse) · [Native Fortnite playtest](../ROADMAP.md#native-relic-hunt-and-projection-room)

## Later editions

| Edition | Framework |
| --- | --- |
| Twelve Lunar Seals | A separate lunar edition |
| Twelve Keys of Alchemy | A separate alchemy edition |
| The Great Race: Twelve Animal Gates | Twelve self-contained animal chambers |
| City Edition: Twelve Lost Dispatches | Twelve stand-alone historical mystery chambers |
| Tarot Wing | Chambers built around the Major Arcana |
| Elements Wing | Chambers built around classical and alchemical elements |
| Pantheon Wing | Chambers built around the Olympian gods |
| The Thirteenth Floor | A later cross-wing finale |

The ordinary editions share the twelve-chamber structure. Each edition defines its own evidence, mechanics, and progression. The first Fortnite release covers the Zodiac Wing and its Ophiuchus finale.
