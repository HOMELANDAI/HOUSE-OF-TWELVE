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

zodiac_difficulty_controls := class<concrete>():
    @editable
    Easy : button_device = button_device{}
    @editable
    Intermediate : button_device = button_device{}
    # An empty array keeps existing two-mode foyer setups usable.
    @editable
    Expert : []button_device = array{}
    @editable
    Begin : button_device = button_device{}
    @editable
    Status : billboard_device = billboard_device{}

zodiac_resume_controls := class<concrete>():
    @editable
    ResumeButton : button_device = button_device{}
    @editable
    Status : billboard_device = billboard_device{}
    # Reuse the five onward receivers for Stages 2 through 6, then the Serpent Court receiver.
    @editable
    Arrivals : []teleporter_device = array{}

CampaignEasy<localizes> : message = "Easy"
CampaignIntermediate<localizes> : message = "Intermediate"
CampaignExpert<localizes> : message = "Expert"
CampaignDifficultyChoice<localizes>(Mode : string, Evidence : string) : message = "Difficulty {Mode}\n{Evidence}\nPress Begin when ready."
CampaignDifficultyLocked<localizes>(Mode : string, Evidence : string) : message = "Difficulty {Mode}\n{Evidence}\nThe Zodiac Wing is open."
CampaignDifficultyUnavailable<localizes> : message = "The Zodiac Wing needs six configured pairs."
CampaignResumeWaiting<localizes> : message = "BEFORE YOU START\nChoose a difficulty."
CampaignResumeFirstPair<localizes> : message = "CURRENT CHAMBERS\nAries and Libra"
CampaignResumeUnavailable<localizes> : message = "RESUME UNAVAILABLE\nUse the chamber passages."
CampaignResumeDestination<localizes>(Destination : string) : message = "RESUME AT\n{Destination}"
ResumeTaurusScorpio<localizes> : message = "Taurus and Scorpio"
ResumeGeminiSagittarius<localizes> : message = "Gemini and Sagittarius"
ResumeCancerCapricorn<localizes> : message = "Cancer and Capricorn"
ResumeLeoAquarius<localizes> : message = "Leo and Aquarius"
ResumeVirgoPisces<localizes> : message = "Virgo and Pisces"
ResumeSerpentCourt<localizes> : message = "Serpent Court"

house_of_twelve_zodiac_progression := class(creative_device):
    # Order the pairs from Aries and Libra through Virgo and Pisces.
    @editable
    Pairs : []zodiac_pair_entrances = array{}
    @editable
    Sigils : tracker_device = tracker_device{}
    @editable
    OphiuchusEntrance : barrier_device = barrier_device{}
    @editable
    DefaultDifficulty : stage_one_difficulty = stage_one_difficulty.Easy
    # With no selector, the campaign starts in DefaultDifficulty.
    @editable
    DifficultyControls : []zodiac_difficulty_controls = array{}
    @editable
    ResumeControls : []zodiac_resume_controls = array{}
    # Place each mode's separate FBX overlay as a creative prop.
    @editable
    IntermediateProps : []creative_prop = array{}
    @editable
    ExpertProps : []creative_prop = array{}
    @editable
    SoloTeam : []house_of_twelve_solo_team = array{}

    PairCount : int = 6
    SigilsPerPair : int = 2
    ResumeDestinations : []message = array{
        ResumeTaurusScorpio, ResumeGeminiSagittarius, ResumeCancerCapricorn,
        ResumeLeoAquarius, ResumeVirgoPisces, ResumeSerpentCourt
    }
    Wings : zodiac_wing_roster = zodiac_wing_roster{}
    DifficultyConfirmed : event(stage_one_difficulty) = event(stage_one_difficulty){}
    var CompletedPairs : int = 0
    var Ready : logic = false
    var DifficultyLocked : logic = false
    var SelectedDifficulty : stage_one_difficulty = stage_one_difficulty.Easy
    var PlayerJoinSubscription : ?cancelable = false
    var FoyerSubscriptions : []cancelable = array{}

    OnBegin<override>()<suspends> : void =
        StopWatchingJoins()
        StopWatchingFoyer()
        set Ready = false
        set CompletedPairs = 0
        set DifficultyLocked = false
        set SelectedDifficulty = DefaultDifficulty
        set Wings.Day = false
        set Wings.Night = false
        set Wings.SoloTeam = false
        if (Team := SoloTeam[0]):
            set Wings.SoloTeam = option{Team}
        OphiuchusEntrance.Enable()
        for (Pair : Pairs):
            Pair.DayEntrance.Enable()
            Pair.NightEntrance.Enable()
        SetZodiacPropsVisible(IntermediateProps, false)
        SetZodiacPropsVisible(ExpertProps, false)

        if (Pairs.Length = PairCount):
            Sigils.SetTarget(PairCount * SigilsPerPair)
            set Ready = true
            Playspace := GetPlayspace()
            Subscription := Playspace.PlayerAddedEvent().Subscribe(AssignJoiningPlayer)
            set PlayerJoinSubscription = option{Subscription}
            for (Member : Playspace.GetPlayers()):
                Wings.Assign(Member)
                Sigils.Assign(Member)
            UpdateTracker()
            if (Controls := DifficultyControls[0]):
                SetUpDifficulty(Controls)
            else:
                LockDifficulty()
            if (Controls := ResumeControls[0], Controls.Arrivals.Length = PairCount):
                ResumeInput := Controls.ResumeButton.InteractedWithEvent.Subscribe(ResumeRun)
                set FoyerSubscriptions = FoyerSubscriptions + array{ResumeInput}
        else:
            Print("House of Twelve progression needs six configured Zodiac pairs.")
            if (Controls := DifficultyControls[0]):
                DisableDifficultyButtons(Controls)
                Controls.Status.SetText(CampaignDifficultyUnavailable)
                Controls.Status.UpdateDisplay()
        RefreshResumeStatus()

    OnEnd<override>() : void =
        set Ready = false
        set DifficultyLocked = false
        StopWatchingJoins()
        StopWatchingFoyer()
        if (Controls := ResumeControls[0]):
            Controls.ResumeButton.Disable()

    SetUpDifficulty(Controls : zodiac_difficulty_controls) : void =
        EasyChoice := Controls.Easy.InteractedWithEvent.Subscribe(ChooseEasy)
        IntermediateChoice := Controls.Intermediate.InteractedWithEvent.Subscribe(ChooseIntermediate)
        BeginChoice := Controls.Begin.InteractedWithEvent.Subscribe(BeginWithDifficulty)
        set FoyerSubscriptions = array{EasyChoice, IntermediateChoice, BeginChoice}
        Controls.Easy.Enable()
        Controls.Intermediate.Enable()
        Controls.Begin.Enable()
        if (ExpertButton := Controls.Expert[0]):
            ExpertChoice := ExpertButton.InteractedWithEvent.Subscribe(ChooseExpert)
            set FoyerSubscriptions = FoyerSubscriptions + array{ExpertChoice}
            ExpertButton.Enable()
        RefreshDifficulty(Controls)

    DisableDifficultyButtons(Controls : zodiac_difficulty_controls) : void =
        Controls.Easy.Disable()
        Controls.Intermediate.Disable()
        Controls.Begin.Disable()
        if (ExpertButton := Controls.Expert[0]):
            ExpertButton.Disable()

    ChooseEasy(Actor : agent) : void =
        SelectDifficulty(Actor, stage_one_difficulty.Easy)

    ChooseIntermediate(Actor : agent) : void =
        SelectDifficulty(Actor, stage_one_difficulty.Intermediate)

    ChooseExpert(Actor : agent) : void =
        SelectDifficulty(Actor, stage_one_difficulty.Expert)

    SelectDifficulty(Actor : agent, Mode : stage_one_difficulty) : void =
        if (Ready?, not DifficultyLocked?, player[Actor], Controls := DifficultyControls[0]):
            set SelectedDifficulty = Mode
            RefreshDifficulty(Controls)

    BeginWithDifficulty(Actor : agent) : void =
        if (player[Actor]):
            LockDifficulty()

    LockDifficulty() : void =
        if (Ready?, not DifficultyLocked?, FirstPair := Pairs[0]):
            set DifficultyLocked = true
            if (Controls := DifficultyControls[0]):
                DisableDifficultyButtons(Controls)
                RefreshDifficulty(Controls)
            if (SelectedDifficulty = stage_one_difficulty.Intermediate):
                SetZodiacPropsVisible(IntermediateProps, true)
            else if (SelectedDifficulty = stage_one_difficulty.Expert):
                SetZodiacPropsVisible(ExpertProps, true)
            DifficultyConfirmed.Signal(SelectedDifficulty)
            FirstPair.Open()
            RefreshResumeStatus()

    AwaitDifficulty()<suspends> : stage_one_difficulty =
        if (DifficultyLocked?):
            return SelectedDifficulty
        return DifficultyConfirmed.Await()

    RefreshDifficulty(Controls : zodiac_difficulty_controls) : void =
        var Name : message = CampaignEasy
        var Directions : message = ZodiacEasyDirections
        if (SelectedDifficulty = stage_one_difficulty.Intermediate):
            set Name = CampaignIntermediate
            set Directions = ZodiacIntermediateDirections
        else if (SelectedDifficulty = stage_one_difficulty.Expert):
            set Name = CampaignExpert
            set Directions = ZodiacExpertDirections
        Evidence := Localize(Directions)
        if (DifficultyLocked?):
            Controls.Status.SetText(CampaignDifficultyLocked(Localize(Name), Evidence))
        else:
            Controls.Status.SetText(CampaignDifficultyChoice(Localize(Name), Evidence))
        Controls.Status.UpdateDisplay()

    RefreshResumeStatus() : void =
        if (Controls := ResumeControls[0]):
            Controls.ResumeButton.Disable()
            var Status : message = CampaignResumeWaiting
            if (not Ready? or Controls.Arrivals.Length <> PairCount):
                set Status = CampaignResumeUnavailable
            else if (DifficultyLocked?):
                set Status = CampaignResumeFirstPair
                Index := CompletedPairs - 1
                if (Destination := ResumeDestinations[Index]):
                    set Status = CampaignResumeDestination(Localize(Destination))
                    Controls.ResumeButton.Enable()
            Controls.Status.SetText(Status)
            Controls.Status.UpdateDisplay()

    ResumeRun(Actor : agent) : void =
        # A completed pair opens the next foyer. At twelve sigils the last receiver is in the Court.
        if (Ready?, DifficultyLocked?, Member := player[Actor], Controls := ResumeControls[0]):
            Index := CompletedPairs - 1
            if (Controls.Arrivals.Length = PairCount, Arrival := Controls.Arrivals[Index]):
                for (Present : GetPlayspace().GetPlayers()):
                    if (Present = Member):
                        Arrival.Teleport(Member)
                        return

    CanPlayPair(PairNumber : int) : logic =
        if (Ready?, DifficultyLocked?, PairNumber = CompletedPairs + 1, PairNumber <= PairCount):
            return true
        false

    CanPlayOphiuchus() : logic =
        if (Ready?, DifficultyLocked?, CompletedPairs = PairCount):
            return true
        false

    CanSearchRelics(ClearsNeeded : int) : logic =
        if (Ready?, DifficultyLocked?, ClearsNeeded <= CompletedPairs):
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
        RefreshResumeStatus()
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

    StopWatchingFoyer() : void =
        for (Subscription : FoyerSubscriptions):
            Subscription.Cancel()
        set FoyerSubscriptions = array{}

ResolveZodiacDifficulty(Standalone : stage_one_difficulty, Campaign : []house_of_twelve_zodiac_progression)<suspends> : stage_one_difficulty =
    if (Progression := Campaign[0]):
        return Progression.AwaitDifficulty()
    return Standalone
