using { /Verse.org/Verse }

# The signals describe the operating rules. The receiving rooms hold the metal
# charts, tide gauge, and anchor diagram needed to apply them.
ExpertSignalToCancer<localizes> : message = "INLET  LUNAR METAL\nGAUGE  II\nSEAL THE CISTERN"
ExpertSignalToCapricorn<localizes> : message = "LOAD  SATURN'S METAL\nANCHOR  ONE HOOK PER SIDE\nHOIST THE WINCH"

MakeStageFourExpertBridge(Stage : codex_study_host, Cancer : zodiac_expert_wing_devices,
    Capricorn : zodiac_expert_wing_devices) : zodiac_expert_bridge =
    zodiac_expert_bridge{
        Stage := Stage,
        Day := MakeZodiacExpertWing(
            Stage, zodiac_wing.Day, Cancer, ExpertSignalToCapricorn,
            array{expert_mark.Star, expert_mark.Moon, expert_mark.Sun},
            array{expert_mark.Moon, expert_mark.Sun, expert_mark.Star}
        ),
        Night := MakeZodiacExpertWing(
            Stage, zodiac_wing.Night, Capricorn, ExpertSignalToCancer,
            array{expert_mark.Sun, expert_mark.Star, expert_mark.Moon},
            array{expert_mark.Star, expert_mark.Moon, expert_mark.Sun}
        )
    }
