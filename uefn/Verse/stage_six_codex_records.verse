using { /Verse.org/Verse }

# The two records in each wing authenticate rules for its outgoing page.
RiverWarrantQuestion<localizes> : message = "Read the closed seal on the River Warrant. Where should the silver fish face?"
BronzeRunQuestion<localizes> : message = "Follow the open channel on Bronze Run. Where should the bronze fish face?"
SpecimenIndexQuestion<localizes> : message = "Read the closed seal on the Specimen Index. Which leaf pattern should the Herbarium keep?"
DrawerRegisterQuestion<localizes> : message = "Find the stacked stones on the Drawer Register. Which rule selects the drawer?"

CurrentRecordSpring<localizes> : message = "Spring"
CurrentRecordSea<localizes> : message = "Sea"
CurrentRecordBend<localizes> : message = "Bend"
IndexPairedLeaves<localizes> : message = "Paired leaves"
IndexAlternateLeaves<localizes> : message = "Alternate leaves"
DrawerBirthElement<localizes> : message = "Birth element"
DrawerRiverElement<localizes> : message = "River element"

MakeVirgoStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Day,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := RiverWarrantQuestion,
            Options := array{CurrentRecordSea, CurrentRecordSpring},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := BronzeRunQuestion,
            Options := array{CurrentRecordSea, CurrentRecordBend},
            CorrectChoice := 0
        }
    }

MakePiscesStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Night,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := SpecimenIndexQuestion,
            Options := array{IndexPairedLeaves, IndexAlternateLeaves},
            CorrectChoice := 0
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := DrawerRegisterQuestion,
            Options := array{DrawerRiverElement, DrawerBirthElement},
            CorrectChoice := 1
        }
    }
