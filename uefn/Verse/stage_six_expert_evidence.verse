using { /Verse.org/Verse }

# The registers encode the signal. The other wing uses it with its local apparatus evidence.
ExpertSignalToVirgo<localizes> : message = "SPECIMEN  PAIRED LEAVES\nDRAWER  BIRTH ELEMENT\nSEAL THE HERBARIUM"
ExpertSignalToPisces<localizes> : message = "SILVER  FACE THE SPRING\nBRONZE  FACE THE SEA\nJOIN THE CURRENTS"

MakeStageSixExpertBridge(Stage : codex_study_host, Virgo : zodiac_expert_wing_devices,
    Pisces : zodiac_expert_wing_devices) : zodiac_expert_bridge =
    zodiac_expert_bridge{
        Stage := Stage,
        Day := MakeZodiacExpertWing(
            Stage, zodiac_wing.Day, Virgo, ExpertSignalToPisces,
            array{expert_mark.Star, expert_mark.Moon, expert_mark.Sun},
            array{expert_mark.Moon, expert_mark.Star, expert_mark.Sun}
        ),
        Night := MakeZodiacExpertWing(
            Stage, zodiac_wing.Night, Pisces, ExpertSignalToVirgo,
            array{expert_mark.Sun, expert_mark.Star, expert_mark.Moon},
            array{expert_mark.Moon, expert_mark.Sun, expert_mark.Star}
        )
    }
