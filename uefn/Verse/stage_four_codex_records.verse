using { /Verse.org/Verse }

# The paired rules below are prototype evidence for the missing Draft 3 lock chains.
RiggingWarrantQuestion<localizes> : message = "On the Rigging Warrant, which metal rule has a closed seal?"
HookSurveyQuestion<localizes> : message = "Match the V notch on the Hook Survey. How should the winch hooks sit?"
InletCharterQuestion<localizes> : message = "Read the closed seal on the Inlet Charter. Which rule selects the inlet metal?"
HighWaterRollQuestion<localizes> : message = "Which gauge level is on the crescent row of the High Water Roll?"

StageFourRulerMetal<localizes> : message = "Ruler metal"
RiggingStockMetal<localizes> : message = "Stock metal"
SurveyOpposedHooks<localizes> : message = "Opposed hooks"
SurveySameSideHooks<localizes> : message = "Same-side hooks"
CharterLastCargo<localizes> : message = "Last cargo"
WaterLevelTwo<localizes> : message = "Level II"
WaterLevelFour<localizes> : message = "Level IV"

MakeCancerStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Day,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := RiggingWarrantQuestion,
            Options := array{RiggingStockMetal, StageFourRulerMetal},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := HookSurveyQuestion,
            Options := array{SurveyOpposedHooks, SurveySameSideHooks},
            CorrectChoice := 0
        }
    }

MakeCapricornStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Night,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := InletCharterQuestion,
            Options := array{StageFourRulerMetal, CharterLastCargo},
            CorrectChoice := 0
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := HighWaterRollQuestion,
            Options := array{WaterLevelFour, WaterLevelTwo},
            CorrectChoice := 1
        }
    }
