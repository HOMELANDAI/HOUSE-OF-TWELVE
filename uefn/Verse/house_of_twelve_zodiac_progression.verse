using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

zodiac_pair_entrances := class<concrete>():
    @editable
    DayEntrance : barrier_device = barrier_device{}
    @editable
    NightEntrance : barrier_device = barrier_device{}

    Open() : void =
        DayEntrance.Disable()
        NightEntrance.Disable()

house_of_twelve_zodiac_progression := class(creative_device):
    # Order the pairs from Aries and Libra through Virgo and Pisces.
    @editable
    Pairs : []zodiac_pair_entrances = array{}
    @editable
    Sigils : tracker_device = tracker_device{}
    @editable
    OphiuchusEntrance : barrier_device = barrier_device{}

    PairCount : int = 6
    SigilsPerPair : int = 2
    Wings : zodiac_wing_roster = zodiac_wing_roster{}
    var CompletedPairs : int = 0
    var Ready : logic = false
    var PlayerJoinSubscription : ?cancelable = false

    OnBegin<override>()<suspends> : void =
        StopWatchingJoins()
        set Ready = false
        set CompletedPairs = 0
        OphiuchusEntrance.Enable()
        for (Pair : Pairs):
            Pair.DayEntrance.Enable()
            Pair.NightEntrance.Enable()

        if (Pairs.Length = PairCount, FirstPair := Pairs[0]):
            Sigils.SetTarget(PairCount * SigilsPerPair)
            set Ready = true
            Playspace := GetPlayspace()
            Subscription := Playspace.PlayerAddedEvent().Subscribe(AssignJoiningPlayer)
            set PlayerJoinSubscription = option{Subscription}
            for (Member : Playspace.GetPlayers()):
                Sigils.Assign(Member)
            UpdateTracker()
            FirstPair.Open()
        else:
            Print("House of Twelve progression needs six configured Zodiac pairs.")

    OnEnd<override>() : void =
        set Ready = false
        StopWatchingJoins()

    CanPlayPair(PairNumber : int) : logic =
        if (Ready?, PairNumber = CompletedPairs + 1, PairNumber <= PairCount):
            return true
        false

    # The room controller calls this after both locks in its pair have resolved.
    TryCompletePair(PairNumber : int) : logic =
        Allowed := CanPlayPair(PairNumber)
        if (not Allowed?):
            return false

        # Record the clear before triggering any device updates. The tracker
        # displays this ledger rather than serving as a source of progression.
        set CompletedPairs = PairNumber
        if (CompletedPairs = PairCount):
            OphiuchusEntrance.Disable()
        else if (NextPair := Pairs[CompletedPairs]):
            NextPair.Open()
        UpdateTracker()
        true

    AssignJoiningPlayer(Member : player) : void =
        if (Ready?):
            Sigils.Assign(Member)
            UpdateTracker()

    UpdateTracker() : void =
        Sigils.SetValue(CompletedPairs * SigilsPerPair)

    StopWatchingJoins() : void =
        if (Subscription := PlayerJoinSubscription?):
            Subscription.Cancel()
            set PlayerJoinSubscription = false
