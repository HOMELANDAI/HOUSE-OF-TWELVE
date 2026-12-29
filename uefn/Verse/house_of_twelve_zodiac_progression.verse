using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }
using { /Verse.org/Simulation/Tags }
using { /UnrealEngine.com/Temporary/Diagnostics }

pair1_dayentrance := class(tag){}
pair1_nightentrance := class(tag){}
pair2_dayentrance := class(tag){}
pair2_nightentrance := class(tag){}
pair3_dayentrance := class(tag){}
pair3_nightentrance := class(tag){}
pair4_dayentrance := class(tag){}
pair4_nightentrance := class(tag){}
pair5_dayentrance := class(tag){}
pair5_nightentrance := class(tag){}
pair6_dayentrance := class(tag){}
pair6_nightentrance := class(tag){}
zodiac_ophiuchusentrance := class(tag){}
zodiac_resume_button := class(tag){}
zodiac_resume_status := class(tag){}
zodiac_resume_guide := class(tag){}
zodiac_resume_taurus_scorpio := class(tag){}
zodiac_resume_gemini_sagittarius := class(tag){}
zodiac_resume_cancer_capricorn := class(tag){}
zodiac_resume_leo_aquarius := class(tag){}
zodiac_resume_virgo_pisces := class(tag){}
zodiac_resume_serpent_court := class(tag){}

zodiac_campaign_playtest_channel := class(log_channel){}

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
    # Use the next-pair receivers in order. The full wing adds the Serpent Court last.
    @editable
    Arrivals : []teleporter_device = array{}
    # Reuse the Stage 1 puzzle HUD for the personal arrival message.
    @editable
    ArrivalGuide : []hud_message_device = array{}

zodiac_arrival_destination := struct:
    Pair : message
    Day : message
    Night : message

zodiac_arrival_listener := class:
    Progression : house_of_twelve_zodiac_progression
    Index : int

    Announce(Actor : agent) : void =
        Progression.AnnounceArrival(Actor, Index)

CampaignEasy<localizes> : message = "Easy"
CampaignIntermediate<localizes> : message = "Intermediate"
CampaignExpert<localizes> : message = "Expert"
CampaignBeginPrompt<localizes> : message = "Begin"
CampaignResumePrompt<localizes> : message = "Resume the run"
CampaignDifficultyChoice<localizes>(Mode : string, Evidence : string) : message = "Difficulty {Mode}\n{Evidence}\nPress Begin when ready."
CampaignDifficultyLocked<localizes>(Mode : string, Evidence : string) : message = "Difficulty {Mode}\n{Evidence}\nThe Zodiac Wing is open."
CampaignDifficultyUnavailable<localizes> : message = "The Zodiac Wing setup is incomplete."
CampaignResumeWaiting<localizes> : message = "BEFORE YOU START\nChoose a difficulty."
CampaignResumeFirstPair<localizes> : message = "CURRENT CHAMBERS\nAries and Libra"
CampaignResumeUnavailable<localizes> : message = "RESUME UNAVAILABLE\nUse the chamber passages."
CampaignResumeDestination<localizes>(Destination : string) : message = "RESUME AT\n{Destination}"
CampaignResumePreviewComplete<localizes>(Count : int) : message = "PREVIEW COMPLETE\n{Count} sigils collected"
CampaignResumeGuidance<localizes>(Destination : string) : message = "Continue at {Destination}.\nUse Resume the run in the first foyer."
CampaignPartnerLeft<localizes> : message = "Your partner left. You can work both wings."
ResumeTaurusScorpio<localizes> : message = "Taurus and Scorpio"
ResumeGeminiSagittarius<localizes> : message = "Gemini and Sagittarius"
ResumeCancerCapricorn<localizes> : message = "Cancer and Capricorn"
ResumeLeoAquarius<localizes> : message = "Leo and Aquarius"
ResumeVirgoPisces<localizes> : message = "Virgo and Pisces"
ResumeSerpentCourt<localizes> : message = "Serpent Court"
ArrivalTaurus<localizes> : message = "Vault of Offerings"
ArrivalScorpio<localizes> : message = "Witness Archive"
ArrivalGemini<localizes> : message = "Twin Lantern Hall"
ArrivalSagittarius<localizes> : message = "Archer's Meridian"
ArrivalCancer<localizes> : message = "Tide Cistern"
ArrivalCapricorn<localizes> : message = "Summit Winch"
ArrivalLeo<localizes> : message = "Sun Gallery"
ArrivalAquarius<localizes> : message = "Windwell"
ArrivalVirgo<localizes> : message = "Herbarium"
ArrivalPisces<localizes> : message = "Twin Current"
ArrivalSerpentHead<localizes> : message = "Serpent's Head"
ArrivalSerpentTail<localizes> : message = "Serpent's Tail"
CampaignArrivalSolo<localizes>(Chambers : string) : message = "{Chambers}\nSolo. Work both wings."
CampaignArrivalDay<localizes>(Chamber : string) : message = "DAY WING\n{Chamber}"
CampaignArrivalNight<localizes>(Chamber : string) : message = "NIGHT WING\n{Chamber}"
CampaignSigilTitle<localizes> : message = "Zodiac sigils"

house_of_twelve_zodiac_progression := class(creative_device):
    ZodiacCampaignPlaytestLog : log = log{Channel := zodiac_campaign_playtest_channel}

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
    # Optional foyer inlay props in the same order as the campaign pairs.
    @editable
    FoyerSigilInlays : []creative_prop = array{}
    # Place each mode's separate FBX overlay as a creative prop.
    @editable
    IntermediateProps : []creative_prop = array{}
    @editable
    ExpertProps : []creative_prop = array{}
    @editable
    SoloTeam : []house_of_twelve_solo_team = array{}
    @editable
    LogCampaignPlaytestEvents : logic = false

    PairCount : int = 6
    SigilsPerPair : int = 2
    Destinations : []zodiac_arrival_destination = array{
        zodiac_arrival_destination{Pair := ResumeTaurusScorpio, Day := ArrivalTaurus, Night := ArrivalScorpio},
        zodiac_arrival_destination{Pair := ResumeGeminiSagittarius, Day := ArrivalGemini, Night := ArrivalSagittarius},
        zodiac_arrival_destination{Pair := ResumeCancerCapricorn, Day := ArrivalCancer, Night := ArrivalCapricorn},
        zodiac_arrival_destination{Pair := ResumeLeoAquarius, Day := ArrivalLeo, Night := ArrivalAquarius},
        zodiac_arrival_destination{Pair := ResumeVirgoPisces, Day := ArrivalVirgo, Night := ArrivalPisces},
        zodiac_arrival_destination{Pair := ResumeSerpentCourt, Day := ArrivalSerpentHead, Night := ArrivalSerpentTail}
    }
    Wings : zodiac_wing_roster = zodiac_wing_roster{}
    DifficultyConfirmed : event(stage_one_difficulty) = event(stage_one_difficulty){}
    var CompletedPairs : int = 0
    var PlaytestRound : int = 0
    var Ready : logic = false
    var TrackerResetForRound : logic = false
    var DifficultyLocked : logic = false
    var SelectedDifficulty : stage_one_difficulty = stage_one_difficulty.Easy
    var PlayerSubscriptions : []cancelable = array{}
    var RoundSubscriptions : []cancelable = array{}
    var ActivePairs : []zodiac_pair_entrances = array{}
    var ActiveSigils : tracker_device = tracker_device{}
    var ActiveOphiuchusEntrance : barrier_device = barrier_device{}
    var ActiveResumeControls : ?zodiac_resume_controls = false

    CloseTaggedEntrance(Tag : subtype(tag), Label : string) : ?barrier_device =
        var Entrance : ?barrier_device = false
        var Matches : int = 0
        for (ObjectRef : FindCreativeObjectsWithTag(Tag), Gate := barrier_device[ObjectRef]):
            Gate.Enable()
            set Entrance = option{Gate}
            set Matches = Matches + 1
        if (Matches > 1):
            Print("House of Twelve duplicate entrance tag {Label}. Use one Barrier for this entrance.")
            return false
        return Entrance

    TaggedPair(Number : int, DayTag : subtype(tag), NightTag : subtype(tag)) : ?zodiac_pair_entrances =
        Day := CloseTaggedEntrance(DayTag, "pair{Number}_dayentrance")
        Night := CloseTaggedEntrance(NightTag, "pair{Number}_nightentrance")
        if (DayGate := Day?, NightGate := Night?):
            Pair := zodiac_pair_entrances{DayEntrance := DayGate, NightEntrance := NightGate}
            return option{Pair}
        false

    FindTaggedSigils() : ?tracker_device =
        var SigilTracker : ?tracker_device = false
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_sigils), Tracker := tracker_device[ObjectRef]):
            if (SigilTracker?):
                Print("House of Twelve duplicate Tracker tag pair1_sigils. Use one shared Tracker for the campaign.")
                return false
            set SigilTracker = option{Tracker}
        return SigilTracker

    BindTaggedCampaign() : logic =
        if (Pairs.Length <> 0):
            return false
        Court := CloseTaggedEntrance(zodiac_ophiuchusentrance, "zodiac_ophiuchusentrance")
        Candidates := array{
            TaggedPair(1, pair1_dayentrance, pair1_nightentrance),
            TaggedPair(2, pair2_dayentrance, pair2_nightentrance),
            TaggedPair(3, pair3_dayentrance, pair3_nightentrance),
            TaggedPair(4, pair4_dayentrance, pair4_nightentrance),
            TaggedPair(5, pair5_dayentrance, pair5_nightentrance),
            TaggedPair(6, pair6_dayentrance, pair6_nightentrance)
        }
        var TaggedPairs : []zodiac_pair_entrances = array{}
        for (Index -> Candidate : Candidates):
            # Add pairs in order. The sixth pair also needs the Court barrier.
            if (Index = TaggedPairs.Length, Pair := Candidate?, Index < PairCount - 1 or Court?):
                set TaggedPairs = TaggedPairs + array{Pair}
        if (TaggedPairs.Length < 2):
            return false
        CandidateTracker := FindTaggedSigils()
        if (Tracker := CandidateTracker?):
            set ActivePairs = TaggedPairs
            set ActiveSigils = Tracker
            if (Entrance := Court?):
                set ActiveOphiuchusEntrance = Entrance
            ActiveSigils.SetTitleText(CampaignSigilTitle)
            return true
        false

    ResolveResumeControls() : ?zodiac_resume_controls =
        if (Assigned := ResumeControls[0]):
            return option{Assigned}
        Buttons := for (ObjectRef : FindCreativeObjectsWithTag(zodiac_resume_button), Button := button_device[ObjectRef]):
            Button
        for (Button : Buttons):
            Button.Disable()
        if (Buttons.Length = 0):
            return false
        StatusBoards := for (ObjectRef : FindCreativeObjectsWithTag(zodiac_resume_status), Status := billboard_device[ObjectRef]):
            Status
        Guides := for (ObjectRef : FindCreativeObjectsWithTag(zodiac_resume_guide), Guide := hud_message_device[ObjectRef]):
            Guide
        ArrivalTags : []subtype(tag) = array{
            zodiac_resume_taurus_scorpio, zodiac_resume_gemini_sagittarius, zodiac_resume_cancer_capricorn,
            zodiac_resume_leo_aquarius, zodiac_resume_virgo_pisces, zodiac_resume_serpent_court
        }
        ExpectedArrivals := ResumeArrivalCount()
        var Arrivals : []teleporter_device = array{}
        for (Index -> ArrivalTag : ArrivalTags, Index < ExpectedArrivals):
            Receivers := for (ObjectRef : FindCreativeObjectsWithTag(ArrivalTag), Receiver := teleporter_device[ObjectRef]):
                Receiver
            if (Receivers.Length = 1, Receiver := Receivers[0]):
                set Arrivals = Arrivals + array{Receiver}
        if (Buttons.Length = 1, StatusBoards.Length = 1, Guides.Length = 1, Arrivals.Length = ExpectedArrivals, Button := Buttons[0], Status := StatusBoards[0]):
            return option{zodiac_resume_controls{ResumeButton := Button, Status := Status, Arrivals := Arrivals, ArrivalGuide := Guides}}
        Print("House of Twelve Resume needs one tagged button, status board, HUD guide, and receiver per destination.")
        false

    OnBegin<override>()<suspends> : void =
        StopWatchingPlayers()
        StopWatchingRoundInputs()
        set Ready = false
        set CompletedPairs = 0
        set PlaytestRound = PlaytestRound + 1
        set TrackerResetForRound = false
        set DifficultyLocked = false
        set SelectedDifficulty = DefaultDifficulty
        set Wings.Day = false
        set Wings.Night = false
        set Wings.SoloTeam = false
        if (Team := SoloTeam[0]):
            set Wings.SoloTeam = option{Team}
        set ActivePairs = Pairs
        set ActiveSigils = Sigils
        set ActiveOphiuchusEntrance = OphiuchusEntrance
        UsingTags := BindTaggedCampaign()
        set ActiveResumeControls = ResolveResumeControls()
        if (ActivePairs.Length = PairCount):
            ActiveOphiuchusEntrance.Enable()
        for (Pair : ActivePairs):
            Pair.DayEntrance.Enable()
            Pair.NightEntrance.Enable()
        SetZodiacPropsVisible(FoyerSigilInlays, false)
        SetZodiacPropsVisible(IntermediateProps, false)
        SetZodiacPropsVisible(ExpertProps, false)

        if (ActivePairs.Length = PairCount or UsingTags?):
            ActiveSigils.SetTarget(ActivePairs.Length * SigilsPerPair)
            set Ready = true
            Playspace := GetPlayspace()
            Joined := Playspace.PlayerAddedEvent().Subscribe(AssignJoiningPlayer)
            Left := Playspace.PlayerRemovedEvent().Subscribe(RemoveLeavingPlayer)
            set PlayerSubscriptions = array{Joined, Left}
            for (Member : Playspace.GetPlayers()):
                Wings.Assign(Member)
                ActiveSigils.Reset(Member)
                ActiveSigils.Assign(Member)
                set TrackerResetForRound = true
            UpdateTracker()
            if (Controls := DifficultyControls[0]):
                SetUpDifficulty(Controls)
            else:
                LockDifficulty()
            ExpectedArrivals := ResumeArrivalCount()
            if (Controls := ActiveResumeControls?, Controls.Arrivals.Length = ExpectedArrivals):
                SetUpArrivals(Controls)
        else:
            Print("House of Twelve progression needs six assigned pairs or at least two consecutive tagged pairs with one shared Tracker.")
            if (Controls := DifficultyControls[0]):
                DisableDifficultyButtons(Controls)
                Controls.Status.SetText(CampaignDifficultyUnavailable)
                Controls.Status.UpdateDisplay()
        RefreshResumeStatus()

    OnEnd<override>() : void =
        set Ready = false
        set DifficultyLocked = false
        StopWatchingPlayers()
        StopWatchingRoundInputs()
        if (Controls := ActiveResumeControls?):
            Controls.ResumeButton.Disable()

    SetUpDifficulty(Controls : zodiac_difficulty_controls) : void =
        Controls.Easy.SetInteractionText(CampaignEasy)
        Controls.Intermediate.SetInteractionText(CampaignIntermediate)
        Controls.Begin.SetInteractionText(CampaignBeginPrompt)
        EasyChoice := Controls.Easy.InteractedWithEvent.Subscribe(ChooseEasy)
        IntermediateChoice := Controls.Intermediate.InteractedWithEvent.Subscribe(ChooseIntermediate)
        BeginChoice := Controls.Begin.InteractedWithEvent.Subscribe(BeginWithDifficulty)
        set RoundSubscriptions = array{EasyChoice, IntermediateChoice, BeginChoice}
        Controls.Easy.Enable()
        Controls.Intermediate.Enable()
        Controls.Begin.Enable()
        if (ExpertButton := Controls.Expert[0]):
            ExpertButton.SetInteractionText(CampaignExpert)
            ExpertChoice := ExpertButton.InteractedWithEvent.Subscribe(ChooseExpert)
            set RoundSubscriptions = RoundSubscriptions + array{ExpertChoice}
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
        if (Ready?, not DifficultyLocked?, FirstPair := ActivePairs[0]):
            set DifficultyLocked = true
            if (Controls := DifficultyControls[0]):
                DisableDifficultyButtons(Controls)
                RefreshDifficulty(Controls)
            if (SelectedDifficulty = stage_one_difficulty.Intermediate):
                SetZodiacPropsVisible(IntermediateProps, true)
            else if (SelectedDifficulty = stage_one_difficulty.Expert):
                SetZodiacPropsVisible(ExpertProps, true)
            RecordCampaignPlaytestEvent("begin")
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

    ResumeArrivalCount() : int =
        if (ActivePairs.Length = PairCount):
            return PairCount
        return ActivePairs.Length - 1

    SetUpArrivals(Controls : zodiac_resume_controls) : void =
        Controls.ResumeButton.SetInteractionText(CampaignResumePrompt)
        ResumeInput := Controls.ResumeButton.InteractedWithEvent.Subscribe(ResumeRun)
        set RoundSubscriptions = RoundSubscriptions + array{ResumeInput}
        if (Controls.ArrivalGuide[0]):
            for (Index -> Arrival : Controls.Arrivals):
                Listener := zodiac_arrival_listener{Progression := Self, Index := Index}
                Arrived := Arrival.TeleportedEvent.Subscribe(Listener.Announce)
                set RoundSubscriptions = RoundSubscriptions + array{Arrived}

    RefreshResumeStatus() : void =
        if (Controls := ActiveResumeControls?):
            Controls.ResumeButton.Disable()
            var Status : message = CampaignResumeWaiting
            ExpectedArrivals := ResumeArrivalCount()
            if (not Ready? or Controls.Arrivals.Length <> ExpectedArrivals):
                set Status = CampaignResumeUnavailable
            else if (DifficultyLocked?):
                set Status = CampaignResumeFirstPair
                Index := CompletedPairs - 1
                if (Index = ExpectedArrivals):
                    set Status = CampaignResumePreviewComplete(CompletedPairs * SigilsPerPair)
                else if (Controls.Arrivals[Index], Destination := Destinations[Index]):
                    set Status = CampaignResumeDestination(Localize(Destination.Pair))
                    Controls.ResumeButton.Enable()
            Controls.Status.SetText(Status)
            Controls.Status.UpdateDisplay()

    ResumeRun(Actor : agent) : void =
        # A completed pair opens the next foyer. At twelve sigils the last receiver is in the Court.
        if (Ready?, DifficultyLocked?, Member := player[Actor], Controls := ActiveResumeControls?):
            Index := CompletedPairs - 1
            ExpectedArrivals := ResumeArrivalCount()
            if (Controls.Arrivals.Length = ExpectedArrivals, Arrival := Controls.Arrivals[Index]):
                for (Present : GetPlayspace().GetPlayers()):
                    if (Present = Member):
                        Arrival.Teleport(Member)
                        return

    AnnounceArrival(Actor : agent, Index : int) : void =
        # The older arrivals remain usable for backtracking.
        ExpectedArrivals := ResumeArrivalCount()
        if (not Ready? or not DifficultyLocked? or CompletedPairs <> Index + 1 or Index >= ExpectedArrivals):
            return
        if (Member := player[Actor], Controls := ActiveResumeControls?, Guide := Controls.ArrivalGuide[0], Destination := Destinations[Index]):
            Players := GetPlayspace().GetPlayers()
            for (Present : Players):
                if (Present = Member):
                    if (Players.Length = 1):
                        Guide.Show(Member, CampaignArrivalSolo(Localize(Destination.Pair)), ?DisplayTime := 7.0)
                    else if (DayOwner := Wings.Day?, DayOwner = Member):
                        Guide.Show(Member, CampaignArrivalDay(Localize(Destination.Day)), ?DisplayTime := 7.0)
                    else if (NightOwner := Wings.Night?, NightOwner = Member):
                        Guide.Show(Member, CampaignArrivalNight(Localize(Destination.Night)), ?DisplayTime := 7.0)
                    return

    CanPlayPair(PairNumber : int) : logic =
        if (Ready?, DifficultyLocked?, PairNumber = CompletedPairs + 1, PairNumber <= ActivePairs.Length):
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
            ActiveOphiuchusEntrance.Disable()
        else if (NextPair := ActivePairs[CompletedPairs]):
            NextPair.Open()
        UpdateTracker()
        InlayIndex := CompletedPairs - 1
        if (Inlay := FoyerSigilInlays[InlayIndex]):
            SetZodiacPropsVisible(array{Inlay}, true)
        RefreshResumeStatus()
        RecordCampaignPlaytestEvent("clear")
        true

    AssignJoiningPlayer(Member : player) : void =
        if (Ready?):
            Wings.Assign(Member)
            # A round that starts empty needs an agent for the first reset.
            if (not TrackerResetForRound?):
                ActiveSigils.Reset(Member)
                set TrackerResetForRound = true
            ActiveSigils.Assign(Member)
            UpdateTracker()
            AnnounceResume(Member)
            RecordCampaignPlaytestEvent("joined")

    AnnounceResume(Member : player) : void =
        Index := CompletedPairs - 1
        ExpectedArrivals := ResumeArrivalCount()
        if (Ready?, DifficultyLocked?, Index >= 0, Index < ExpectedArrivals, Controls := ActiveResumeControls?, Controls.Arrivals.Length = ExpectedArrivals, Guide := Controls.ArrivalGuide[0], Destination := Destinations[Index]):
            Guide.Show(Member, CampaignResumeGuidance(Localize(Destination.Pair)), ?DisplayTime := 8.0)

    RemoveLeavingPlayer(Member : player) : void =
        if (Ready?):
            Wings.Remove(Member)
            AnnouncePartnerDeparture()
            RecordCampaignPlaytestEvent("left")

    AnnouncePartnerDeparture() : void =
        ExpectedArrivals := ResumeArrivalCount()
        if (DifficultyLocked?, CompletedPairs > 0, CompletedPairs <= ExpectedArrivals, Controls := ActiveResumeControls?, Guide := Controls.ArrivalGuide[0]):
            if (DayOwner := Wings.Day?, not Wings.Night?):
                Guide.Show(DayOwner, CampaignPartnerLeft, ?DisplayTime := 5.0)
            else if (NightOwner := Wings.Night?, not Wings.Day?):
                Guide.Show(NightOwner, CampaignPartnerLeft, ?DisplayTime := 5.0)

    RecordCampaignPlaytestEvent(EventName : string) : void =
        if (LogCampaignPlaytestEvents?, Ready?, DifficultyLocked?):
            var Mode : string = "easy"
            if (SelectedDifficulty = stage_one_difficulty.Intermediate):
                set Mode = "intermediate"
            else if (SelectedDifficulty = stage_one_difficulty.Expert):
                set Mode = "expert"
            Revision := PlaytestRound
            Installed := ActivePairs.Length
            Cleared := CompletedPairs
            Total := ActiveSigils.GetValue()
            Present := GetPlayspace().GetPlayers()
            Population := Present.Length
            ZodiacCampaignPlaytestLog.Print("HOT_ZODIAC_V1 round={Revision} event={EventName} mode={Mode} pairs={Installed} clears={Cleared} sigils={Total} players={Population}")

    UpdateTracker() : void =
        ActiveSigils.SetValue(CompletedPairs * SigilsPerPair)

    StopWatchingPlayers() : void =
        for (Subscription : PlayerSubscriptions):
            Subscription.Cancel()
        set PlayerSubscriptions = array{}

    StopWatchingRoundInputs() : void =
        for (Subscription : RoundSubscriptions):
            Subscription.Cancel()
        set RoundSubscriptions = array{}

ResolveZodiacDifficulty(Standalone : stage_one_difficulty, Campaign : []house_of_twelve_zodiac_progression)<suspends> : stage_one_difficulty =
    if (Progression := Campaign[0]):
        return Progression.AwaitDifficulty()
    return Standalone
