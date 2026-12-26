using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }
using { /Verse.org/Verse }

pair5_leo_send := class(tag){}
pair5_leo_codex := class(tag){}
pair5_leo_mirror := class(tag){}
pair5_leo_lens := class(tag){}
pair5_leo_focus := class(tag){}
pair5_leo_status := class(tag){}
pair5_leo_exitbarrier := class(tag){}
pair5_aquarius_send := class(tag){}
pair5_aquarius_codex := class(tag){}
pair5_aquarius_vent := class(tag){}
pair5_aquarius_flume := class(tag){}
pair5_aquarius_prime := class(tag){}
pair5_aquarius_status := class(tag){}
pair5_aquarius_exitbarrier := class(tag){}
pair5_sigils := class(tag){}
pair5_stagecleared := class(tag){}

sun_gallery_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Mirror : button_device = button_device{}
    @editable
    var Lens : button_device = button_device{}
    @editable
    var Focus : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lights in East, Zenith, West order.
    @editable
    MirrorLamps : []customizable_light_device = array{}
    # Optional lights in Amber, Clear, Violet order.
    @editable
    LensLamps : []customizable_light_device = array{}
    # Place the mirror facing the pedestal approach and the marker around the Clear sample.
    @editable
    MirrorProp : []creative_prop = array{}
    @editable
    LensMarker : []creative_prop = array{}
    @editable
    FocusedLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

windwell_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Vent : button_device = button_device{}
    @editable
    var Flume : button_device = button_device{}
    @editable
    var Prime : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lights in Low, Middle, High order.
    @editable
    VentLamps : []customizable_light_device = array{}
    # Optional lights in Left, Center, Right order.
    @editable
    FlumeLamps : []customizable_light_device = array{}
    # Place the shutter in its closed pose and the trace on the Center channel.
    @editable
    VentShutter : []creative_prop = array{}
    @editable
    FlumeTrace : []creative_prop = array{}
    @editable
    PrimedFlow : []creative_prop = array{}
    @editable
    PrimedLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

# The handoff identifies the pairing. Both rooms and the evidence below are prototypes.
SunGalleryPage<localizes> : message = "Aim for the station of the shortest shadow. Choose the lens that casts a full disk. Focus the beam."
SendSunGalleryPagePrompt<localizes> : message = "Send the Sun Gallery page"
SendWindwellPagePrompt<localizes> : message = "Send the Windwell page"
WindwellPage<localizes> : message = "Open the vent for the Water-Bearer's element. Route the flow under two arches, then prime the well."
StageFiveLocked<localizes> : message = "Clear Cancer and Capricorn to open the fifth pair."
StageFiveStudyUnavailable<localizes> : message = "Intermediate requires both Stage 5 Codex studies."
StageFiveExpertUnavailable<localizes> : message = "Expert requires both registers and the signal relay in each wing."
StageFiveWrongWing<localizes> : message = "Your co-op partner operates the other wing."
StageFiveCleared<localizes> : message = "Stage 5 cleared. Leo and Aquarius sigils collected. Both exits are open."
StageFiveClearBoard<localizes> : message = "PAIR CLEARED\nBOTH EXITS OPEN"
StageFiveUnset<localizes> : message = "Unset"
GalleryMirrorControl<localizes> : message = "mirror"
GalleryLensControl<localizes> : message = "lens"
WindwellVentControl<localizes> : message = "vent"
WindwellFlumeControl<localizes> : message = "flume"
FocusBeamPrompt<localizes> : message = "Focus the beam"
PrimeWellPrompt<localizes> : message = "Prime the well"
BeamFocusedPrompt<localizes> : message = "Beam focused"
WellPrimedPrompt<localizes> : message = "Well primed"
GalleryEast<localizes> : message = "East"
GalleryZenith<localizes> : message = "Zenith"
GalleryWest<localizes> : message = "West"
GalleryAmber<localizes> : message = "Amber"
GalleryClear<localizes> : message = "Clear"
GalleryViolet<localizes> : message = "Violet"
WindwellLow<localizes> : message = "Low"
WindwellMiddle<localizes> : message = "Middle"
WindwellHigh<localizes> : message = "High"
WindwellLeft<localizes> : message = "Left"
WindwellCenter<localizes> : message = "Center"
WindwellRight<localizes> : message = "Right"
GalleryStatus<localizes>(Mirror : string, Lens : string) : message = "MIRROR  {Mirror}\nLENS  {Lens}"
WindwellStatus<localizes>(Vent : string, Flume : string) : message = "VENT  {Vent}\nFLUME  {Flume}"
GalleryWrong<localizes> : message = "The beam misses the seal. Check the mirror station and the lens image."
WindwellWrong<localizes> : message = "The well stays unprimed. Check the vent and the flume's arches."
LeoFocused<localizes> : message = "Leo sigil set. Both exits open when Aquarius primes the well."
AquariusPrimed<localizes> : message = "Aquarius sigil set. Both exits open when Leo focuses the beam."

house_of_twelve_stage_five := class(creative_device, codex_study_host):
    @editable
    Leo : sun_gallery_devices = sun_gallery_devices{}
    @editable
    Aquarius : windwell_devices = windwell_devices{}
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

    PairNumber : int = 5
    MirrorOptions : []message = array{StageFiveUnset, GalleryEast, GalleryZenith, GalleryWest}
    LensOptions : []message = array{StageFiveUnset, GalleryAmber, GalleryClear, GalleryViolet}
    MirrorYawDegrees : []float = array{180.0, -24.0, 0.0, 24.0}
    LensMarkerOffsetCm : []float = array{0.0, -132.0, 0.0, 132.0}
    VentOptions : []message = array{StageFiveUnset, WindwellLow, WindwellMiddle, WindwellHigh}
    FlumeOptions : []message = array{StageFiveUnset, WindwellLeft, WindwellCenter, WindwellRight}
    VentShutterLiftCm : []float = array{0.0, 14.0, 28.0, 42.0}
    FlumeTraceOffsetCm : []float = array{0.0, -124.0, 0.0, 124.0}
    ZenithIndex : int = 2
    ClearIndex : int = 2
    HighIndex : int = 3
    CenterIndex : int = 2

    var Wings : zodiac_wing_roster = zodiac_wing_roster{}
    var Ready : logic = false
    var LeoStudy : ?zodiac_codex_study = false
    var AquariusStudy : ?zodiac_codex_study = false
    var ExpertBridge : ?zodiac_expert_bridge = false
    var ToLeo : ?zodiac_codex_route = false
    var ToAquarius : ?zodiac_codex_route = false
    var MirrorIndex : int = 0
    var LensIndex : int = 0
    var VentIndex : int = 0
    var FlumeIndex : int = 0
    var BeamFocused : logic = false
    var WellPrimed : logic = false
    var PairCleared : logic = false
    var MirrorHome : []zodiac_prop_pose = array{}
    var LensMarkerHome : []zodiac_prop_pose = array{}
    var VentShutterHome : []zodiac_prop_pose = array{}
    var FlumeTraceHome : []zodiac_prop_pose = array{}
    ExitFlow : zodiac_pair_exit_flow = zodiac_pair_exit_flow{}

    BindTaggedDevices() : void =
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_leo_send), Bound := button_device[ObjectRef]):
            set Leo.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_leo_codex), Bound := billboard_device[ObjectRef]):
            set Leo.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_leo_mirror), Bound := button_device[ObjectRef]):
            set Leo.Mirror = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_leo_lens), Bound := button_device[ObjectRef]):
            set Leo.Lens = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_leo_focus), Bound := button_device[ObjectRef]):
            set Leo.Focus = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_leo_status), Bound := billboard_device[ObjectRef]):
            set Leo.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_leo_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Leo.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_aquarius_send), Bound := button_device[ObjectRef]):
            set Aquarius.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_aquarius_codex), Bound := billboard_device[ObjectRef]):
            set Aquarius.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_aquarius_vent), Bound := button_device[ObjectRef]):
            set Aquarius.Vent = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_aquarius_flume), Bound := button_device[ObjectRef]):
            set Aquarius.Flume = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_aquarius_prime), Bound := button_device[ObjectRef]):
            set Aquarius.Prime = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_aquarius_status), Bound := billboard_device[ObjectRef]):
            set Aquarius.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_aquarius_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Aquarius.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_feedback), Bound := hud_message_device[ObjectRef]):
            set Feedback = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_sigils), Bound := tracker_device[ObjectRef]):
            set Sigils = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair5_stagecleared), Bound := trigger_device[ObjectRef]):
            set StageCleared = Bound

    OnBegin<override>()<suspends> : void =
        BindTaggedDevices()
        StopRound()
        Revision := ExitFlow.RoundRevision
        if (MirrorHome.Length = 0):
            set MirrorHome = CaptureZodiacPropPoses(Leo.MirrorProp)
        if (LensMarkerHome.Length = 0):
            set LensMarkerHome = CaptureZodiacPropPoses(Leo.LensMarker)
        if (VentShutterHome.Length = 0):
            set VentShutterHome = CaptureZodiacPropPoses(Aquarius.VentShutter)
        if (FlumeTraceHome.Length = 0):
            set FlumeTraceHome = CaptureZodiacPropPoses(Aquarius.FlumeTrace)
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
            Leo.Mirror.InteractedWithEvent.Subscribe(ChangeMirror),
            Leo.Lens.InteractedWithEvent.Subscribe(ChangeLens),
            Leo.Focus.InteractedWithEvent.Subscribe(FocusBeam),
            Aquarius.Vent.InteractedWithEvent.Subscribe(ChangeVent),
            Aquarius.Flume.InteractedWithEvent.Subscribe(ChangeFlume),
            Aquarius.Prime.InteractedWithEvent.Subscribe(PrimeWell)
        }
        set Ready = true

    OnEnd<override>() : void =
        StopRound()

    StopRound() : void =
        set Ready = false
        ExitFlow.Stop()
        StopZodiacEvidence(LeoStudy, AquariusStudy, ExpertBridge)
        set LeoStudy = false
        set AquariusStudy = false
        set ExpertBridge = false
        if (Route := ToLeo?):
            Route.Stop()
            set ToLeo = false
        if (Route := ToAquarius?):
            Route.Stop()
            set ToAquarius = false

    ResetPuzzle() : void =
        set MirrorIndex = 0
        set LensIndex = 0
        set VentIndex = 0
        set FlumeIndex = 0
        set BeamFocused = false
        set WellPrimed = false
        set PairCleared = false
        ExitFlow.RestoreExits(Leo.ExitLeaves, Leo.ExitBarrier, Aquarius.ExitLeaves, Aquarius.ExitBarrier)
        Leo.Bridge.Reset()
        Aquarius.Bridge.Reset()
        Leo.Focus.SetInteractionText(FocusBeamPrompt)
        Aquarius.Prime.SetInteractionText(PrimeWellPrompt)
        RefreshGallery()
        RefreshWindwell()
        SetZodiacPropsVisible(Aquarius.PrimedFlow, false)
        for (Lamp : Leo.FocusedLamps):
            Lamp.TurnOff()
        for (Lamp : Aquarius.PrimedLamps):
            Lamp.TurnOff()

    PrepareEvidence(Mode : stage_one_difficulty) : logic =
        for (Devices : Leo.Study):
            Devices.Disable()
        for (Devices : Aquarius.Study):
            Devices.Disable()
        for (Devices : Leo.Expert):
            Devices.Hide()
        for (Devices : Aquarius.Expert):
            Devices.Hide()

        if (Mode = stage_one_difficulty.Easy):
            return true
        if (Mode = stage_one_difficulty.Intermediate):
            if (DayDevices := Leo.Study[0], NightDevices := Aquarius.Study[0]):
                DayStudy := MakeLeoStudy(Self, DayDevices)
                NightStudy := MakeAquariusStudy(Self, NightDevices)
                set LeoStudy = option{DayStudy}
                set AquariusStudy = option{NightStudy}
                DayStudy.SetUp()
                NightStudy.SetUp()
                return true
            ShowUnavailable(StageFiveStudyUnavailable)
            return false

        if (DayDevices := Leo.Expert[0], NightDevices := Aquarius.Expert[0]):
            Bridge := MakeStageFiveExpertBridge(Self, DayDevices, NightDevices)
            set ExpertBridge = option{Bridge}
            Leo.Bridge.Send.Disable()
            Aquarius.Bridge.Send.Disable()
            Leo.Bridge.Incoming.HideText()
            Aquarius.Bridge.Incoming.HideText()
            Bridge.SetUp()
            return true
        ShowUnavailable(StageFiveExpertUnavailable)
        false

    SetUpCodex() : void =
        GalleryRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Night, Aquarius.Bridge, Leo.Bridge, SunGalleryPage, AquariusStudy)
        WellRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Day, Leo.Bridge, Aquarius.Bridge, WindwellPage, LeoStudy)
        set ToLeo = option{GalleryRoute}
        set ToAquarius = option{WellRoute}
        GalleryRoute.SetUp(SendSunGalleryPagePrompt)
        WellRoute.SetUp(SendWindwellPagePrompt)

    ShowUnavailable(Text : message) : void =
        WriteZodiacBoard(Leo.Status, Text)
        WriteZodiacBoard(Aquarius.Status, Text)
        WriteZodiacBoard(Leo.Bridge.Incoming, Text)
        WriteZodiacBoard(Aquarius.Bridge.Incoming, Text)

    AssignPlayer(Member : player) : void =
        Wings.Assign(Member)
        ExitFlow.AssignStandaloneTracker(Sigils, Member, PairCleared)

    RemovePlayer(Member : player) : void =
        Wings.Remove(Member)

    CanUseWing<override>(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        if (PairCleared?):
            Notify(Actor, StageFiveCleared)
            return false
        if (not Ready?):
            return false
        if (Progression := Campaign[0]):
            Open := Progression.CanPlayPair(PairNumber)
            if (not Open?):
                Notify(Actor, StageFiveLocked)
                return false
        if (Member := player[Actor]):
            Allowed := Wings.CanUse(Member, Wing)
            if (Allowed?):
                return Wings.CanUseTeammate(Actor, Teammate)
            Notify(Actor, StageFiveWrongWing)
        false

    CanWork(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate, Solved : logic, Waiting : message, Study : ?zodiac_codex_study, Route : ?zodiac_codex_route) : logic =
        Allowed := CanUseWing(Actor, Wing, Teammate)
        if (not Allowed?):
            return false
        if (Solved?):
            if (Wing = zodiac_wing.Day):
                Notify(Actor, BridgeSealGuide(ToAquarius, Waiting))
            else:
                Notify(Actor, BridgeSealGuide(ToLeo, Waiting))
            return false
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        FolioReady := CanUseZodiacFolio(Actor, Study)
        if (FolioReady?, Incoming := Route?):
            return Incoming.CanRead(Actor)
        false

    ChangeMirror(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Day, zodiac_teammate.Mechanist, BeamFocused, LeoFocused, LeoStudy, ToLeo)
        if (Allowed?):
            set MirrorIndex = NextZodiacOption(MirrorIndex, MirrorOptions.Length)
            RefreshGallery()

    ChangeLens(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Day, zodiac_teammate.Mechanist, BeamFocused, LeoFocused, LeoStudy, ToLeo)
        if (Allowed?):
            set LensIndex = NextZodiacOption(LensIndex, LensOptions.Length)
            RefreshGallery()

    FocusBeam(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Day, zodiac_teammate.Keeper, BeamFocused, LeoFocused, LeoStudy, ToLeo)
        if (not Allowed?):
            return
        if (MirrorIndex = ZenithIndex, LensIndex = ClearIndex):
            set BeamFocused = true
            SetZodiacControlPrompts(array{Leo.Mirror, Leo.Lens, Leo.Focus}, BeamFocusedPrompt)
            WriteZodiacBoard(Leo.Status, LeoFocused)
            for (Lamp : Leo.FocusedLamps):
                Lamp.TurnOn()
            CheckPair(Actor, BridgeSealGuide(ToAquarius, LeoFocused))
        else:
            Notify(Actor, GalleryWrong)

    ChangeVent(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Night, zodiac_teammate.Mechanist, WellPrimed, AquariusPrimed, AquariusStudy, ToAquarius)
        if (Allowed?):
            set VentIndex = NextZodiacOption(VentIndex, VentOptions.Length)
            RefreshWindwell()

    ChangeFlume(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Night, zodiac_teammate.Mechanist, WellPrimed, AquariusPrimed, AquariusStudy, ToAquarius)
        if (Allowed?):
            set FlumeIndex = NextZodiacOption(FlumeIndex, FlumeOptions.Length)
            RefreshWindwell()

    PrimeWell(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Night, zodiac_teammate.Keeper, WellPrimed, AquariusPrimed, AquariusStudy, ToAquarius)
        if (not Allowed?):
            return
        if (VentIndex = HighIndex, FlumeIndex = CenterIndex):
            set WellPrimed = true
            SetZodiacControlPrompts(array{Aquarius.Vent, Aquarius.Flume, Aquarius.Prime}, WellPrimedPrompt)
            WriteZodiacBoard(Aquarius.Status, AquariusPrimed)
            SetZodiacPropsVisible(Aquarius.PrimedFlow, true)
            for (Lamp : Aquarius.PrimedLamps):
                Lamp.TurnOn()
            CheckPair(Actor, BridgeSealGuide(ToLeo, AquariusPrimed))
        else:
            Notify(Actor, WindwellWrong)

    RefreshGallery() : void =
        SetZodiacNextOptionPrompt(Leo.Mirror, GalleryMirrorControl, MirrorIndex, MirrorOptions)
        SetZodiacNextOptionPrompt(Leo.Lens, GalleryLensControl, LensIndex, LensOptions)
        SetSelection(Leo.MirrorLamps, MirrorIndex)
        SetSelection(Leo.LensLamps, LensIndex)
        RefreshGalleryProps()
        if (Station := MirrorOptions[MirrorIndex], Filter := LensOptions[LensIndex]):
            WriteZodiacBoard(Leo.Status, GalleryStatus(Localize(Station), Localize(Filter)))

    RefreshGalleryProps() : void =
        if (Yaw := MirrorYawDegrees[MirrorIndex]):
            for (Pose : MirrorHome):
                Orientation := Pose.Rest.Rotation.ApplyLocalRotationZ(DegreesToRadians(Yaw))
                SetZodiacPropDisplayPose(Pose.Prop, Pose.Rest.Translation, Orientation, true)
        if (Offset := LensMarkerOffsetCm[LensIndex]):
            SetHorizontalMarker(LensMarkerHome, Offset, LensIndex)

    SetHorizontalMarker(Poses : []zodiac_prop_pose, Offset : float, Selection : int) : void =
        for (Pose : Poses):
            Base := Pose.Rest
            if (Selection = 0):
                SetZodiacPropDisplayPose(Pose.Prop, Base.Translation, Base.Rotation, false)
            else:
                Shift := Base.Rotation.RotateVector(vector3{X := Offset})
                SetZodiacPropDisplayPose(Pose.Prop, Base.Translation + Shift, Base.Rotation, true)

    RefreshWindwell() : void =
        SetZodiacNextOptionPrompt(Aquarius.Vent, WindwellVentControl, VentIndex, VentOptions)
        SetZodiacNextOptionPrompt(Aquarius.Flume, WindwellFlumeControl, FlumeIndex, FlumeOptions)
        SetSelection(Aquarius.VentLamps, VentIndex)
        SetSelection(Aquarius.FlumeLamps, FlumeIndex)
        if (Lift := VentShutterLiftCm[VentIndex]):
            for (Pose : VentShutterHome):
                Position := Pose.Rest.Translation + vector3{Z := Lift}
                SetZodiacPropDisplayPose(Pose.Prop, Position, Pose.Rest.Rotation, true)
        if (Offset := FlumeTraceOffsetCm[FlumeIndex]):
            SetHorizontalMarker(FlumeTraceHome, Offset, FlumeIndex)
        if (Height := VentOptions[VentIndex], Channel := FlumeOptions[FlumeIndex]):
            WriteZodiacBoard(Aquarius.Status, WindwellStatus(Localize(Height), Localize(Channel)))

    SetSelection(Lamps : []customizable_light_device, Selection : int) : void =
        for (Index -> Lamp : Lamps):
            if (Index + 1 = Selection):
                Lamp.TurnOn()
            else:
                Lamp.TurnOff()

    CheckPair(Actor : agent, WaitingForPartner : message) : void =
        if (not Ready? or PairCleared?):
            return
        if (BeamFocused?, WellPrimed?):
            Starting := ExitFlow.Begin(Campaign, PairNumber)
            if (not Starting?):
                return
            if (Leo.ExitLeaves.Length > 0 or Aquarius.ExitLeaves.Length > 0):
                Feedback.Show(ZodiacGatesOpening, ?DisplayTime := 4.0)
                Revision := ExitFlow.RoundRevision
                spawn{OpenPairedExits(Actor, Revision)}
            else:
                FinishPairClear(Actor)
        else:
            Notify(Actor, WaitingForPartner)

    OpenPairedExits(Actor : agent, Revision : int)<suspends> : void =
        Opened := ExitFlow.OpenForRound(Revision, Leo.ExitLeaves, Leo.ExitBarrier, Aquarius.ExitLeaves, Aquarius.ExitBarrier)
        if (Opened?):
            FinishPairClear(Actor)

    FinishPairClear(Actor : agent) : void =
        Recipient := FindZodiacClearRecipient(GetPlayspace().GetPlayers(), Actor)
        Accepted := ExitFlow.Finish(Campaign, PairNumber, Sigils, Recipient)
        if (not Accepted?):
            return
        set PairCleared = true
        Leo.ExitBarrier.Disable()
        Aquarius.ExitBarrier.Disable()
        WriteZodiacBoard(Leo.Status, StageFiveClearBoard)
        WriteZodiacBoard(Aquarius.Status, StageFiveClearBoard)
        Feedback.Show(StageFiveCleared, ?DisplayTime := 8.0)
        TriggerZodiacClear(StageCleared, Recipient)

    Notify<override>(Actor : agent, Text : message) : void =
        Feedback.Show(Actor, Text, ?DisplayTime := 5.0)

    NotifyPair<override>(Text : message) : void =
        Feedback.Show(Text, ?DisplayTime := 5.0)
