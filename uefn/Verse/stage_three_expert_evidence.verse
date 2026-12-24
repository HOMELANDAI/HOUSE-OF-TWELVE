using { /Verse.org/Verse }

# The signal readouts carry the lock answers forward from Easy and Intermediate.
ExpertSignalToGemini<localizes> : message = "DAWN  CASTOR\nDUSK  POLLUX\nJOIN THE LANTERNS"
ExpertSignalToSagittarius<localizes> : message = "METAL  TIN\nSIGHT  FIRE\nSEAL THE SIGHTING"

MakeStageThreeExpertBridge(Stage : codex_study_host, Gemini : zodiac_expert_wing_devices, Sagittarius : zodiac_expert_wing_devices) : zodiac_expert_bridge =
    zodiac_expert_bridge{
        Stage := Stage,
        Day := MakeZodiacExpertWing(
            Stage, zodiac_wing.Day, Gemini, ExpertSignalToSagittarius,
            array{expert_mark.Moon, expert_mark.Star, expert_mark.Sun},
            array{expert_mark.Star, expert_mark.Sun, expert_mark.Moon}
        ),
        Night := MakeZodiacExpertWing(
            Stage, zodiac_wing.Night, Sagittarius, ExpertSignalToGemini,
            array{expert_mark.Sun, expert_mark.Moon, expert_mark.Star},
            array{expert_mark.Moon, expert_mark.Sun, expert_mark.Star}
        )
    }
