using { /Verse.org/Verse }

# Each signal gives the opposite wing the rule for interpreting its local apparatus evidence.
ExpertSignalToLeo<localizes> : message = "MIRROR  SHORTEST SHADOW\nLENS  FULL DISK\nFOCUS THE BEAM"
ExpertSignalToAquarius<localizes> : message = "VENT  BIRTH ELEMENT\nFLUME  DOUBLE ARCH\nPRIME THE WELL"

MakeStageFiveExpertBridge(Stage : codex_study_host, Leo : zodiac_expert_wing_devices,
    Aquarius : zodiac_expert_wing_devices) : zodiac_expert_bridge =
    zodiac_expert_bridge{
        Stage := Stage,
        Day := MakeZodiacExpertWing(
            Stage, zodiac_wing.Day, Leo, ExpertSignalToAquarius,
            array{expert_mark.Moon, expert_mark.Sun, expert_mark.Star},
            array{expert_mark.Star, expert_mark.Moon, expert_mark.Sun}
        ),
        Night := MakeZodiacExpertWing(
            Stage, zodiac_wing.Night, Aquarius, ExpertSignalToLeo,
            array{expert_mark.Sun, expert_mark.Star, expert_mark.Moon},
            array{expert_mark.Star, expert_mark.Sun, expert_mark.Moon}
        )
    }
