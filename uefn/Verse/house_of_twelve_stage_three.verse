using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }
using { /Verse.org/Simulation/Tags }

pair3_sigils := class(tag){}
pair3_stagecleared := class(tag){}
pair3_gemini_send := class(tag){}
pair3_gemini_codex := class(tag){}
pair3_gemini_dawn := class(tag){}
pair3_gemini_dusk := class(tag){}
pair3_gemini_joinlanterns := class(tag){}
pair3_gemini_status := class(tag){}
pair3_gemini_exitbarrier := class(tag){}
pair3_sagittarius_send := class(tag){}
pair3_sagittarius_codex := class(tag){}
pair3_sagittarius_metal := class(tag){}
pair3_sagittarius_element := class(tag){}
pair3_sagittarius_sealsighting := class(tag){}
pair3_sagittarius_status := class(tag){}
pair3_sagittarius_exitbarrier := class(tag){}

twin_lantern_hall_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Dawn : button_device = button_device{}
    @editable
    var Dusk : button_device = button_device{}
    @editable
    var JoinLanterns : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lamps in Castor, Pollux order at each lantern.
    @editable
    DawnLamps : []customizable_light_device = array{}
    @editable
    DuskLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

archer_meridian_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Metal : button_device = button_device{}
    @editable
    var Element : button_device = button_device{}
    @editable
    var SealSighting : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lamps in Iron, Tin, Lead order.
    @editable
    MetalLamps : []customizable_light_device = array{}
    # Optional lamps in Air, Earth, Fire, Water order.
    @editable
    ElementLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

# The room names, evidence delivery, and final locks are prototype designs.
TwinWatchPage<localizes> : message = "The mortal twin tends Dawn. The immortal twin tends Dusk. Set both lanterns and join them."
SendTwinWatchPagePrompt<localizes> : message = "Send the Twin Watch page"
SendArcherPagePrompt<localizes> : message = "Send the Archer's page"
ArcherRulePage<localizes> : message = "Use the metal of the Archer's ruling planet. Sight the Archer's element. Then seal the sighting."
StageThreeLocked<localizes> : message = "Clear Taurus and Scorpio to open the third pair."
StageThreeStudyUnavailable<localizes> : message = "Intermediate needs the two records and the Codex drawer wired in both wings."
StageThreeExpertUnavailable<localizes> : message = "Expert needs the two registers and the signal relay wired in both wings."
StageThreeOtherWing<localizes> : message = "Your co-op partner operates the other wing."
StageThreeCleared<localizes> : message = "Stage 3 cleared. Gemini and Sagittarius sigils collected. Both exits are open."

UnsetStageThree<localizes> : message = "Unset"
DawnLanternControl<localizes> : message = "Dawn lantern"
DuskLanternControl<localizes> : message = "Dusk lantern"
MeridianMetalControl<localizes> : message = "metal"
MeridianElementControl<localizes> : message = "element"
JoinLanternsPrompt<localizes> : message = "Join the lanterns"
SealSightingPrompt<localizes> : message = "Seal the sighting"
LanternsJoinedPrompt<localizes> : message = "Lanterns joined"
SightingSealedPrompt<localizes> : message = "Sighting sealed"
TwinCastor<localizes> : message = "Castor"
TwinPollux<localizes> : message = "Pollux"
ArcherIron<localizes> : message = "Iron"
ArcherTin<localizes> : message = "Tin"
ArcherLead<localizes> : message = "Lead"
ArcherAir<localizes> : message = "Air"
ArcherEarth<localizes> : message = "Earth"
ArcherFire<localizes> : message = "Fire"
ArcherWater<localizes> : message = "Water"
LanternStatus<localizes>(Dawn : string, Dusk : string) : message = "DAWN  {Dawn}\nDUSK  {Dusk}"
MeridianStatus<localizes>(Metal : string, Element : string) : message = "METAL  {Metal}\nSIGHT  {Element}"
LanternsWrong<localizes> : message = "The beams remain apart. Check which twin tends each watch."
MeridianWrong<localizes> : message = "The sighting is out of alignment. Check the Archer's metal and element."
GeminiSealed<localizes> : message = "Gemini sigil set. Both exits open when Sagittarius seals the sighting."
SagittariusSealed<localizes> : message = "Sagittarius sigil set. Both exits open when Gemini joins the lanterns."
GeminiCompleteStatus<localizes> : message = "Gemini sigil set. Both exits are open."
SagittariusCompleteStatus<localizes> : message = "Sagittarius sigil set. Both exits are open."

house_of_twelve_stage_three := class(creative_device, codex_study_host):
    @editable
    Gemini : twin_lantern_hall_devices = twin_lantern_hall_devices{}
    @editable
    Sagittarius : archer_meridian_devices = archer_meridian_devices{}
    @editable
    var Feedback : hud_message_device = hud_message_device{}
    @editable
    var Sigils : tracker_device = tracker_device{}
    @editable
    var StageCleared : trigger_device = trigger_device{}
    @editable
    Campaign : []house_of_twelve_zodiac_progression = array{}
    @editable
    Difficulty : stage_one_difficulty = stage_one_difficulty.Easy

    PairNumber : int = 3
    TwinOptions : []message = array{UnsetStageThree, TwinCastor, TwinPollux}
    MetalOptions : []message = array{UnsetStageThree, ArcherIron, ArcherTin, ArcherLead}
    ElementOptions : []message = array{UnsetStageThree, ArcherAir, ArcherEarth, ArcherFire, ArcherWater}
    CastorIndex : int = 1
    PolluxIndex : int = 2
    TinIndex : int = 2
    FireIndex : int = 3

    var Wings : zodiac_wing_roster = zodiac_wing_roster{}
    var Ready : logic = false
    var GeminiStudy : ?zodiac_codex_study = false
    var SagittariusStudy : ?zodiac_codex_study = false
    var ExpertBridge : ?zodiac_expert_bridge = false
    var ToGemini : ?zodiac_codex_route = false
    var ToSagittarius : ?zodiac_codex_route = false
    var DawnTwin : int = 0
    var DuskTwin : int = 0
    var SelectedMetal : int = 0
    var SelectedElement : int = 0
    var LanternsJoined : logic = false
    var SightingSealed : logic = false
    var PairCleared : logic = false
    ExitFlow : zodiac_pair_exit_flow = zodiac_pair_exit_flow{}

    BindTaggedDevices() : void =
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_gemini_send), Bound := button_device[ObjectRef]):
            set Gemini.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_gemini_codex), Bound := billboard_device[ObjectRef]):
            set Gemini.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_gemini_dawn), Bound := button_device[ObjectRef]):
            set Gemini.Dawn = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_gemini_dusk), Bound := button_device[ObjectRef]):
            set Gemini.Dusk = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_gemini_joinlanterns), Bound := button_device[ObjectRef]):
            set Gemini.JoinLanterns = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_gemini_status), Bound := billboard_device[ObjectRef]):
            set Gemini.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_gemini_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Gemini.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sagittarius_send), Bound := button_device[ObjectRef]):
            set Sagittarius.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sagittarius_codex), Bound := billboard_device[ObjectRef]):
            set Sagittarius.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sagittarius_metal), Bound := button_device[ObjectRef]):
            set Sagittarius.Metal = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sagittarius_element), Bound := button_device[ObjectRef]):
            set Sagittarius.Element = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sagittarius_sealsighting), Bound := button_device[ObjectRef]):
            set Sagittarius.SealSighting = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sagittarius_status), Bound := billboard_device[ObjectRef]):
            set Sagittarius.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sagittarius_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Sagittarius.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_feedback), Bound := hud_message_device[ObjectRef]):
            set Feedback = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_sigils), Bound := tracker_device[ObjectRef]):
            set Sigils = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair3_stagecleared), Bound := trigger_device[ObjectRef]):
            set StageCleared = Bound

    OnBegin<override>()<suspends> : void =
        BindTaggedDevices()
        StopRound()
        Revision := ExitFlow.RoundRevision
        ResetPuzzle()
        if (Progression := Campaign[0]):
            set Wings = Progression.Wings
        else:
            set Wings = zodiac_wing_roster{}
            Playspace := GetPlayspace()
            Joined := Playspace.PlayerAddedEvent().Subscribe(AssignPlayer)
            Left := Playspace.PlayerRemovedEvent().Subscribe(RemovePlayer)
            set ExitFlow.Subscriptions = array{Joined, Left}
            Players := Playspace.GetPlayers()
            ExitFlow.SetUpStandaloneTracker(Sigils, Players)
            for (Member : Players):
                Wings.Assign(Member)

        Mode := ResolveZodiacDifficulty(Difficulty, Campaign)
        if (Revision <> ExitFlow.RoundRevision):
            return
        Configured := PrepareEvidence(Mode)
        if (not Configured?):
            return

        if (not ExpertBridge?):
            SetUpCodex()
        set ExitFlow.Subscriptions = ExitFlow.Subscriptions + array{
            Gemini.Dawn.InteractedWithEvent.Subscribe(ChangeDawn),
            Gemini.Dusk.InteractedWithEvent.Subscribe(ChangeDusk),
            Gemini.JoinLanterns.InteractedWithEvent.Subscribe(JoinLanterns),
            Sagittarius.Metal.InteractedWithEvent.Subscribe(ChangeMetal),
            Sagittarius.Element.InteractedWithEvent.Subscribe(ChangeElement),
            Sagittarius.SealSighting.InteractedWithEvent.Subscribe(SealSighting)
        }
        set Ready = true

    OnEnd<override>() : void =
        StopRound()

    StopRound() : void =
        set Ready = false
        ExitFlow.Stop()
        StopZodiacEvidence(GeminiStudy, SagittariusStudy, ExpertBridge)
        set GeminiStudy = false
        set SagittariusStudy = false
        set ExpertBridge = false
        if (Route := ToGemini?):
            Route.Stop()
            set ToGemini = false
        if (Route := ToSagittarius?):
            Route.Stop()
            set ToSagittarius = false

    ResetPuzzle() : void =
        set DawnTwin = 0
        set DuskTwin = 0
        set SelectedMetal = 0
        set SelectedElement = 0
        set LanternsJoined = false
        set SightingSealed = false
        set PairCleared = false
        ExitFlow.RestoreExits(Gemini.ExitLeaves, Gemini.ExitBarrier, Sagittarius.ExitLeaves, Sagittarius.ExitBarrier)
        Gemini.Bridge.Reset()
        Sagittarius.Bridge.Reset()
        Gemini.JoinLanterns.SetInteractionText(JoinLanternsPrompt)
        Sagittarius.SealSighting.SetInteractionText(SealSightingPrompt)
        RefreshLanterns()
        RefreshMeridian()

    PrepareEvidence(Mode : stage_one_difficulty) : logic =
        for (Devices : Gemini.Study):
            Devices.Disable()
        for (Devices : Sagittarius.Study):
            Devices.Disable()
        for (Devices : Gemini.Expert):
            Devices.Hide()
        for (Devices : Sagittarius.Expert):
            Devices.Hide()

        if (Mode = stage_one_difficulty.Easy):
            return true
        if (Mode = stage_one_difficulty.Intermediate):
            if (DayDevices := Gemini.Study[0], NightDevices := Sagittarius.Study[0]):
                DayStudy := MakeGeminiStudy(Self, DayDevices)
                NightStudy := MakeSagittariusStudy(Self, NightDevices)
                set GeminiStudy = option{DayStudy}
                set SagittariusStudy = option{NightStudy}
                DayStudy.SetUp()
                NightStudy.SetUp()
                return true
            ShowUnavailable(StageThreeStudyUnavailable)
            return false

        if (DayDevices := Gemini.Expert[0], NightDevices := Sagittarius.Expert[0]):
            Bridge := MakeStageThreeExpertBridge(Self, DayDevices, NightDevices)
            set ExpertBridge = option{Bridge}
            Gemini.Bridge.Send.Disable()
            Sagittarius.Bridge.Send.Disable()
            Gemini.Bridge.Incoming.HideText()
            Sagittarius.Bridge.Incoming.HideText()
            Bridge.SetUp()
            return true
        ShowUnavailable(StageThreeExpertUnavailable)
        false

    SetUpCodex() : void =
        TwinRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Night, Sagittarius.Bridge, Gemini.Bridge, TwinWatchPage, SagittariusStudy)
        ArcherRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Day, Gemini.Bridge, Sagittarius.Bridge, ArcherRulePage, GeminiStudy)
        set ToGemini = option{TwinRoute}
        set ToSagittarius = option{ArcherRoute}
        TwinRoute.SetUp(SendTwinWatchPagePrompt)
        ArcherRoute.SetUp(SendArcherPagePrompt)

    ShowUnavailable(Text : message) : void =
        WriteZodiacBoard(Gemini.Bridge.Incoming, Text)
        WriteZodiacBoard(Sagittarius.Bridge.Incoming, Text)
        WriteZodiacBoard(Gemini.Status, Text)
        WriteZodiacBoard(Sagittarius.Status, Text)

    AssignPlayer(Member : player) : void =
        Wings.Assign(Member)
        ExitFlow.AssignStandaloneTracker(Sigils, Member, PairCleared)

    RemovePlayer(Member : player) : void =
        Wings.Remove(Member)

    CanUseWing<override>(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        if (PairCleared?):
            Notify(Actor, StageThreeCleared)
            return false
        if (not Ready?):
            return false
        if (Progression := Campaign[0]):
            Open := Progression.CanPlayPair(PairNumber)
            if (not Open?):
                Notify(Actor, StageThreeLocked)
                return false
        if (Member := player[Actor]):
            Allowed := Wings.CanUse(Member, Wing)
            if (Allowed?):
                return Wings.CanUseTeammate(Actor, Teammate)
            Notify(Actor, StageThreeOtherWing)
        false

    CanWorkLanterns(Actor : agent, Teammate : zodiac_teammate) : logic =
        Allowed := CanUseWing(Actor, zodiac_wing.Day, Teammate)
        if (not Allowed?):
            return false
        if (LanternsJoined?):
            Notify(Actor, BridgeSealGuide(ToSagittarius, GeminiSealed))
            return false
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        FolioReady := CanUseZodiacFolio(Actor, GeminiStudy)
        if (FolioReady?, Route := ToGemini?):
            return Route.CanRead(Actor)
        false

    CanWorkMeridian(Actor : agent, Teammate : zodiac_teammate) : logic =
        Allowed := CanUseWing(Actor, zodiac_wing.Night, Teammate)
        if (not Allowed?):
            return false
        if (SightingSealed?):
            Notify(Actor, BridgeSealGuide(ToGemini, SagittariusSealed))
            return false
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        FolioReady := CanUseZodiacFolio(Actor, SagittariusStudy)
        if (FolioReady?, Route := ToSagittarius?):
            return Route.CanRead(Actor)
        false

    ChangeDawn(Actor : agent) : void =
        Allowed := CanWorkLanterns(Actor, zodiac_teammate.Mechanist)
        if (Allowed?):
            set DawnTwin = NextZodiacOption(DawnTwin, TwinOptions.Length)
            RefreshLanterns()

    ChangeDusk(Actor : agent) : void =
        Allowed := CanWorkLanterns(Actor, zodiac_teammate.Mechanist)
        if (Allowed?):
            set DuskTwin = NextZodiacOption(DuskTwin, TwinOptions.Length)
            RefreshLanterns()

    JoinLanterns(Actor : agent) : void =
        Allowed := CanWorkLanterns(Actor, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        if (DawnTwin = CastorIndex, DuskTwin = PolluxIndex):
            set LanternsJoined = true
            SetZodiacControlPrompts(array{Gemini.Dawn, Gemini.Dusk, Gemini.JoinLanterns}, LanternsJoinedPrompt)
            WriteZodiacBoard(Gemini.Status, GeminiSealed)
            CheckPair(Actor, BridgeSealGuide(ToSagittarius, GeminiSealed))
        else:
            Notify(Actor, LanternsWrong)

    RefreshLanterns() : void =
        SetZodiacNextOptionPrompt(Gemini.Dawn, DawnLanternControl, DawnTwin, TwinOptions)
        SetZodiacNextOptionPrompt(Gemini.Dusk, DuskLanternControl, DuskTwin, TwinOptions)
        SetSelectionLamps(Gemini.DawnLamps, DawnTwin)
        SetSelectionLamps(Gemini.DuskLamps, DuskTwin)
        if (Dawn := TwinOptions[DawnTwin], Dusk := TwinOptions[DuskTwin]):
            WriteZodiacBoard(Gemini.Status, LanternStatus(Localize(Dawn), Localize(Dusk)))

    ChangeMetal(Actor : agent) : void =
        Allowed := CanWorkMeridian(Actor, zodiac_teammate.Mechanist)
        if (Allowed?):
            set SelectedMetal = NextZodiacOption(SelectedMetal, MetalOptions.Length)
            RefreshMeridian()

    ChangeElement(Actor : agent) : void =
        Allowed := CanWorkMeridian(Actor, zodiac_teammate.Mechanist)
        if (Allowed?):
            set SelectedElement = NextZodiacOption(SelectedElement, ElementOptions.Length)
            RefreshMeridian()

    SealSighting(Actor : agent) : void =
        Allowed := CanWorkMeridian(Actor, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        if (SelectedMetal = TinIndex, SelectedElement = FireIndex):
            set SightingSealed = true
            SetZodiacControlPrompts(array{Sagittarius.Metal, Sagittarius.Element, Sagittarius.SealSighting}, SightingSealedPrompt)
            WriteZodiacBoard(Sagittarius.Status, SagittariusSealed)
            CheckPair(Actor, BridgeSealGuide(ToGemini, SagittariusSealed))
        else:
            Notify(Actor, MeridianWrong)

    RefreshMeridian() : void =
        SetZodiacNextOptionPrompt(Sagittarius.Metal, MeridianMetalControl, SelectedMetal, MetalOptions)
        SetZodiacNextOptionPrompt(Sagittarius.Element, MeridianElementControl, SelectedElement, ElementOptions)
        SetSelectionLamps(Sagittarius.MetalLamps, SelectedMetal)
        SetSelectionLamps(Sagittarius.ElementLamps, SelectedElement)
        if (Metal := MetalOptions[SelectedMetal], Element := ElementOptions[SelectedElement]):
            WriteZodiacBoard(Sagittarius.Status, MeridianStatus(Localize(Metal), Localize(Element)))

    # Index zero is Unset. The first physical lamp represents option one.
    SetSelectionLamps(Lamps : []customizable_light_device, Selection : int) : void =
        for (Index -> Lamp : Lamps):
            if (Index + 1 = Selection):
                Lamp.TurnOn()
            else:
                Lamp.TurnOff()

    CheckPair(Actor : agent, WaitingForPartner : message) : void =
        if (not Ready? or PairCleared?):
            return
        if (LanternsJoined?, SightingSealed?):
            Starting := ExitFlow.Begin(Campaign, PairNumber)
            if (not Starting?):
                return
            if (Gemini.ExitLeaves.Length > 0 or Sagittarius.ExitLeaves.Length > 0):
                Feedback.Show(ZodiacGatesOpening, ?DisplayTime := 4.0)
                Revision := ExitFlow.RoundRevision
                spawn{OpenPairedExits(Actor, Revision)}
            else:
                FinishPairClear(Actor)
        else:
            Notify(Actor, WaitingForPartner)

    OpenPairedExits(Actor : agent, Revision : int)<suspends> : void =
        Opened := ExitFlow.OpenForRound(Revision, Gemini.ExitLeaves, Gemini.ExitBarrier, Sagittarius.ExitLeaves, Sagittarius.ExitBarrier)
        if (Opened?):
            FinishPairClear(Actor)

    FinishPairClear(Actor : agent) : void =
        Recipient := FindZodiacClearRecipient(GetPlayspace().GetPlayers(), Actor)
        Accepted := ExitFlow.Finish(Campaign, PairNumber, Sigils, Recipient)
        if (not Accepted?):
            return
        set PairCleared = true
        Gemini.ExitBarrier.Disable()
        Sagittarius.ExitBarrier.Disable()
        WriteZodiacBoard(Gemini.Status, GeminiCompleteStatus)
        WriteZodiacBoard(Sagittarius.Status, SagittariusCompleteStatus)
        Feedback.Show(StageThreeCleared, ?DisplayTime := 8.0)
        TriggerZodiacClear(StageCleared, Recipient)

    Notify<override>(Actor : agent, Text : message) : void =
        Feedback.Show(Actor, Text, ?DisplayTime := 5.0)

    NotifyPair<override>(Text : message) : void =
        Feedback.Show(Text, ?DisplayTime := 5.0)
