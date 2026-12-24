using { /Verse.org/Verse }

# The forge signal preserves the recovered Tuesday and fourth-drum answer.
# The balance signal uses the existing six-weight Libra prototype.
ExpertSignalToAries<localizes> : message = "MARS   WHEEL SLOT II\nEMPEROR   DRUM IV"
ExpertSignalToLibra<localizes> : message = "COPPER   II TRAYS OF III\nDIVIDE THE LOAD EVENLY"

MakeStageOneExpertBridge(Stage : codex_study_host, Aries : zodiac_expert_wing_devices, Libra : zodiac_expert_wing_devices) : zodiac_expert_bridge =
    zodiac_expert_bridge{
        Stage := Stage,
        Day := MakeZodiacExpertWing(
            Stage, zodiac_wing.Day, Aries, ExpertSignalToLibra,
            array{expert_mark.Star, expert_mark.Sun, expert_mark.Moon},
            array{expert_mark.Moon, expert_mark.Star, expert_mark.Sun}
        ),
        Night := MakeZodiacExpertWing(
            Stage, zodiac_wing.Night, Libra, ExpertSignalToAries,
            array{expert_mark.Sun, expert_mark.Star, expert_mark.Moon},
            array{expert_mark.Moon, expert_mark.Sun, expert_mark.Star}
        )
    }
