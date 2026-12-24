using { /Verse.org/Verse }

# Prototype evidence for each wing's outgoing page. The base lock answers stay the same.
VentCharterQuestion<localizes> : message = "Read the closed seal on the Vent Charter. What determines the Water-Bearer's element?"
ArchTallyQuestion<localizes> : message = "On the Arch Tally, which count carries the double wave?"
MirrorWritQuestion<localizes> : message = "Read the closed seal on the Mirror Writ. Which shadow sets the mirror's station?"
LensInventoryQuestion<localizes> : message = "Which lens image is filed under three rays in the Lens Inventory?"

CharterBirthElement<localizes> : message = "Birth element"
CharterJugContents<localizes> : message = "Jug contents"
TallyOneArch<localizes> : message = "One arch"
TallyTwoArches<localizes> : message = "Two arches"
WritShortShadow<localizes> : message = "Short shadow"
WritLongShadow<localizes> : message = "Long shadow"
InventoryFullDisk<localizes> : message = "Full disk"
InventoryRing<localizes> : message = "Ring"

MakeLeoStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Day,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := VentCharterQuestion,
            Options := array{CharterJugContents, CharterBirthElement},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := ArchTallyQuestion,
            Options := array{TallyTwoArches, TallyOneArch},
            CorrectChoice := 0
        }
    }

MakeAquariusStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Night,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := MirrorWritQuestion,
            Options := array{WritShortShadow, WritLongShadow},
            CorrectChoice := 0
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := LensInventoryQuestion,
            Options := array{InventoryRing, InventoryFullDisk},
            CorrectChoice := 1
        }
    }
