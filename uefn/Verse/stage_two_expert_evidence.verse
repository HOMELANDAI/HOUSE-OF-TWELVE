using { /Verse.org/Verse }

# Both relay messages are derived from the engraved Expert records.
# They preserve the existing prototype solutions for the two apparatuses.
ExpertSignalToTaurus<localizes> : message = "KEEPER SLOT  ONE KEY\nRETURN THE CROWN AND BELL"
ExpertSignalToScorpio<localizes> : message = "I  MOON    II  TIDE\nROOT STAYED OUTSIDE"

MakeStageTwoExpertBridge(Stage : codex_study_host, Taurus : zodiac_expert_wing_devices, Scorpio : zodiac_expert_wing_devices) : zodiac_expert_bridge =
    zodiac_expert_bridge{
        Stage := Stage,
        Day := MakeZodiacExpertWing(
            Stage, zodiac_wing.Day, Taurus, ExpertSignalToScorpio,
            array{expert_mark.Sun, expert_mark.Star, expert_mark.Moon},
            array{expert_mark.Star, expert_mark.Moon, expert_mark.Sun}
        ),
        Night := MakeZodiacExpertWing(
            Stage, zodiac_wing.Night, Scorpio, ExpertSignalToTaurus,
            array{expert_mark.Star, expert_mark.Sun, expert_mark.Moon},
            array{expert_mark.Moon, expert_mark.Star, expert_mark.Sun}
        )
    }
