using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }
using { /Verse.org/Verse }

pair6_virgo_send := class(tag){}
pair6_virgo_codex := class(tag){}
pair6_virgo_aster := class(tag){}
pair6_virgo_mint := class(tag){}
pair6_virgo_clover := class(tag){}
pair6_virgo_drawer := class(tag){}
pair6_virgo_seal := class(tag){}
pair6_virgo_status := class(tag){}
pair6_virgo_exitbarrier := class(tag){}
pair6_pisces_send := class(tag){}
pair6_pisces_codex := class(tag){}
pair6_pisces_silver := class(tag){}
pair6_pisces_bronze := class(tag){}
pair6_pisces_joinbutton := class(tag){}
pair6_pisces_status := class(tag){}
pair6_pisces_exitbarrier := class(tag){}
pair6_sigils := class(tag){}
pair6_stagecleared := class(tag){}

herbarium_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Aster : button_device = button_device{}
    @editable
    var Mint : button_device = button_device{}
    @editable
    var Clover : button_device = button_device{}
    @editable
    var Drawer : button_device = button_device{}
    @editable
    var Seal : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lights in Aster, Mint, Clover order.
    @editable
    SpecimenLamps : []customizable_light_device = array{}
    # Optional lights in Earth, Air, Water order.
    @editable
    DrawerLamps : []customizable_light_device = array{}
    # Drawer pivots are closed, with local +X pointing toward the player.
    @editable
    ArchiveDrawers : []creative_prop = array{}
    # Start over Mint, with local +X pointing toward Clover.
    @editable
    SpecimenMarker : []creative_prop = array{}
    @editable
    SealedLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

twin_current_devices := class<concrete>():
    @editable
    Bridge : zodiac_codex_console_devices = zodiac_codex_console_devices{}
    @editable
    var Silver : button_device = button_device{}
    @editable
    var Bronze : button_device = button_device{}
    @editable
    var JoinButton : button_device = button_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lights for each fish in Upstream, Crossflow, Downstream order.
    @editable
    SilverLamps : []customizable_light_device = array{}
    @editable
    BronzeLamps : []customizable_light_device = array{}
    # Both fish are placed with the head along local +X.
    @editable
    SilverFish : []creative_prop = array{}
    @editable
    BronzeFish : []creative_prop = array{}
    @editable
    JoinedFlow : []creative_prop = array{}
    @editable
    JoinedLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

# The handoff identifies the pairing. Both apparatuses and their answers are prototypes.
HerbariumPage<localizes> : message = "Choose the specimen with leaves paired across the stem. Match the drawer to Virgo's element, then seal the herbarium."
SendHerbariumPagePrompt<localizes> : message = "Send the Herbarium page"
SendTwinCurrentPagePrompt<localizes> : message = "Send the Twin Current page"
TwinCurrentPage<localizes> : message = "Face the silver fish toward the spring and the bronze fish toward the sea. Join the currents."
StageSixLocked<localizes> : message = "Clear Leo and Aquarius to open the sixth pair."
StageSixStudyUnavailable<localizes> : message = "Intermediate requires both Stage 6 Codex studies."
StageSixExpertUnavailable<localizes> : message = "Expert requires both registers and the signal relay in each wing."
StageSixWrongWing<localizes> : message = "Your co-op partner operates the other wing."
StageSixCleared<localizes> : message = "Stage 6 cleared. Virgo and Pisces sigils collected. Both exits are open."
ZodiacSigilsComplete<localizes> : message = "Twelve sigils collected. The Ophiuchus door is open on the shared landing."
StageSixClearBoard<localizes> : message = "PAIR CLEARED\nBOTH EXITS OPEN"
StageSixUnset<localizes> : message = "Unset"
HerbariumDrawerControl<localizes> : message = "drawer"
SilverFishControl<localizes> : message = "silver fish"
BronzeFishControl<localizes> : message = "bronze fish"
ChooseAsterPrompt<localizes> : message = "Choose Aster"
ChooseMintPrompt<localizes> : message = "Choose Mint"
ChooseCloverPrompt<localizes> : message = "Choose Clover"
SealHerbariumPrompt<localizes> : message = "Seal the herbarium"
JoinCurrentsPrompt<localizes> : message = "Join currents"
HerbariumSealedPrompt<localizes> : message = "Herbarium sealed"
CurrentsJoinedPrompt<localizes> : message = "Currents joined"
HerbariumAster<localizes> : message = "Aster"
HerbariumMint<localizes> : message = "Mint"
HerbariumClover<localizes> : message = "Clover"
HerbariumEarth<localizes> : message = "Earth"
HerbariumAir<localizes> : message = "Air"
HerbariumWater<localizes> : message = "Water"
CurrentUpstream<localizes> : message = "Upstream"
CurrentCrossflow<localizes> : message = "Crossflow"
CurrentDownstream<localizes> : message = "Downstream"
HerbariumStatus<localizes>(Specimen : string, Drawer : string) : message = "SPECIMEN  {Specimen}\nDRAWER  {Drawer}"
TwinCurrentStatus<localizes>(Silver : string, Bronze : string) : message = "SILVER  {Silver}\nBRONZE  {Bronze}"
HerbariumWrong<localizes> : message = "The drawer stays unsealed. Check the leaf arrangement and the drawer's element."
TwinCurrentWrong<localizes> : message = "The currents stay apart. Check which way each fish should face."
VirgoSealed<localizes> : message = "Virgo sigil set. Both exits open when Pisces joins the currents."
PiscesJoined<localizes> : message = "Pisces sigil set. Both exits open when Virgo seals the herbarium."

house_of_twelve_stage_six := class(creative_device, codex_study_host):
    @editable
    Virgo : herbarium_devices = herbarium_devices{}
    @editable
    Pisces : twin_current_devices = twin_current_devices{}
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

    PairNumber : int = 6
    SpecimenNames : []message = array{StageSixUnset, HerbariumAster, HerbariumMint, HerbariumClover}
    DrawerNames : []message = array{StageSixUnset, HerbariumEarth, HerbariumAir, HerbariumWater}
    SpecimenMarkerOffsetsCm : []float = array{0.0, -160.0, 0.0, 160.0}
    ArchiveDrawerTravelCm : float = 28.0
    FlowNames : []message = array{StageSixUnset, CurrentUpstream, CurrentCrossflow, CurrentDownstream}
    # Down, left, up, right on the dial as seen from the approach.
    FishPitchDegrees : []float = array{-90.0, 180.0, 90.0, 0.0}
    MintIndex : int = 2
    EarthIndex : int = 1
    UpstreamIndex : int = 1
    DownstreamIndex : int = 3

    var Wings : zodiac_wing_roster = zodiac_wing_roster{}
    var Ready : logic = false
    var VirgoStudy : ?zodiac_codex_study = false
    var PiscesStudy : ?zodiac_codex_study = false
    var ExpertBridge : ?zodiac_expert_bridge = false
    var ToVirgo : ?zodiac_codex_route = false
    var ToPisces : ?zodiac_codex_route = false
    var SpecimenIndex : int = 0
    var DrawerIndex : int = 0
    var SilverIndex : int = 0
    var BronzeIndex : int = 0
    var HerbariumSealed : logic = false
    var CurrentsJoined : logic = false
    var PairCleared : logic = false
    var ArchiveDrawerHomes : [][]zodiac_prop_pose = array{}
    var SpecimenMarkerHome : []zodiac_prop_pose = array{}
    var SilverFishHome : []zodiac_prop_pose = array{}
    var BronzeFishHome : []zodiac_prop_pose = array{}
    ExitFlow : zodiac_pair_exit_flow = zodiac_pair_exit_flow{}

    BindTaggedDevices() : void =
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_send), Bound := button_device[ObjectRef]):
            set Virgo.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_codex), Bound := billboard_device[ObjectRef]):
            set Virgo.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_aster), Bound := button_device[ObjectRef]):
            set Virgo.Aster = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_mint), Bound := button_device[ObjectRef]):
            set Virgo.Mint = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_clover), Bound := button_device[ObjectRef]):
            set Virgo.Clover = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_drawer), Bound := button_device[ObjectRef]):
            set Virgo.Drawer = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_seal), Bound := button_device[ObjectRef]):
            set Virgo.Seal = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_status), Bound := billboard_device[ObjectRef]):
            set Virgo.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_virgo_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Virgo.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_pisces_send), Bound := button_device[ObjectRef]):
            set Pisces.Bridge.Send = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_pisces_codex), Bound := billboard_device[ObjectRef]):
            set Pisces.Bridge.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_pisces_silver), Bound := button_device[ObjectRef]):
            set Pisces.Silver = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_pisces_bronze), Bound := button_device[ObjectRef]):
            set Pisces.Bronze = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_pisces_joinbutton), Bound := button_device[ObjectRef]):
            set Pisces.JoinButton = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_pisces_status), Bound := billboard_device[ObjectRef]):
            set Pisces.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_pisces_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Pisces.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_feedback), Bound := hud_message_device[ObjectRef]):
            set Feedback = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_sigils), Bound := tracker_device[ObjectRef]):
            set Sigils = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair6_stagecleared), Bound := trigger_device[ObjectRef]):
            set StageCleared = Bound

    OnBegin<override>()<suspends> : void =
        BindTaggedDevices()
        StopRound()
        Revision := ExitFlow.RoundRevision
        if (ArchiveDrawerHomes.Length = 0):
            # Preserve each slot even if its prop cannot supply a pose.
            for (Prop : Virgo.ArchiveDrawers):
                Rest := CaptureZodiacPropPoses(array{Prop})
                set ArchiveDrawerHomes = ArchiveDrawerHomes + array{Rest}
        if (SpecimenMarkerHome.Length = 0):
            set SpecimenMarkerHome = CaptureZodiacPropPoses(Virgo.SpecimenMarker)
        if (SilverFishHome.Length = 0):
            set SilverFishHome = CaptureZodiacPropPoses(Pisces.SilverFish)
        if (BronzeFishHome.Length = 0):
            set BronzeFishHome = CaptureZodiacPropPoses(Pisces.BronzeFish)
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
            Virgo.Aster.InteractedWithEvent.Subscribe(ChooseAster),
            Virgo.Mint.InteractedWithEvent.Subscribe(ChooseMint),
            Virgo.Clover.InteractedWithEvent.Subscribe(ChooseClover),
            Virgo.Drawer.InteractedWithEvent.Subscribe(ChangeDrawer),
            Virgo.Seal.InteractedWithEvent.Subscribe(SealHerbarium),
            Pisces.Silver.InteractedWithEvent.Subscribe(TurnSilver),
            Pisces.Bronze.InteractedWithEvent.Subscribe(TurnBronze),
            Pisces.JoinButton.InteractedWithEvent.Subscribe(JoinCurrents)
        }
        set Ready = true

    OnEnd<override>() : void =
        StopRound()

    StopRound() : void =
        set Ready = false
        ExitFlow.Stop()
        StopZodiacEvidence(VirgoStudy, PiscesStudy, ExpertBridge)
        set VirgoStudy = false
        set PiscesStudy = false
        set ExpertBridge = false
        if (Route := ToVirgo?):
            Route.Stop()
            set ToVirgo = false
        if (Route := ToPisces?):
            Route.Stop()
            set ToPisces = false

    ResetPuzzle() : void =
        set SpecimenIndex = 0
        set DrawerIndex = 0
        set SilverIndex = 0
        set BronzeIndex = 0
        set HerbariumSealed = false
        set CurrentsJoined = false
        set PairCleared = false
        ExitFlow.RestoreExits(Virgo.ExitLeaves, Virgo.ExitBarrier, Pisces.ExitLeaves, Pisces.ExitBarrier)
        Virgo.Bridge.Reset()
        Pisces.Bridge.Reset()
        Virgo.Aster.SetInteractionText(ChooseAsterPrompt)
        Virgo.Mint.SetInteractionText(ChooseMintPrompt)
        Virgo.Clover.SetInteractionText(ChooseCloverPrompt)
        Virgo.Seal.SetInteractionText(SealHerbariumPrompt)
        Pisces.JoinButton.SetInteractionText(JoinCurrentsPrompt)
        RefreshHerbarium()
        RefreshCurrent()
        SetZodiacPropsVisible(Pisces.JoinedFlow, false)
        for (Lamp : Virgo.SealedLamps):
            Lamp.TurnOff()
        for (Lamp : Pisces.JoinedLamps):
            Lamp.TurnOff()

    PrepareEvidence(Mode : stage_one_difficulty) : logic =
        for (Devices : Virgo.Study):
            Devices.Disable()
        for (Devices : Pisces.Study):
            Devices.Disable()
        for (Devices : Virgo.Expert):
            Devices.Hide()
        for (Devices : Pisces.Expert):
            Devices.Hide()

        if (Mode = stage_one_difficulty.Easy):
            return true
        if (Mode = stage_one_difficulty.Intermediate):
            if (DayDevices := Virgo.Study[0], NightDevices := Pisces.Study[0]):
                DayStudy := MakeVirgoStudy(Self, DayDevices)
                NightStudy := MakePiscesStudy(Self, NightDevices)
                set VirgoStudy = option{DayStudy}
                set PiscesStudy = option{NightStudy}
                DayStudy.SetUp()
                NightStudy.SetUp()
                return true
            ShowUnavailable(StageSixStudyUnavailable)
            return false

        Virgo.Bridge.Send.Disable()
        Pisces.Bridge.Send.Disable()
        if (DayDevices := Virgo.Expert[0], NightDevices := Pisces.Expert[0]):
            Bridge := MakeStageSixExpertBridge(Self, DayDevices, NightDevices)
            set ExpertBridge = option{Bridge}
            Virgo.Bridge.Incoming.HideText()
            Pisces.Bridge.Incoming.HideText()
            Bridge.SetUp()
            return true
        ShowUnavailable(StageSixExpertUnavailable)
        false

    SetUpCodex() : void =
        HerbRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Night, Pisces.Bridge, Virgo.Bridge, HerbariumPage, PiscesStudy)
        CurrentRoute := MakeZodiacCodexRoute(Self, Wings, zodiac_wing.Day, Virgo.Bridge, Pisces.Bridge, TwinCurrentPage, VirgoStudy)
        set ToVirgo = option{HerbRoute}
        set ToPisces = option{CurrentRoute}
        HerbRoute.SetUp(SendHerbariumPagePrompt)
        CurrentRoute.SetUp(SendTwinCurrentPagePrompt)

    ShowUnavailable(Text : message) : void =
        WriteZodiacBoard(Virgo.Status, Text)
        WriteZodiacBoard(Pisces.Status, Text)
        WriteZodiacBoard(Virgo.Bridge.Incoming, Text)
        WriteZodiacBoard(Pisces.Bridge.Incoming, Text)

    AssignPlayer(Member : player) : void =
        Wings.Assign(Member)
        ExitFlow.AssignStandaloneTracker(Sigils, Member, PairCleared)

    RemovePlayer(Member : player) : void =
        Wings.Remove(Member)

    CompletionMessage() : message =
        if (Campaign[0]):
            return ZodiacSigilsComplete
        return StageSixCleared

    CanUseWing<override>(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        if (PairCleared?):
            Notify(Actor, CompletionMessage())
            return false
        if (not Ready?):
            return false
        if (Progression := Campaign[0]):
            Open := Progression.CanPlayPair(PairNumber)
            if (not Open?):
                Notify(Actor, StageSixLocked)
                return false
        if (Member := player[Actor]):
            Allowed := Wings.CanUse(Member, Wing)
            if (Allowed?):
                return Wings.CanUseTeammate(Actor, Teammate)
            Notify(Actor, StageSixWrongWing)
        false

    CanWork(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate, Solved : logic, Waiting : message, Study : ?zodiac_codex_study, Route : ?zodiac_codex_route) : logic =
        Allowed := CanUseWing(Actor, Wing, Teammate)
        if (not Allowed?):
            return false
        if (Solved?):
            if (Wing = zodiac_wing.Day):
                Notify(Actor, BridgeSealGuide(ToPisces, Waiting))
            else:
                Notify(Actor, BridgeSealGuide(ToVirgo, Waiting))
            return false
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        FolioReady := CanUseZodiacFolio(Actor, Study)
        if (FolioReady?, Incoming := Route?):
            return Incoming.CanRead(Actor)
        false

    ChooseAster(Actor : agent) : void =
        ChooseSpecimen(Actor, 1)

    ChooseMint(Actor : agent) : void =
        ChooseSpecimen(Actor, MintIndex)

    ChooseClover(Actor : agent) : void =
        ChooseSpecimen(Actor, 3)

    ChooseSpecimen(Actor : agent, Selection : int) : void =
        Allowed := CanWork(Actor, zodiac_wing.Day, zodiac_teammate.Mechanist, HerbariumSealed, VirgoSealed, VirgoStudy, ToVirgo)
        if (Allowed?, Selection <> SpecimenIndex):
            set SpecimenIndex = Selection
            RefreshHerbarium()

    ChangeDrawer(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Day, zodiac_teammate.Mechanist, HerbariumSealed, VirgoSealed, VirgoStudy, ToVirgo)
        if (Allowed?):
            set DrawerIndex = NextZodiacOption(DrawerIndex, DrawerNames.Length)
            RefreshHerbarium()

    SealHerbarium(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Day, zodiac_teammate.Keeper, HerbariumSealed, VirgoSealed, VirgoStudy, ToVirgo)
        if (not Allowed?):
            return
        if (SpecimenIndex = MintIndex, DrawerIndex = EarthIndex):
            set HerbariumSealed = true
            RefreshArchiveDrawers()
            SetZodiacControlPrompts(array{Virgo.Aster, Virgo.Mint, Virgo.Clover, Virgo.Drawer, Virgo.Seal}, HerbariumSealedPrompt)
            WriteZodiacBoard(Virgo.Status, VirgoSealed)
            for (Lamp : Virgo.SealedLamps):
                Lamp.TurnOn()
            CheckPair(Actor, BridgeSealGuide(ToPisces, VirgoSealed))
        else:
            Notify(Actor, HerbariumWrong)

    TurnSilver(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Night, zodiac_teammate.Mechanist, CurrentsJoined, PiscesJoined, PiscesStudy, ToPisces)
        if (Allowed?):
            set SilverIndex = NextZodiacOption(SilverIndex, FlowNames.Length)
            RefreshCurrent()

    TurnBronze(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Night, zodiac_teammate.Mechanist, CurrentsJoined, PiscesJoined, PiscesStudy, ToPisces)
        if (Allowed?):
            set BronzeIndex = NextZodiacOption(BronzeIndex, FlowNames.Length)
            RefreshCurrent()

    JoinCurrents(Actor : agent) : void =
        Allowed := CanWork(Actor, zodiac_wing.Night, zodiac_teammate.Keeper, CurrentsJoined, PiscesJoined, PiscesStudy, ToPisces)
        if (not Allowed?):
            return
        if (SilverIndex = UpstreamIndex, BronzeIndex = DownstreamIndex):
            set CurrentsJoined = true
            SetZodiacControlPrompts(array{Pisces.Silver, Pisces.Bronze, Pisces.JoinButton}, CurrentsJoinedPrompt)
            WriteZodiacBoard(Pisces.Status, PiscesJoined)
            SetZodiacPropsVisible(Pisces.JoinedFlow, true)
            for (Lamp : Pisces.JoinedLamps):
                Lamp.TurnOn()
            CheckPair(Actor, BridgeSealGuide(ToVirgo, PiscesJoined))
        else:
            Notify(Actor, TwinCurrentWrong)

    RefreshHerbarium() : void =
        SetZodiacNextOptionPrompt(Virgo.Drawer, HerbariumDrawerControl, DrawerIndex, DrawerNames)
        SetSelection(Virgo.SpecimenLamps, SpecimenIndex)
        SetSelection(Virgo.DrawerLamps, DrawerIndex)
        RefreshArchiveDrawers()
        if (Offset := SpecimenMarkerOffsetsCm[SpecimenIndex]):
            for (Pose : SpecimenMarkerHome):
                Shift := Pose.Rest.Rotation.RotateVector(vector3{X := Offset})
                SetZodiacPropDisplayPose(Pose.Prop, Pose.Rest.Translation + Shift, Pose.Rest.Rotation, logic{SpecimenIndex > 0})
        if (Specimen := SpecimenNames[SpecimenIndex], Drawer := DrawerNames[DrawerIndex]):
            WriteZodiacBoard(Virgo.Status, HerbariumStatus(Localize(Specimen), Localize(Drawer)))

    RefreshArchiveDrawers() : void =
        Travel := ArchiveDrawerTravelCm
        for (Index -> Slot : ArchiveDrawerHomes):
            for (Pose : Slot):
                if (Index + 1 = DrawerIndex, not HerbariumSealed?):
                    Shift := Pose.Rest.Rotation.RotateVector(vector3{X := Travel})
                    SetZodiacPropDisplayPose(Pose.Prop, Pose.Rest.Translation + Shift, Pose.Rest.Rotation, true)
                else:
                    SetZodiacPropDisplayPose(Pose.Prop, Pose.Rest.Translation, Pose.Rest.Rotation, true)

    RefreshCurrent() : void =
        SetZodiacNextOptionPrompt(Pisces.Silver, SilverFishControl, SilverIndex, FlowNames)
        SetZodiacNextOptionPrompt(Pisces.Bronze, BronzeFishControl, BronzeIndex, FlowNames)
        SetSelection(Pisces.SilverLamps, SilverIndex)
        SetSelection(Pisces.BronzeLamps, BronzeIndex)
        SetFishHeading(SilverFishHome, SilverIndex)
        SetFishHeading(BronzeFishHome, BronzeIndex)
        if (Silver := FlowNames[SilverIndex], Bronze := FlowNames[BronzeIndex]):
            WriteZodiacBoard(Pisces.Status, TwinCurrentStatus(Localize(Silver), Localize(Bronze)))

    SetFishHeading(Poses : []zodiac_prop_pose, Selection : int) : void =
        if (Pitch := FishPitchDegrees[Selection]):
            for (Pose : Poses):
                Orientation := Pose.Rest.Rotation.ApplyLocalRotationY(DegreesToRadians(Pitch))
                SetZodiacPropDisplayPose(Pose.Prop, Pose.Rest.Translation, Orientation, true)

    SetSelection(Lamps : []customizable_light_device, Selection : int) : void =
        for (Index -> Lamp : Lamps):
            if (Index + 1 = Selection):
                Lamp.TurnOn()
            else:
                Lamp.TurnOff()

    CheckPair(Actor : agent, WaitingForPartner : message) : void =
        if (not Ready? or PairCleared?):
            return
        if (HerbariumSealed?, CurrentsJoined?):
            Starting := ExitFlow.Begin(Campaign, PairNumber)
            if (not Starting?):
                return
            if (Virgo.ExitLeaves.Length > 0 or Pisces.ExitLeaves.Length > 0):
                Feedback.Show(ZodiacGatesOpening, ?DisplayTime := 4.0)
                Revision := ExitFlow.RoundRevision
                spawn{OpenPairedExits(Actor, Revision)}
            else:
                FinishPairClear(Actor)
        else:
            Notify(Actor, WaitingForPartner)

    OpenPairedExits(Actor : agent, Revision : int)<suspends> : void =
        Opened := ExitFlow.OpenForRound(Revision, Virgo.ExitLeaves, Virgo.ExitBarrier, Pisces.ExitLeaves, Pisces.ExitBarrier)
        if (Opened?):
            FinishPairClear(Actor)

    FinishPairClear(Actor : agent) : void =
        Recipient := FindZodiacClearRecipient(GetPlayspace().GetPlayers(), Actor)
        Accepted := ExitFlow.Finish(Campaign, PairNumber, Sigils, Recipient)
        if (not Accepted?):
            return
        set PairCleared = true
        Virgo.ExitBarrier.Disable()
        Pisces.ExitBarrier.Disable()
        WriteZodiacBoard(Virgo.Status, StageSixClearBoard)
        WriteZodiacBoard(Pisces.Status, StageSixClearBoard)
        Feedback.Show(CompletionMessage(), ?DisplayTime := 8.0)
        TriggerZodiacClear(StageCleared, Recipient)

    Notify<override>(Actor : agent, Text : message) : void =
        Feedback.Show(Actor, Text, ?DisplayTime := 5.0)

    NotifyPair<override>(Text : message) : void =
        Feedback.Show(Text, ?DisplayTime := 5.0)
