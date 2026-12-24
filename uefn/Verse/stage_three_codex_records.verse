using { /Verse.org/Verse }

# These records lead to the same pages used by Easy. Each closed seal
# authenticates a rule. Each broken seal marks the room's decoy.
ArcherCommissionQuestion<localizes> : message = "At the Archer's Commission, compare the seals. Which reference governs the metal?"
ArcherNotchedArmQuestion<localizes> : message = "Follow the notched arm on the Sighting Index. What does it tell the Archer to sight?"
TwinWatchRollQuestion<localizes> : message = "Read the closed seal on the Watch Roll. Which twin takes Dawn?"
TwinDuskKeyQuestion<localizes> : message = "Match the token for Dusk to its keeper on the Dusk Key. Which twin takes Dusk?"

CommissionCalendarDay<localizes> : message = "Calendar day"
CommissionRulingPlanet<localizes> : message = "Ruling planet"
SightingElement<localizes> : message = "Element"
SightingPlanet<localizes> : message = "Planet"
WatchMortal<localizes> : message = "Mortal twin"
WatchImmortal<localizes> : message = "Immortal twin"

MakeGeminiStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Day,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := ArcherCommissionQuestion,
            Options := array{CommissionCalendarDay, CommissionRulingPlanet},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := ArcherNotchedArmQuestion,
            Options := array{SightingElement, SightingPlanet},
            CorrectChoice := 0
        }
    }

MakeSagittariusStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Night,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := TwinWatchRollQuestion,
            Options := array{WatchImmortal, WatchMortal},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := TwinDuskKeyQuestion,
            Options := array{WatchMortal, WatchImmortal},
            CorrectChoice := 1
        }
    }
