using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }
using { /Verse.org/Verse }

pair4_cancer_send := class(tag){}
pair4_cancer_codex := class(tag){}
pair4_cancer_inlet := class(tag){}
pair4_cancer_drain := class(tag){}
pair4_cancer_sealcistern := class(tag){}
pair4_cancer_status := class(tag){}
pair4_cancer_exitbarrier := class(tag){}
pair4_capricorn_send := class(tag){}
pair4_capricorn_codex := class(tag){}
pair4_capricorn_iron := class(tag){}
pair4_capricorn_tin := class(tag){}
pair4_capricorn_lead := class(tag){}
pair4_capricorn_ridge := class(tag){}
pair4_capricorn_scree := class(tag){}
pair4_capricorn_hoist := class(tag){}
pair4_capricorn_status := class(tag){}
pair4_capricorn_exitbarrier := class(tag){}
pair4_sigils := class(tag){}
pair4_stagecleared := class(tag){}

tide_cistern_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Inlet : button_device = button_device{}
    @editable
    var Drain : button_device = button_device{}
    @editable
    var SealCistern : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lights from level zero to level five, in gauge order.
    @editable
    GaugeLamps : []customizable_light_device = array{}
    # Place both optional props at their band-zero markers.
    @editable
    GaugePointer : []creative_prop = array{}
    @editable
    WaterSurface : []creative_prop = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

summit_winch_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Iron : button_device = button_device{}
    @editable
    var Tin : button_device = button_device{}
    @editable
    var Lead : button_device = button_device{}
    @editable
    var Ridge : button_device = button_device{}
    @editable
    var Scree : button_device = button_device{}
    @editable
    var Hoist : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lights in Iron, Tin, Lead order at the weight racks.
    @editable
    WeightLamps : []customizable_light_device = array{}
    # Optional lights in Ridge, Scree order at the anchor map.
    @editable
    AnchorLamps : []customizable_light_device = array{}
    # Place the two props in their lowered poses with the drum's local Y along the axle.
    @editable
    WinchDrum : []creative_prop = array{}
    @editable
    WinchLoad : []creative_prop = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

# The recovery identifies the pairing. The rooms, apparatuses and clue rules are prototypes.
CisternPage<localizes> : message = "Use the metal of Cancer's ruler at the inlet. Drain until the gauge holds at II. Then seal the cistern."
SendTidePagePrompt<localizes> : message = "Send the Tide page"
SendSummitPagePrompt<localizes> : message = "Send the Summit page"
SummitPage<localizes> : message = "Load the metal of Capricorn's ruler. Brace the path with a hook on each side of its line. Then hoist."
StageFourLocked<localizes> : message = "Clear Gemini and Sagittarius to open the fourth pair."
StageFourStudyUnavailable<localizes> : message = "Intermediate requires both Stage 4 Codex studies."
StageFourExpertUnavailable<localizes> : message = "Expert requires both registers and the signal relay in each wing."
StageFourOtherWing<localizes> : message = "Your co-op partner operates the other wing."
StageFourCleared<localizes> : message = "Stage 4 cleared. Cancer and Capricorn sigils collected. Both exits are open."
StageFourClearBoard<localizes> : message = "PAIR CLEARED\nBOTH EXITS OPEN"
StageFourUnset<localizes> : message = "Unset"
CisternInletControl<localizes> : message = "inlet"
CisternDrainPrompt<localizes>(Position : int) : message = "Set drain to {Position}"
SealCisternPrompt<localizes> : message = "Seal the cistern"
CisternSealedPrompt<localizes> : message = "Cistern sealed"
LoadIronPrompt<localizes> : message = "Load Iron"
LoadTinPrompt<localizes> : message = "Load Tin"
LoadLeadPrompt<localizes> : message = "Load Lead"
BraceRidgePrompt<localizes> : message = "Brace Ridge"
BraceScreePrompt<localizes> : message = "Brace Scree"
HoistWinchPrompt<localizes> : message = "Hoist the winch"
WinchHoistedPrompt<localizes> : message = "Winch hoisted"
CisternIron<localizes> : message = "Iron"
CisternTin<localizes> : message = "Tin"
CisternSilver<localizes> : message = "Silver"
SummitLead<localizes> : message = "Lead"
SummitRidge<localizes> : message = "Ridge"
SummitScree<localizes> : message = "Scree"
CisternStatus<localizes>(Metal : string, Drain : int, Level : int) : message = "INLET  {Metal}\nDRAIN  {Drain}\nLEVEL  {Level}"
SummitStatus<localizes>(Weight : string, Path : string) : message = "WEIGHT  {Weight}\nANCHOR  {Path}"
CisternWrong<localizes> : message = "The seal holds. Check the inlet's metal and the gauge level."
SummitNeedsWeight<localizes> : message = "Load a counterweight before bracing the path."
SummitWrong<localizes> : message = "The winch stays locked. Check the counterweight and both anchor hooks."
CancerSealed<localizes> : message = "Cancer sigil set. Both exits open when Capricorn hoists the winch."
CapricornSealed<localizes> : message = "Capricorn sigil set. Both exits open when Cancer seals the cistern."

house_of_twelve_stage_four := class(creative_device, codex_study_host):
    @editable
    Cancer : tide_cistern_devices = tide_cistern_devices{}
    @editable
    Capricorn : summit_winch_devices = summit_winch_devices{}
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

    PairNumber : int = 4
    InletMetals : []message = array{StageFourUnset, CisternIron, CisternTin, CisternSilver}
    InletBands : []int = array{0, 5, 1, 3}
    DrainPositions : int = 4
    SilverIndex : int = 3
    TargetBand : int = 2
    GaugeBandStepCm : float = 23.5
    WaterBandStepCm : float = 7.5
    WeightMetals : []message = array{StageFourUnset, CisternIron, CisternTin, SummitLead}
    LeadIndex : int = 3
    Paths : []message = array{StageFourUnset, SummitRidge, SummitScree}
    RidgeIndex : int = 1
    HoistTurnDegrees : float = -120.0
    HoistLiftCm : float = 68.0
    HoistSeconds : float = 0.95

    var Wings : zodiac_wing_roster = zodiac_wing_roster{}
    var Ready : logic = false
    var CancerStudy : ?zodiac_codex_study = false
    var CapricornStudy : ?zodiac_codex_study = false
    var ExpertBridge : ?zodiac_expert_bridge = false
    var ToCancer : ?zodiac_codex_route = false
    var ToCapricorn : ?zodiac_codex_route = false
    var InletIndex : int = 0
    var DrainIndex : int = 0
    var WeightIndex : int = 0
    var AnchorIndex : int = 0
    var CisternSealed : logic = false
    var WinchHoisted : logic = false
    var PairCleared : logic = false
    var GaugePointerHome : []zodiac_prop_pose = array{}
    var WaterSurfaceHome : []zodiac_prop_pose = array{}
    var WinchDrumHome : []zodiac_prop_pose = array{}
    var WinchLoadHome : []zodiac_prop_pose = array{}
    ExitFlow : zodiac_pair_exit_flow = zodiac_pair_exit_flow{}

    BindTaggedDevices() : void =
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_cancer_send), Bound := button_device[ObjectRef]):
            set Cancer.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_cancer_codex), Bound := billboard_device[ObjectRef]):
            set Cancer.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_cancer_inlet), Bound := button_device[ObjectRef]):
            set Cancer.Inlet = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_cancer_drain), Bound := button_device[ObjectRef]):
            set Cancer.Drain = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_cancer_sealcistern), Bound := button_device[ObjectRef]):
            set Cancer.SealCistern = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_cancer_status), Bound := billboard_device[ObjectRef]):
            set Cancer.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_cancer_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Cancer.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_send), Bound := button_device[ObjectRef]):
            set Capricorn.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_codex), Bound := billboard_device[ObjectRef]):
            set Capricorn.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_iron), Bound := button_device[ObjectRef]):
            set Capricorn.Iron = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_tin), Bound := button_device[ObjectRef]):
            set Capricorn.Tin = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_lead), Bound := button_device[ObjectRef]):
            set Capricorn.Lead = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_ridge), Bound := button_device[ObjectRef]):
            set Capricorn.Ridge = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_scree), Bound := button_device[ObjectRef]):
            set Capricorn.Scree = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_hoist), Bound := button_device[ObjectRef]):
            set Capricorn.Hoist = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_status), Bound := billboard_device[ObjectRef]):
            set Capricorn.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_capricorn_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Capricorn.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_feedback), Bound := hud_message_device[ObjectRef]):
            set Feedback = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_sigils), Bound := tracker_device[ObjectRef]):
            set Sigils = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair4_stagecleared), Bound := trigger_device[ObjectRef]):
            set StageCleared = Bound

    OnBegin<override>()<suspends> : void =
        BindTaggedDevices()
        StopRound()
        Revision := ExitFlow.RoundRevision
        if (GaugePointerHome.Length = 0):
            set GaugePointerHome = CaptureZodiacPropPoses(Cancer.GaugePointer)
        if (WaterSurfaceHome.Length = 0):
            set WaterSurfaceHome = CaptureZodiacPropPoses(Cancer.WaterSurface)
        if (WinchDrumHome.Length = 0):
            set WinchDrumHome = CaptureZodiacPropPoses(Capricorn.WinchDrum)
        if (WinchLoadHome.Length = 0):
            set WinchLoadHome = CaptureZodiacPropPoses(Capricorn.WinchLoad)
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
            Cancer.Inlet.InteractedWithEvent.Subscribe(ChangeInlet),
            Cancer.Drain.InteractedWithEvent.Subscribe(ChangeDrain),
            Cancer.SealCistern.InteractedWithEvent.Subscribe(SealCistern),
            Capricorn.Iron.InteractedWithEvent.Subscribe(LoadIron),
            Capricorn.Tin.InteractedWithEvent.Subscribe(LoadTin),
            Capricorn.Lead.InteractedWithEvent.Subscribe(LoadLead),
            Capricorn.Ridge.InteractedWithEvent.Subscribe(BraceRidge),
            Capricorn.Scree.InteractedWithEvent.Subscribe(BraceScree),
            Capricorn.Hoist.InteractedWithEvent.Subscribe(Hoist)
        }
        set Ready = true

    OnEnd<override>() : void =
        StopRound()

    StopRound() : void =
        set Ready = false
        ExitFlow.Stop()
        StopZodiacEvidence(CancerStudy, CapricornStudy, ExpertBridge)
        set CancerStudy = false
        set CapricornStudy = false
        set ExpertBridge = false
        if (Route := ToCancer?):
            Route.Stop()
            set ToCancer = false
        if (Route := ToCapricorn?):
            Route.Stop()
            set ToCapricorn = false

    ResetPuzzle() : void =
        set InletIndex = 0
        set DrainIndex = 0
        set WeightIndex = 0
        set AnchorIndex = 0
        set CisternSealed = false
        set WinchHoisted = false
        set PairCleared = false
        ExitFlow.RestoreExits(Cancer.ExitLeaves, Cancer.ExitBarrier, Capricorn.ExitLeaves, Capricorn.ExitBarrier)
        Cancer.Bridge.Reset()
        Capricorn.Bridge.Reset()
        Cancer.SealCistern.SetInteractionText(SealCisternPrompt)
        Capricorn.Iron.SetInteractionText(LoadIronPrompt)
        Capricorn.Tin.SetInteractionText(LoadTinPrompt)
        Capricorn.Lead.SetInteractionText(LoadLeadPrompt)
        Capricorn.Ridge.SetInteractionText(BraceRidgePrompt)
        Capricorn.Scree.SetInteractionText(BraceScreePrompt)
        Capricorn.Hoist.SetInteractionText(HoistWinchPrompt)
        RefreshCistern()
        RestoreZodiacPropPoses(WinchDrumHome)
        RestoreZodiacPropPoses(WinchLoadHome)
        RefreshSummit()

    PrepareEvidence(Mode : stage_one_difficulty) : logic =
        for (Devices : Cancer.Study):
            Devices.Disable()
        for (Devices : Capricorn.Study):
            Devices.Disable()
        for (Devices : Cancer.Expert):
            Devices.Hide()
        for (Devices : Capricorn.Expert):
            Devices.Hide()

        if (Mode = stage_one_difficulty.Easy):
            return true
        if (Mode = stage_one_difficulty.Intermediate):
            if (DayDevices := Cancer.Study[0], NightDevices := Capricorn.Study[0]):
                DayStudy := MakeCancerStudy(Self, DayDevices)
                NightStudy := MakeCapricornStudy(Self, NightDevices)
                set CancerStudy = option{DayStudy}
                set CapricornStudy = option{NightStudy}
                DayStudy.SetUp()
                NightStudy.SetUp()
                return true
            ShowUnavailable(StageFourStudyUnavailable)
            return false

        if (DayDevices := Cancer.Expert[0], NightDevices := Capricorn.Expert[0]):
            Bridge := MakeStageFourExpertBridge(Self, DayDevices, NightDevices)
            set ExpertBridge = option{Bridge}
            Cancer.Bridge.Send.Disable()
            Capricorn.Bridge.Send.Disable()
            Cancer.Bridge.Incoming.HideText()
            Capricorn.Bridge.Incoming.HideText()
            Bridge.SetUp()
            return true
        ShowUnavailable(StageFourExpertUnavailable)
        false

    SetUpCodex() : void =
        CisternRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Night, Capricorn.Bridge, Cancer.Bridge, CisternPage, CapricornStudy)
        SummitRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Day, Cancer.Bridge, Capricorn.Bridge, SummitPage, CancerStudy)
        set ToCancer = option{CisternRoute}
        set ToCapricorn = option{SummitRoute}
        CisternRoute.SetUp(SendTidePagePrompt)
        SummitRoute.SetUp(SendSummitPagePrompt)

    ShowUnavailable(Text : message) : void =
        WriteZodiacBoard(Cancer.Status, Text)
        WriteZodiacBoard(Capricorn.Status, Text)
        WriteZodiacBoard(Cancer.Bridge.Incoming, Text)
        WriteZodiacBoard(Capricorn.Bridge.Incoming, Text)

    AssignPlayer(Member : player) : void =
        Wings.Assign(Member)
        ExitFlow.AssignStandaloneTracker(Sigils, Member, PairCleared)

    RemovePlayer(Member : player) : void =
        Wings.Remove(Member)

    CanUseWing<override>(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        if (PairCleared?):
            Notify(Actor, StageFourCleared)
            return false
        if (not Ready?):
            return false
        if (Progression := Campaign[0]):
            Open := Progression.CanPlayPair(PairNumber)
            if (not Open?):
                Notify(Actor, StageFourLocked)
                return false
        if (Member := player[Actor]):
            Allowed := Wings.CanUse(Member, Wing)
            if (Allowed?):
                return Wings.CanUseTeammate(Actor, Teammate)
            Notify(Actor, StageFourOtherWing)
        false

    CanWorkCistern(Actor : agent, Teammate : zodiac_teammate) : logic =
        Allowed := CanUseWing(Actor, zodiac_wing.Day, Teammate)
        if (not Allowed?):
            return false
        if (CisternSealed?):
            Notify(Actor, BridgeSealGuide(ToCapricorn, CancerSealed))
            return false
        return CanUseEvidence(Actor, CancerStudy, ToCancer)

    CanWorkSummit(Actor : agent, Teammate : zodiac_teammate) : logic =
        Allowed := CanUseWing(Actor, zodiac_wing.Night, Teammate)
        if (not Allowed?):
            return false
        if (WinchHoisted?):
            Notify(Actor, BridgeSealGuide(ToCancer, CapricornSealed))
            return false
        return CanUseEvidence(Actor, CapricornStudy, ToCapricorn)

    CanUseEvidence(Actor : agent, Study : ?zodiac_codex_study, Route : ?zodiac_codex_route) : logic =
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        FolioReady := CanUseZodiacFolio(Actor, Study)
        if (FolioReady?, Incoming := Route?):
            return Incoming.CanRead(Actor)
        false

    ChangeInlet(Actor : agent) : void =
        Allowed := CanWorkCistern(Actor, zodiac_teammate.Mechanist)
        if (Allowed?):
            set InletIndex = NextZodiacOption(InletIndex, InletMetals.Length)
            RefreshCistern()

    ChangeDrain(Actor : agent) : void =
        Allowed := CanWorkCistern(Actor, zodiac_teammate.Mechanist)
        if (Allowed?):
            set DrainIndex = NextZodiacOption(DrainIndex, DrainPositions)
            RefreshCistern()

    SealCistern(Actor : agent) : void =
        Allowed := CanWorkCistern(Actor, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        Level := ReadGauge()
        if (InletIndex = SilverIndex, Level = TargetBand):
            set CisternSealed = true
            SetZodiacControlPrompts(array{Cancer.Inlet, Cancer.Drain, Cancer.SealCistern}, CisternSealedPrompt)
            WriteZodiacBoard(Cancer.Status, CancerSealed)
            CheckPair(Actor, BridgeSealGuide(ToCapricorn, CancerSealed))
        else:
            Notify(Actor, CisternWrong)

    ReadGauge() : int =
        if (Bands := InletBands[InletIndex]):
            Remaining := Bands - DrainIndex
            if (Remaining > 0):
                return Remaining
        0

    RefreshCistern() : void =
        SetZodiacNextOptionPrompt(Cancer.Inlet, CisternInletControl, InletIndex, InletMetals)
        NextDrain := NextZodiacOption(DrainIndex, DrainPositions)
        Cancer.Drain.SetInteractionText(CisternDrainPrompt(NextDrain))
        Level := ReadGauge()
        SetStageFourLamp(Cancer.GaugeLamps, Level)
        RefreshTideProps(Level)
        if (Metal := InletMetals[InletIndex]):
            WriteZodiacBoard(Cancer.Status, CisternStatus(Localize(Metal), DrainIndex, Level))

    RefreshTideProps(Level : int) : void =
        Band := Level * 1.0
        for (Pose : GaugePointerHome):
            SetTidePropHeight(Pose, Band * GaugeBandStepCm, true)
        for (Pose : WaterSurfaceHome):
            if (Level = 0):
                SetTidePropHeight(Pose, 0.0, false)
            else:
                SetTidePropHeight(Pose, Band * WaterBandStepCm, true)

    # Snap from the placed zero pose so rapid inputs and resets cannot accumulate height.
    SetTidePropHeight(Pose : zodiac_prop_pose, Height : float, Visible : logic) : void =
        Prop := Pose.Prop
        if (Prop.IsValid[]):
            Target := Pose.Rest.Translation + vector3{Z := Height}
            if (Prop.TeleportTo[Target, Pose.Rest.Rotation]):
                if (Visible?):
                    Prop.Show()
                    return
            Prop.Hide()

    LoadIron(Actor : agent) : void =
        LoadWeight(Actor, 1)

    LoadTin(Actor : agent) : void =
        LoadWeight(Actor, 2)

    LoadLead(Actor : agent) : void =
        LoadWeight(Actor, LeadIndex)

    LoadWeight(Actor : agent, Weight : int) : void =
        Allowed := CanWorkSummit(Actor, zodiac_teammate.Mechanist)
        if (Allowed?, Weight <> WeightIndex):
            set WeightIndex = Weight
            # A changed load releases the previous anchor latch.
            set AnchorIndex = 0
            RefreshSummit()

    BraceRidge(Actor : agent) : void =
        BracePath(Actor, RidgeIndex)

    BraceScree(Actor : agent) : void =
        BracePath(Actor, 2)

    BracePath(Actor : agent, Anchor : int) : void =
        Allowed := CanWorkSummit(Actor, zodiac_teammate.Mechanist)
        if (not Allowed?):
            return
        if (WeightIndex = 0):
            Notify(Actor, SummitNeedsWeight)
            return
        set AnchorIndex = Anchor
        RefreshSummit()

    Hoist(Actor : agent) : void =
        Allowed := CanWorkSummit(Actor, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        if (WeightIndex = LeadIndex, AnchorIndex = RidgeIndex):
            set WinchHoisted = true
            Controls := array{Capricorn.Iron, Capricorn.Tin, Capricorn.Lead, Capricorn.Ridge, Capricorn.Scree, Capricorn.Hoist}
            SetZodiacControlPrompts(Controls, WinchHoistedPrompt)
            WriteZodiacBoard(Capricorn.Status, CapricornSealed)
            if (WinchDrumHome.Length > 0 or WinchLoadHome.Length > 0):
                Revision := ExitFlow.RoundRevision
                spawn{AnimateSummitWinch(Revision)}
            CheckPair(Actor, BridgeSealGuide(ToCancer, CapricornSealed))
        else:
            Notify(Actor, SummitWrong)

    AnimateSummitWinch(Revision : int)<suspends> : void =
        if (Revision = ExitFlow.RoundRevision):
            race:
                ExitFlow.RoundStopped.Await()
                AnimateWinchParts(Revision)

    AnimateWinchParts(Revision : int)<suspends> : void =
        sync:
            MoveWinchParts(WinchDrumHome, 0.0, HoistTurnDegrees, Revision)
            MoveWinchParts(WinchLoadHome, HoistLiftCm, 0.0, Revision)

    MoveWinchParts(Poses : []zodiac_prop_pose, Lift : float, Angle : float, Revision : int)<suspends> : void =
        for (Pose : Poses):
            Part := Pose.Prop
            if (Revision = ExitFlow.RoundRevision, Part.IsValid[]):
                Destination := Pose.Rest.Translation + vector3{Z := Lift}
                Orientation := Pose.Rest.Rotation.ApplyLocalRotationY(DegreesToRadians(Angle))
                Result := Part.MoveTo(Destination, Orientation, HoistSeconds)
                if (Result = move_to_result.WillNotReachDestination, Revision = ExitFlow.RoundRevision, Part.IsValid[]):
                    if (Part.TeleportTo[Destination, Orientation]):
                        Part.Show()

    RefreshSummit() : void =
        SetStageFourLamp(Capricorn.WeightLamps, WeightIndex - 1)
        SetStageFourLamp(Capricorn.AnchorLamps, AnchorIndex - 1)
        if (Weight := WeightMetals[WeightIndex], Path := Paths[AnchorIndex]):
            WriteZodiacBoard(Capricorn.Status, SummitStatus(Localize(Weight), Localize(Path)))

    SetStageFourLamp(Lamps : []customizable_light_device, ActiveIndex : int) : void =
        for (Index -> Lamp : Lamps):
            if (Index = ActiveIndex):
                Lamp.TurnOn()
            else:
                Lamp.TurnOff()

    CheckPair(Actor : agent, WaitingForPartner : message) : void =
        if (not Ready? or PairCleared?):
            return
        if (CisternSealed?, WinchHoisted?):
            Starting := ExitFlow.Begin(Campaign, PairNumber)
            if (not Starting?):
                return
            if (Cancer.ExitLeaves.Length > 0 or Capricorn.ExitLeaves.Length > 0):
                Feedback.Show(ZodiacGatesOpening, ?DisplayTime := 4.0)
                Revision := ExitFlow.RoundRevision
                spawn{OpenPairedExits(Actor, Revision)}
            else:
                FinishPairClear(Actor)
        else:
            Notify(Actor, WaitingForPartner)

    OpenPairedExits(Actor : agent, Revision : int)<suspends> : void =
        Opened := ExitFlow.OpenForRound(Revision, Cancer.ExitLeaves, Cancer.ExitBarrier, Capricorn.ExitLeaves, Capricorn.ExitBarrier)
        if (Opened?):
            FinishPairClear(Actor)

    FinishPairClear(Actor : agent) : void =
        Recipient := FindZodiacClearRecipient(GetPlayspace().GetPlayers(), Actor)
        Accepted := ExitFlow.Finish(Campaign, PairNumber, Sigils, Recipient)
        if (not Accepted?):
            return
        set PairCleared = true
        Cancer.ExitBarrier.Disable()
        Capricorn.ExitBarrier.Disable()
        WriteZodiacBoard(Cancer.Status, StageFourClearBoard)
        WriteZodiacBoard(Capricorn.Status, StageFourClearBoard)
        Feedback.Show(StageFourCleared, ?DisplayTime := 8.0)
        TriggerZodiacClear(StageCleared, Recipient)

    Notify<override>(Actor : agent, Text : message) : void =
        Feedback.Show(Actor, Text, ?DisplayTime := 5.0)

    NotifyPair<override>(Text : message) : void =
        Feedback.Show(Text, ?DisplayTime := 5.0)
