using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

using { /Verse.org/Simulation/Tags }

pair1_aries_sendscalespage := class(tag){}
pair1_aries_codex := class(tag){}
pair1_aries_status := class(tag){}
pair1_aries_weekdaywheel := class(tag){}
pair1_aries_setweekday := class(tag){}
pair1_aries_drumi := class(tag){}
pair1_aries_drumii := class(tag){}
pair1_aries_drumiii := class(tag){}
pair1_aries_drumiv := class(tag){}
pair1_aries_forgelight := class(tag){}
pair1_aries_exitbarrier := class(tag){}
pair1_libra_sendforgepage := class(tag){}
pair1_libra_codex := class(tag){}
pair1_libra_status := class(tag){}
pair1_libra_leftpan := class(tag){}
pair1_libra_rightpan := class(tag){}
pair1_libra_sealscales := class(tag){}
pair1_libra_exitbarrier := class(tag){}
pair1_feedback := class(tag){}
pair1_sigils := class(tag){}
pair1_stagecleared := class(tag){}

stage_one_playtest_channel := class(log_channel){}

cold_forge_devices := class<concrete>():
    @editable
    var SendScalesPage : button_device = button_device{}
    @editable
    var Codex : billboard_device = billboard_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var WeekdayWheel : button_device = button_device{}
    @editable
    var SetWeekday : button_device = button_device{}
    @editable
    var DrumI : button_device = button_device{}
    @editable
    var DrumII : button_device = button_device{}
    @editable
    var DrumIII : button_device = button_device{}
    @editable
    var DrumIV : button_device = button_device{}
    @editable
    var ForgeLight : customizable_light_device = customizable_light_device{}
    @editable
    ForgeEmbers : []vfx_spawner_device = array{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}

    # Optional pointer prop with its origin at the calendar spindle.
    @editable
    CalendarPointer : []creative_prop = array{}

    # Presentation devices are optional. Drum audio is ordered I through IV.
    @editable
    DrumTones : []audio_player_device = array{}
    @editable
    PageArrivalCues : []trigger_device = array{}
    @editable
    IgnitionCues : []trigger_device = array{}
    @editable
    ExtinguishedCues : []trigger_device = array{}
    @editable
    SealCues : []trigger_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

hall_of_scales_devices := class<concrete>():
    @editable
    var SendForgePage : button_device = button_device{}
    @editable
    var Codex : billboard_device = billboard_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var LeftPan : button_device = button_device{}
    @editable
    var RightPan : button_device = button_device{}
    @editable
    var SealScales : button_device = button_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}

    # Moving prop references in beam, left pan, right pan order.
    @editable
    ScaleParts : []creative_prop = array{}
    @editable
    PanTones : []audio_player_device = array{}
    @editable
    PageArrivalCues : []trigger_device = array{}
    @editable
    SealCues : []trigger_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

ZodiacEasyDirections<localizes> : message = "Send your Codex page at the bridge."
ZodiacIntermediateDirections<localizes> : message = "Verify both records to find your Codex page."
ZodiacExpertDirections<localizes> : message = "Solve both registers. Send a bridge signal."
StageOneSolo<localizes> : message = "Solo. Use the foyer to reach both wings."
StageOneDay<localizes> : message = "Day Wing. Enter the Cold Forge."
StageOneNight<localizes> : message = "Night Wing. Enter the Hall of Scales."
StageOnePlayerGuide<localizes>(WingGuide : string, EvidenceGuide : string) : message = "{WingGuide}\n{EvidenceGuide}"
StageOneReadCodex<localizes> : message = "Read the Codex board and use the lock controls."
StageOneSendSignal<localizes> : message = "Both registers are sealed. Send your bridge signal."
StageOneSoloCluesReady<localizes> : message = "Both bridge clues are ready. Read them and work both locks."
StageOneEntranceClosed<localizes> : message = "The Zodiac Wing is waiting to open."

SendLibraCodexPrompt<localizes> : message = "Send the Libra Codex page"
SendAriesCodexPrompt<localizes> : message = "Send the Aries Codex page"
TurnToWeekdayPrompt<localizes>(Day : string) : message = "Turn to {Day}"
SetWeekdayPrompt<localizes>(Day : string) : message = "Set weekday to {Day}"
WeekdaySetPrompt<localizes>(Day : string) : message = "{Day} is set"
StrikeDrumPrompt<localizes>(Numeral : string) : message = "Strike Drum {Numeral}"
SetLeftPanPrompt<localizes>(Weight : int) : message = "Set left pan to {Weight}"
SetRightPanPrompt<localizes>(Weight : int) : message = "Set right pan to {Weight}"
SealScalesPrompt<localizes> : message = "Seal the scales"

ColdForgeWaitingForPage<localizes> : message = "The Cold Forge needs the Codex page from the Night Wing."
HallOfScalesWaitingForPage<localizes> : message = "The Hall of Scales needs the Codex page from the Day Wing."
ColdForgePage<localizes> : message = "Aries is ruled by Mars.\nMars's day is Tuesday.\nThe Emperor is card IV."
HallOfScalesPage<localizes>(Total : int) : message = "Libra is ruled by Venus.\nThe offering is {Total} copper weights."
ColdForgePageArrived<localizes> : message = "The Night Wing's page is on the Cold Forge Codex board."
HallOfScalesPageArrived<localizes> : message = "The Day Wing's page is on the Hall of Scales Codex board."

MondayName<localizes> : message = "Monday"
TuesdayName<localizes> : message = "Tuesday"
WednesdayName<localizes> : message = "Wednesday"
ThursdayName<localizes> : message = "Thursday"
FridayName<localizes> : message = "Friday"
SaturdayName<localizes> : message = "Saturday"
SundayName<localizes> : message = "Sunday"
ColdForgeUnlit<localizes>(Day : string) : message = "{Day} | Forge cold\nSet the day of Mars.\nThen strike the Emperor's drum."
ColdForgeLit<localizes>(Day : string) : message = "{Day}\nForge lit"
ColdForgeSealed<localizes> : message = "Aries sigil set"
WrongWeekday<localizes> : message = "The forge stays cold. Check the bridge clue for Mars's weekday."
ForgeReady<localizes> : message = "Tuesday is set and the forge is lit. Sound a drum."
PrematureStrike<localizes> : message = "You struck too soon. The wheel returns to Monday. Set the weekday before sounding a drum."
WrongDrum<localizes> : message = "The forge went cold and the wheel returned to Monday. Check the bridge clue for the Emperor's number."
ForgeLockedIn<localizes> : message = "The weekday is set while the forge is lit. Choose a drum."
AriesAwaitingLibra<localizes> : message = "Aries sigil set. Both passages open when Libra's scales are sealed."
AriesSealedSendPage<localizes> : message = "Aries is sealed. Send Libra's page from the Day bridge."

ScalesWeight<localizes>(Left : int, Right : int) : message = "Left {Left}    Right {Right}\nSplit the full offering evenly.\nThen seal the scales."
ScalesSealed<localizes> : message = "Libra sigil set"
ScalesUneven<localizes> : message = "The pans are uneven. Balance them before you seal."
ScalesWrongTotal<localizes> : message = "The pans balance. Check how many weights the bridge clue calls for."
LibraAwaitingAries<localizes> : message = "Libra sigil set. Both passages open when Aries's forge is sealed."
LibraSealedSendPage<localizes> : message = "Libra is sealed. Send Aries's page from the Night bridge."
StageOneExitsOpening<localizes> : message = "Both sigils set. The paired passages are opening."
StageOneCleared<localizes> : message = "Stage 1 cleared. Aries and Libra sigils collected. Both passages are open."

# One instance owns both rooms and their shared progress for the round.
house_of_twelve_stage_one := class(creative_device, codex_study_host):
    @editable
    Aries : cold_forge_devices = cold_forge_devices{}
    @editable
    Libra : hall_of_scales_devices = hall_of_scales_devices{}
    @editable
    var Feedback : hud_message_device = hud_message_device{}
    @editable
    var Sigils : tracker_device = tracker_device{}
    @editable
    var StageCleared : trigger_device = trigger_device{}
    # Leave empty for the standalone prototype. Use one controller in campaign play.
    @editable
    Campaign : []house_of_twelve_zodiac_progression = array{}
    # Optional standalone teammate setup. Linked play uses the campaign's team.
    @editable
    SoloTeam : []house_of_twelve_solo_team = array{}
    @editable
    Difficulty : stage_one_difficulty = stage_one_difficulty.Easy
    @editable
    LogPlaytestEvents : logic = false

    StageOnePlaytestLog : log = log{Channel := stage_one_playtest_channel}

    PairNumber : int = 1
    Weekdays : []message = array{MondayName, TuesdayName, WednesdayName, ThursdayName, FridayName, SaturdayName, SundayName}
    TuesdayIndex : int = 1
    EmperorDrum : int = 4
    # Prototype balance lock for the bridge test. The original chain is still missing.
    MaximumPanWeight : int = 4
    RequiredCopperTotal : int = 6

    var Wings : zodiac_wing_roster = zodiac_wing_roster{}
    var Ready : logic = false
    var ForgePageReceived : logic = false
    var ScalesPageReceived : logic = false
    var WeekdayIndex : int = 0
    var ForgeLit : logic = false
    var CalendarMotion : ?forge_calendar_motion = false
    var LeftWeight : int = 0
    var RightWeight : int = 0
    var ScaleMotion : ?libra_scale_motion = false
    var ForgeSolved : logic = false
    var ScalesSolved : logic = false
    var ExitsOpening : logic = false
    var StageSolved : logic = false
    var StandaloneTrackerReset : logic = false
    var AriesStudy : ?zodiac_codex_study = false
    var LibraStudy : ?zodiac_codex_study = false
    var ExpertBridge : ?zodiac_expert_bridge = false
    var Subscriptions : []cancelable = array{}
    var ExitHome : []zodiac_prop_pose = array{}
    var RoundRevision : int = 0
    RoundStopped : event(logic) = event(logic){}

    # Tagged devices override only the corresponding placed references.
    BindFirstPair() : void =
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_sendscalespage), Bound := button_device[ObjectRef]):
            set Aries.SendScalesPage = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_codex), Bound := billboard_device[ObjectRef]):
            set Aries.Codex = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_status), Bound := billboard_device[ObjectRef]):
            set Aries.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_weekdaywheel), Bound := button_device[ObjectRef]):
            set Aries.WeekdayWheel = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_setweekday), Bound := button_device[ObjectRef]):
            set Aries.SetWeekday = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_drumi), Bound := button_device[ObjectRef]):
            set Aries.DrumI = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_drumii), Bound := button_device[ObjectRef]):
            set Aries.DrumII = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_drumiii), Bound := button_device[ObjectRef]):
            set Aries.DrumIII = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_drumiv), Bound := button_device[ObjectRef]):
            set Aries.DrumIV = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_forgelight), Bound := customizable_light_device[ObjectRef]):
            set Aries.ForgeLight = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_aries_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Aries.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_libra_sendforgepage), Bound := button_device[ObjectRef]):
            set Libra.SendForgePage = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_libra_codex), Bound := billboard_device[ObjectRef]):
            set Libra.Codex = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_libra_status), Bound := billboard_device[ObjectRef]):
            set Libra.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_libra_leftpan), Bound := button_device[ObjectRef]):
            set Libra.LeftPan = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_libra_rightpan), Bound := button_device[ObjectRef]):
            set Libra.RightPan = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_libra_sealscales), Bound := button_device[ObjectRef]):
            set Libra.SealScales = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_libra_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Libra.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_feedback), Bound := hud_message_device[ObjectRef]):
            set Feedback = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_sigils), Bound := tracker_device[ObjectRef]):
            set Sigils = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_stagecleared), Bound := trigger_device[ObjectRef]):
            set StageCleared = Bound

    OnBegin<override>()<suspends> : void =
        BindFirstPair()
        if (not Campaign[0]):
            Sigils.SetTarget(2)
            Sigils.SetTitleText(StageOneSigilTitle)
        StopRound()
        Revision := RoundRevision
        ResetPuzzle()
        if (Progression := Campaign[0]):
            set Wings = Progression.Wings
        else:
            set Wings.Day = false
            set Wings.Night = false
            set Wings.SoloTeam = false
            if (Team := SoloTeam[0]):
                set Wings.SoloTeam = option{Team}
        Playspace := GetPlayspace()
        Added := Playspace.PlayerAddedEvent().Subscribe(OnPlayerAdded)
        Removed := Playspace.PlayerRemovedEvent().Subscribe(OnPlayerRemoved)
        set Subscriptions = array{Added, Removed}
        for (Member : Playspace.GetPlayers()):
            Wings.Assign(Member)
            if (Campaign.Length = 0):
                Sigils.Reset(Member)
                Sigils.Assign(Member)
                set StandaloneTrackerReset = true
        Mode := ResolveZodiacDifficulty(Difficulty, Campaign)
        if (Revision <> RoundRevision):
            return
        SetUpCodexStudies(Mode)
        SetUpExpert(Mode)
        if (Campaign[0]):
            if (Mode = stage_one_difficulty.Intermediate, not AriesStudy?):
                ShowEvidenceError(ZodiacStudySetupMissing)
                return
            if (Mode = stage_one_difficulty.Expert, not ExpertBridge?):
                ShowEvidenceError(ZodiacExpertSetupMissing)
                return

        set Subscriptions = Subscriptions + array{
            Aries.SendScalesPage.InteractedWithEvent.Subscribe(SendScalesPage),
            Aries.WeekdayWheel.InteractedWithEvent.Subscribe(CycleWeekday),
            Aries.SetWeekday.InteractedWithEvent.Subscribe(ConfirmWeekday),
            Aries.DrumI.InteractedWithEvent.Subscribe(StrikeDrumI),
            Aries.DrumII.InteractedWithEvent.Subscribe(StrikeDrumII),
            Aries.DrumIII.InteractedWithEvent.Subscribe(StrikeDrumIII),
            Aries.DrumIV.InteractedWithEvent.Subscribe(StrikeDrumIV),
            Libra.SendForgePage.InteractedWithEvent.Subscribe(SendForgePage),
            Libra.LeftPan.InteractedWithEvent.Subscribe(CycleLeftPan),
            Libra.RightPan.InteractedWithEvent.Subscribe(CycleRightPan),
            Libra.SealScales.InteractedWithEvent.Subscribe(SealScales)
        }
        set Ready = true
        RecordPlaytestEvent("ready")
        AnnounceWingAssignments()

    OnEnd<override>() : void =
        StopRound()
        SetForgeLit(false)

    StopRound() : void =
        set Ready = false
        set ExitsOpening = false
        set StandaloneTrackerReset = false
        set RoundRevision = RoundRevision + 1
        RoundStopped.Signal(true)
        if (Motion := ScaleMotion?):
            Motion.ResetBalance()
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}
        if (Study := AriesStudy?):
            Study.Stop()
            set AriesStudy = false
        if (Study := LibraStudy?):
            Study.Stop()
            set LibraStudy = false
        if (Bridge := ExpertBridge?):
            Bridge.Stop()
            set ExpertBridge = false

    ResetPuzzle() : void =
        set ForgePageReceived = false
        set ScalesPageReceived = false
        set WeekdayIndex = 0
        set LeftWeight = 0
        set RightWeight = 0
        set ForgeSolved = false
        set ScalesSolved = false
        set StageSolved = false

        Aries.ExitBarrier.Enable()
        Libra.ExitBarrier.Enable()
        if (ExitHome.Length = 0):
            set ExitHome = CaptureZodiacPropPoses(Aries.ExitLeaves + Libra.ExitLeaves)
        else:
            RestoreZodiacPropPoses(ExitHome)
        SetForgeLit(false)
        Aries.Codex.ShowText()
        Libra.Codex.ShowText()
        Aries.SendScalesPage.Enable()
        Libra.SendForgePage.Enable()
        WriteBoard(Aries.Codex, ColdForgeWaitingForPage)
        WriteBoard(Libra.Codex, HallOfScalesWaitingForPage)
        # Keep the original transforms even if the last round ended mid-puzzle.
        if (not CalendarMotion?):
            set CalendarMotion = MakeForgeCalendarMotion(Aries.CalendarPointer, Weekdays.Length)
        if (not ScaleMotion?):
            set ScaleMotion = MakeLibraScaleMotion(Libra.ScaleParts)
        SetUpInputPrompts()
        UpdateForgeStatus()
        UpdateScalesStatus()

    SetUpInputPrompts() : void =
        Aries.SendScalesPage.SetInteractionText(SendLibraCodexPrompt)
        Aries.DrumI.SetInteractionText(StrikeDrumPrompt("I"))
        Aries.DrumII.SetInteractionText(StrikeDrumPrompt("II"))
        Aries.DrumIII.SetInteractionText(StrikeDrumPrompt("III"))
        Aries.DrumIV.SetInteractionText(StrikeDrumPrompt("IV"))
        Libra.SendForgePage.SetInteractionText(SendAriesCodexPrompt)
        Libra.SealScales.SetInteractionText(SealScalesPrompt)

    OnPlayerAdded(Member : player) : void =
        Wings.Assign(Member)
        if (Campaign.Length = 0):
            # Reset requires a player, so an empty round waits for its first arrival.
            if (not StandaloneTrackerReset?):
                Sigils.Reset(Member)
                set StandaloneTrackerReset = true
            Sigils.Assign(Member)
            if (StageSolved?):
                Sigils.SetValue(2)
        if (StageSolved?):
            if (Campaign.Length = 0):
                Feedback.Show(Member, StageOneCleared, ?DisplayTime := 8.0)
        else if (ExitsOpening?):
            Notify(Member, StageOneExitsOpening)
        else:
            AnnounceWingAssignments()
        RecordPlaytestEvent("joined")

    OnPlayerRemoved(Member : player) : void =
        Wings.Remove(Member)
        AnnounceWingAssignments()
        RecordPlaytestEvent("left")

    PlaytestFlag(Value : logic) : int =
        if (Value?):
            return 1
        0

    RecordPlaytestEvent(EventName : string) : void =
        if (LogPlaytestEvents?, Ready?):
            var Tracker : tracker_device = Sigils
            if (Progression := Campaign[0]):
                set Tracker = Progression.ActiveSigils
            var Mode : string = "easy"
            if (ExpertBridge?):
                set Mode = "expert"
            else if (AriesStudy?, LibraStudy?):
                set Mode = "intermediate"
            Revision := RoundRevision
            DayPresent := PlaytestFlag(logic{Wings.Day?})
            NightPresent := PlaytestFlag(logic{Wings.Night?})
            AriesSealed := PlaytestFlag(ForgeSolved)
            LibraSealed := PlaytestFlag(ScalesSolved)
            Pages := PlaytestFlag(ForgePageReceived) + PlaytestFlag(ScalesPageReceived)
            Total := Tracker.GetValue()
            StageOnePlaytestLog.Print("HOT_STAGE1_V1 round={Revision} event={EventName} mode={Mode} day={DayPresent} night={NightPresent} aries={AriesSealed} libra={LibraSealed} pages={Pages} sigils={Total}")

    AnnounceWingAssignments() : void =
        if (not Ready? or StageSolved? or ExitsOpening?):
            return
        if (Progression := Campaign[0], not Progression.DifficultyLocked?):
            return
        if (DayOwner := Wings.Day?, NightOwner := Wings.Night?):
            DayGuide := Localize(WingEvidenceGuide(zodiac_wing.Day))
            NightGuide := Localize(WingEvidenceGuide(zodiac_wing.Night))
            Feedback.Show(DayOwner, StageOnePlayerGuide(Localize(StageOneDay), DayGuide), ?DisplayTime := 8.0)
            Feedback.Show(NightOwner, StageOnePlayerGuide(Localize(StageOneNight), NightGuide), ?DisplayTime := 8.0)
        else if (SoloDay := Wings.Day?):
            AnnounceSolo(SoloDay)
        else if (SoloNight := Wings.Night?):
            AnnounceSolo(SoloNight)

    WingEvidenceGuide(Wing : zodiac_wing) : message =
        if (Wing = zodiac_wing.Day):
            if (ForgeSolved?):
                return AriesSealGuide()
            if (Bridge := ExpertBridge?):
                return ExpertEvidenceGuide(Bridge, Bridge.Day)
            return CodexEvidenceGuide(AriesStudy, ScalesPageReceived, ForgePageReceived, ColdForgeWaitingForPage)
        if (ScalesSolved?):
            return LibraSealGuide()
        if (Bridge := ExpertBridge?):
            return ExpertEvidenceGuide(Bridge, Bridge.Night)
        return CodexEvidenceGuide(LibraStudy, ForgePageReceived, ScalesPageReceived, HallOfScalesWaitingForPage)

    CodexEvidenceGuide(Study : ?zodiac_codex_study, Sent : logic, Received : logic, Waiting : message) : message =
        if (Sent?):
            if (Received?):
                return StageOneReadCodex
            return Waiting
        if (LocalStudy := Study?):
            if (LocalStudy.PageRecovered?):
                return StudyPageRecovered
            if (LocalStudy.DrawerOpened?):
                return StudyFolioReady
            return ZodiacIntermediateDirections
        return ZodiacEasyDirections

    ExpertEvidenceGuide(Bridge : zodiac_expert_bridge, Wing : zodiac_expert_wing) : message =
        if (Bridge.Day.Committed?, Bridge.Night.Committed?):
            return ExpertBridgeOpen
        if (Wing.Committed?):
            return ExpertSignalSent
        FirstReady := Wing.First.Complete()
        SecondReady := Wing.Second.Complete()
        if (FirstReady?, SecondReady?):
            return StageOneSendSignal
        return ZodiacExpertDirections

    AriesSealGuide() : message =
        if (not ExpertBridge?, not ScalesPageReceived?):
            return AriesSealedSendPage
        return AriesAwaitingLibra

    LibraSealGuide() : message =
        if (not ExpertBridge?, not ForgePageReceived?):
            return LibraSealedSendPage
        return LibraAwaitingAries

    SoloEvidenceGuide() : message =
        if (ForgeSolved?):
            return AriesSealGuide()
        if (ScalesSolved?):
            return LibraSealGuide()
        # A standalone test can fall back to Easy when its optional fixtures are absent.
        if (Bridge := ExpertBridge?):
            if (Bridge.Day.Committed?, Bridge.Night.Committed?):
                return StageOneSoloCluesReady
            return ZodiacExpertDirections
        if (ForgePageReceived?, ScalesPageReceived?):
            return StageOneSoloCluesReady
        if (AriesStudy?):
            return ZodiacIntermediateDirections
        return ZodiacEasyDirections

    AnnounceSolo(Member : player) : void =
        var WingGuide : message = StageOneSolo
        if (Team := Wings.SoloTeam?, Team.Stations.Length > 0):
            set WingGuide = SoloTeamIntro
        Evidence := Localize(SoloEvidenceGuide())
        Feedback.Show(Member, StageOnePlayerGuide(Localize(WingGuide), Evidence), ?DisplayTime := 8.0)

    CanUseWing<override>(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        if (not Ready?):
            return false
        if (Member := player[Actor]):
            if (not StageSolved?):
                Open := CanPlayStageOne()
                if (not Open?):
                    Notify(Actor, StageOneEntranceClosed)
                    return false
            Allowed := Wings.CanUse(Member, Wing)
            if (Allowed?):
                return Wings.CanUseTeammate(Actor, Teammate)
            if (DayOwner := Wings.Day?, DayOwner = Member):
                Notify(Actor, StageOneDay)
            else if (NightOwner := Wings.Night?, NightOwner = Member):
                Notify(Actor, StageOneNight)
        false

    CanPlayStageOne() : logic =
        if (Progression := Campaign[0]):
            return Progression.CanPlayPair(PairNumber)
        true

    SetUpCodexStudies(Mode : stage_one_difficulty) : void =
        for (Setup : Aries.Study):
            Setup.Disable()
        for (Setup : Libra.Study):
            Setup.Disable()
        if (Mode = stage_one_difficulty.Intermediate):
            if (AriesDevices := Aries.Study[0], LibraDevices := Libra.Study[0]):
                ColdForgeStudy := MakeColdForgeStudy(Self, AriesDevices)
                HallOfScalesStudy := MakeHallOfScalesStudy(Self, LibraDevices)
                set AriesStudy = option{ColdForgeStudy}
                set LibraStudy = option{HallOfScalesStudy}
                ColdForgeStudy.SetUp()
                HallOfScalesStudy.SetUp()
                return
            else if (Campaign.Length = 0):
                Print("Stage 1 is using Easy. Intermediate needs a Codex study setup in each wing.")

    SetUpExpert(Mode : stage_one_difficulty) : void =
        for (Setup : Aries.Expert):
            Setup.Hide()
        for (Setup : Libra.Expert):
            Setup.Hide()
        if (Mode = stage_one_difficulty.Expert):
            if (DayDevices := Aries.Expert[0], NightDevices := Libra.Expert[0]):
                Bridge := MakeStageOneExpertBridge(Self, DayDevices, NightDevices)
                set ExpertBridge = option{Bridge}
                Aries.Codex.HideText()
                Libra.Codex.HideText()
                Aries.SendScalesPage.Disable()
                Libra.SendForgePage.Disable()
                Bridge.SetUp()
                return
            else if (Campaign.Length = 0):
                Print("Stage 1 starts on Easy. Expert needs registers and a bridge relay in both wings.")

    ShowEvidenceError(Text : message) : void =
        Aries.SendScalesPage.Disable()
        Libra.SendForgePage.Disable()
        WriteBoard(Aries.Status, Text)
        WriteBoard(Libra.Status, Text)

    StudyForWing(Wing : zodiac_wing) : ?zodiac_codex_study =
        if (Wing = zodiac_wing.Day):
            return AriesStudy
        return LibraStudy

    CanActAfterStudy(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        Allowed := CanUseWing(Actor, Wing, Teammate)
        if (not Allowed?):
            return false
        Study := StudyForWing(Wing)
        if (LocalStudy := Study?):
            return LocalStudy.CanUseRecoveredPage(Actor)
        true

    CanWorkOnPuzzle(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        Allowed := CanActAfterStudy(Actor, Wing, Teammate)
        if (not Allowed?):
            return false
        if (StageSolved?):
            Notify(Actor, StageOneCleared)
            return false
        if (ExitsOpening?):
            Notify(Actor, StageOneExitsOpening)
            return false

        if (Wing = zodiac_wing.Day, ForgeSolved?):
            Notify(Actor, AriesSealGuide())
            return false
        if (Wing = zodiac_wing.Night, ScalesSolved?):
            Notify(Actor, LibraSealGuide())
            return false
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        if (Wing = zodiac_wing.Day, not ForgePageReceived?):
            Notify(Actor, ColdForgeWaitingForPage)
            return false
        if (Wing = zodiac_wing.Night, not ScalesPageReceived?):
            Notify(Actor, HallOfScalesWaitingForPage)
            return false
        true

    # A received page stays on the board so a solo player or a late joiner
    # can read it on arrival.
    SendScalesPage(Actor : agent) : void =
        if (ExpertBridge?):
            return
        Allowed := CanActAfterStudy(Actor, zodiac_wing.Day, zodiac_teammate.Reader)
        if (not Allowed?):
            return
        Page := HallOfScalesPage(RequiredCopperTotal)
        Feedback.Show(Actor, Page, ?DisplayTime := 10.0)
        if (not ScalesPageReceived?):
            set ScalesPageReceived = true
            WriteBoard(Libra.Codex, Page)
            if (Wings.Day?, Recipient := Wings.Night?):
                Notify(Recipient, HallOfScalesPageArrived)
            FireCues(Libra.PageArrivalCues, Actor)

    SendForgePage(Actor : agent) : void =
        if (ExpertBridge?):
            return
        Allowed := CanActAfterStudy(Actor, zodiac_wing.Night, zodiac_teammate.Reader)
        if (not Allowed?):
            return
        Feedback.Show(Actor, ColdForgePage, ?DisplayTime := 10.0)
        if (not ForgePageReceived?):
            set ForgePageReceived = true
            WriteBoard(Aries.Codex, ColdForgePage)
            if (Wings.Night?, Recipient := Wings.Day?):
                Notify(Recipient, ColdForgePageArrived)
            FireCues(Aries.PageArrivalCues, Actor)

    CycleWeekday(Actor : agent) : void =
        Allowed := CanWorkOnPuzzle(Actor, zodiac_wing.Day, zodiac_teammate.Mechanist)
        if (Allowed?):
            if (ForgeLit?):
                Notify(Actor, ForgeLockedIn)
            else:
                set WeekdayIndex = NextZodiacOption(WeekdayIndex, Weekdays.Length)
                UpdateForgeStatus()

    ConfirmWeekday(Actor : agent) : void =
        Allowed := CanWorkOnPuzzle(Actor, zodiac_wing.Day, zodiac_teammate.Mechanist)
        if (not Allowed?):
            return
        if (ForgeLit?):
            Notify(Actor, ForgeLockedIn)
        else if (WeekdayIndex = TuesdayIndex):
            SetForgeLit(true)
            UpdateForgeStatus()
            Notify(Actor, ForgeReady)
            FireCues(Aries.IgnitionCues, Actor)
        else:
            Notify(Actor, WrongWeekday)

    StrikeDrumI(Actor : agent) : void =
        StrikeDrum(Actor, 1)

    StrikeDrumII(Actor : agent) : void =
        StrikeDrum(Actor, 2)

    StrikeDrumIII(Actor : agent) : void =
        StrikeDrum(Actor, 3)

    StrikeDrumIV(Actor : agent) : void =
        StrikeDrum(Actor, 4)

    StrikeDrum(Actor : agent, Drum : int) : void =
        Allowed := CanWorkOnPuzzle(Actor, zodiac_wing.Day, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        PlayTone(Aries.DrumTones, Drum - 1)
        if (not ForgeLit?):
            ResetForge()
            Notify(Actor, PrematureStrike)
        else if (Drum <> EmperorDrum):
            ResetForge()
            Notify(Actor, WrongDrum)
            FireCues(Aries.ExtinguishedCues, Actor)
            RecordPlaytestEvent("wrong_drum")
        else:
            set ForgeSolved = true
            UpdateForgeStatus()
            FireCues(Aries.SealCues, Actor)
            RecordPlaytestEvent("aries_sealed")
            CheckStage(Actor, AriesSealGuide())

    ResetForge() : void =
        set WeekdayIndex = 0
        SetForgeLit(false)
        UpdateForgeStatus()

    SetForgeLit(Lit : logic) : void =
        set ForgeLit = Lit
        if (Lit?):
            Aries.ForgeLight.TurnOn()
            for (Embers : Aries.ForgeEmbers):
                Embers.Enable()
        else:
            Aries.ForgeLight.TurnOff()
            for (Embers : Aries.ForgeEmbers):
                Embers.Disable()

    UpdateForgeStatus() : void =
        if (Motion := CalendarMotion?):
            Motion.ShowWeekday(WeekdayIndex)
        if (ForgeSolved?):
            SetWeekdayPrompts(ColdForgeSealed, ColdForgeSealed)
            WriteBoard(Aries.Status, ColdForgeSealed)
        else if (Day := Weekdays[WeekdayIndex]):
            DayName := Localize(Day)
            if (ForgeLit?):
                Locked := WeekdaySetPrompt(DayName)
                SetWeekdayPrompts(Locked, Locked)
                WriteBoard(Aries.Status, ColdForgeLit(DayName))
            else:
                Next := NextZodiacOption(WeekdayIndex, Weekdays.Length)
                if (NextDay := Weekdays[Next]):
                    SetWeekdayPrompts(TurnToWeekdayPrompt(Localize(NextDay)), SetWeekdayPrompt(DayName))
                WriteBoard(Aries.Status, ColdForgeUnlit(DayName))

    SetWeekdayPrompts(Wheel : message, Confirm : message) : void =
        Aries.WeekdayWheel.SetInteractionText(Wheel)
        Aries.SetWeekday.SetInteractionText(Confirm)

    CycleLeftPan(Actor : agent) : void =
        Allowed := CanWorkOnPuzzle(Actor, zodiac_wing.Night, zodiac_teammate.Mechanist)
        if (Allowed?):
            set LeftWeight = NextZodiacOption(LeftWeight, MaximumPanWeight + 1)
            UpdateScalesStatus()
            PlayTone(Libra.PanTones, 0)

    CycleRightPan(Actor : agent) : void =
        Allowed := CanWorkOnPuzzle(Actor, zodiac_wing.Night, zodiac_teammate.Mechanist)
        if (Allowed?):
            set RightWeight = NextZodiacOption(RightWeight, MaximumPanWeight + 1)
            UpdateScalesStatus()
            PlayTone(Libra.PanTones, 1)

    SealScales(Actor : agent) : void =
        Allowed := CanWorkOnPuzzle(Actor, zodiac_wing.Night, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        if (LeftWeight <> RightWeight):
            Notify(Actor, ScalesUneven)
            RecordPlaytestEvent("uneven_scales")
        else if (LeftWeight + RightWeight <> RequiredCopperTotal):
            Notify(Actor, ScalesWrongTotal)
        else:
            set ScalesSolved = true
            UpdateScalesStatus()
            FireCues(Libra.SealCues, Actor)
            RecordPlaytestEvent("libra_sealed")
            CheckStage(Actor, LibraSealGuide())

    UpdateScalesStatus() : void =
        if (ScalesSolved?):
            Libra.LeftPan.SetInteractionText(ScalesSealed)
            Libra.RightPan.SetInteractionText(ScalesSealed)
            WriteBoard(Libra.Status, ScalesSealed)
        else:
            NextLeft := NextZodiacOption(LeftWeight, MaximumPanWeight + 1)
            NextRight := NextZodiacOption(RightWeight, MaximumPanWeight + 1)
            Libra.LeftPan.SetInteractionText(SetLeftPanPrompt(NextLeft))
            Libra.RightPan.SetInteractionText(SetRightPanPrompt(NextRight))
            WriteBoard(Libra.Status, ScalesWeight(LeftWeight, RightWeight))
        if (Motion := ScaleMotion?):
            Motion.RequestBalance(LeftWeight - RightWeight)

    # Latch the opening before any suspension. The barriers stay active
    # until both exits finish presenting the clear.
    CheckStage(Actor : agent, WaitingForPartner : message) : void =
        if (StageSolved? or ExitsOpening?):
            return
        if (ForgeSolved?, ScalesSolved?):
            Open := CanPlayStageOne()
            if (not Open?):
                return
            set ExitsOpening = true
            if (Aries.ExitLeaves.Length > 0 or Libra.ExitLeaves.Length > 0):
                Feedback.Show(StageOneExitsOpening, ?DisplayTime := 4.0)
                Revision := RoundRevision
                spawn{OpenPairedExits(Actor, Revision)}
            else:
                FinishClear(Actor)
        else:
            Feedback.Show(WaitingForPartner, ?DisplayTime := 6.0)

    OpenPairedExits(Actor : agent, Revision : int)<suspends> : void =
        if (Revision <> RoundRevision or not ExitsOpening?):
            return
        Opened := race:
            block:
                RoundStopped.Await()
                false
            block:
                OpenZodiacPairExits(Aries.ExitLeaves, Aries.ExitBarrier, Libra.ExitLeaves, Libra.ExitBarrier)
                true
        if (Opened?, Revision = RoundRevision, ExitsOpening?):
            FinishClear(Actor)

    FinishClear(Actor : agent) : void =
        set StageSolved = true
        set ExitsOpening = false
        Aries.ExitBarrier.Disable()
        Libra.ExitBarrier.Disable()
        var Recipient : ?agent = false
        for (Member : GetPlayspace().GetPlayers()):
            if (Member = Actor or not Recipient?):
                set Recipient = option{Member}

        if (Progression := Campaign[0]):
            Progression.TryCompletePair(PairNumber)
        else:
            Sigils.SetValue(2)

        RecordPlaytestEvent("cleared")
        Feedback.Show(StageOneCleared, ?DisplayTime := 8.0)
        if (Present := Recipient?):
            StageCleared.Trigger(Present)
        else:
            StageCleared.Trigger()

    FireCues(Cues : []trigger_device, Actor : agent) : void =
        for (Cue : Cues):
            Cue.Trigger(Actor)

    PlayTone(Tones : []audio_player_device, Index : int) : void =
        if (Tone := Tones[Index]):
            Tone.Play()

    WriteBoard(Board : billboard_device, Text : message) : void =
        Board.SetText(Text)
        Board.UpdateDisplay()

    Notify<override>(Actor : agent, Text : message) : void =
        Feedback.Show(Actor, Text, ?DisplayTime := 5.0)

    NotifyPair<override>(Text : message) : void =
        Feedback.Show(Text, ?DisplayTime := 5.0)

StageOneSigilTitle<localizes> : message = "Aries and Libra sigils"
