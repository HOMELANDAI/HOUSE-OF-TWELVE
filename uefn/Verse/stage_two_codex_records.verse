using { /Verse.org/Verse }

# These prototype records recover the clues for the opposite room. They
# leave the Vault's retained token and the Archive's witness order intact.
SealedWitnessList<localizes> : message = "The sealed witness list names Moon and Tide. A loose scrap adds Root. Which two belong to the sealed list?"
MoonAndRoot<localizes> : message = "Moon and Root"
MoonAndTide<localizes> : message = "Moon and Tide"
TideAndRoot<localizes> : message = "Tide and Root"
WitnessBellTimes<localizes> : message = "The moon crossed the arch at the first bell. High tide reached the steps at the second. Which witness came first?"
MoonRecord<localizes> : message = "Moon"
TideRecord<localizes> : message = "Tide"
SealedKeeperLimit<localizes> : message = "The wax-sealed ledger grants one token to the keeper. A scratched draft grants two. How many may stay?"
OneToken<localizes> : message = "One token"
TwoTokens<localizes> : message = "Two tokens"
TokenInventory<localizes> : message = "The inventory shows a crown, a key, and a bell. The seal grants the token that opens a door. Which token is it?"
BellToken<localizes> : message = "Bell"
CrownToken<localizes> : message = "Crown"
KeyToken<localizes> : message = "Key"

MakeTaurusStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Day,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := SealedWitnessList,
            Options := array{MoonAndRoot, MoonAndTide, TideAndRoot},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := WitnessBellTimes,
            Options := array{TideRecord, MoonRecord},
            CorrectChoice := 1
        }
    }

MakeScorpioStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Night,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := SealedKeeperLimit,
            Options := array{TwoTokens, OneToken},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := TokenInventory,
            Options := array{BellToken, CrownToken, KeyToken},
            CorrectChoice := 2
        }
    }
