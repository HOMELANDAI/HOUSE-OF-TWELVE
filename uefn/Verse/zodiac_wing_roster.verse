using { /Verse.org/Simulation }

zodiac_wing := enum{Day, Night}

# A campaign shares one roster across its chambers. A standalone pair can
# own one. An occupied wing keeps its player when the other wing is refilled.
zodiac_wing_roster := class:
    var Day : ?player = false
    var Night : ?player = false
    var SoloTeam : ?house_of_twelve_solo_team = false

    CanUseTeammate(Actor : agent, Teammate : zodiac_teammate) : logic =
        if (Team := SoloTeam?):
            return Team.CanPerform(Actor, Teammate)
        true

    Assign(Member : player) : void =
        if (DayOwner := Day?, DayOwner = Member):
            return
        if (NightOwner := Night?, NightOwner = Member):
            return
        if (not Day?):
            set Day = option{Member}
        else if (not Night?):
            set Night = option{Member}

    Remove(Member : player) : void =
        if (DayOwner := Day?, DayOwner = Member):
            set Day = false
        if (NightOwner := Night?, NightOwner = Member):
            set Night = false

    CanUse(Member : player, Wing : zodiac_wing) : logic =
        if (DayOwner := Day?, DayOwner = Member):
            if (Wing = zodiac_wing.Day or not Night?):
                return true
        else if (NightOwner := Night?, NightOwner = Member):
            if (Wing = zodiac_wing.Night or not Day?):
                return true
        false
