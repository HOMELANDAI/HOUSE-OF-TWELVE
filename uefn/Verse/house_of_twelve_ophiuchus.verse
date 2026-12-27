using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }
using { /Verse.org/Verse }
using { /UnrealEngine.com/Temporary/SpatialMath }

ophiuchus_day_readrelief := class(tag){}
ophiuchus_day_turn := class(tag){}
ophiuchus_day_seal := class(tag){}
ophiuchus_day_incoming := class(tag){}
ophiuchus_day_status := class(tag){}
ophiuchus_night_readrelief := class(tag){}
ophiuchus_night_turn := class(tag){}
ophiuchus_night_seal := class(tag){}
ophiuchus_night_incoming := class(tag){}
ophiuchus_night_status := class(tag){}
ophiuchus_sanctuarybarrier := class(tag){}
ophiuchus_finishrun := class(tag){}

ophiuchus_console := class<concrete>():
    @editable
    var ReadRelief : button_device = button_device{}
    @editable
    var Turn : button_device = button_device{}
    @editable
    var Seal : button_device = button_device{}
    @editable
    var Incoming : billboard_device = billboard_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    # Optional selection lamps in Sun, Moon, Star order.
    @editable
    MarkLamps : []customizable_light_device = array{}
    # Place over Moon with local +X pointing toward Star.
    @editable
    AlignmentPointer : []creative_prop = array{}

ophiuchus_alignment := class:
    var ReliefSent : logic = false
    var MarkIndex : int = 0
    var Sealed : logic = false
    var PointerHome : []zodiac_prop_pose = array{}

OphiuchusNeedsCampaign<localizes> : message = "Connect the Zodiac campaign to open Ophiuchus."
OphiuchusNeedsSigils<localizes> : message = "Collect all twelve Zodiac sigils before working the serpent lock."
OphiuchusOtherWing<localizes> : message = "Your co-op partner operates this wing."
OphiuchusReliefWaiting<localizes> : message = "RELIEF WAITING\nStudy the carving\nin the opposite wing."
OphiuchusClueSent<localizes> : message = "The carving's clue is on the opposite wing's board."
OphiuchusHeadClue<localizes> : message = "SERPENT'S HEAD\nChoose the mark\nwith five points."
OphiuchusTailClue<localizes> : message = "SERPENT'S TAIL\nChoose the silver horn\nthat curves around the dark."
OphiuchusUnset<localizes> : message = "Unset"
OphiuchusSun<localizes> : message = "Sun"
OphiuchusMoon<localizes> : message = "Moon"
OphiuchusStar<localizes> : message = "Star"
OphiuchusMark<localizes>(Mark : string) : message = "ALIGNMENT\n{Mark}"
OphiuchusSendReliefPrompt<localizes> : message = "Send relief"
OphiuchusTurnPrompt<localizes>(Mark : string) : message = "Turn to {Mark}"
OphiuchusClearMarkPrompt<localizes> : message = "Clear alignment"
OphiuchusSealHeadPrompt<localizes> : message = "Seal head"
OphiuchusSealTailPrompt<localizes> : message = "Seal tail"
OphiuchusSealedPrompt<localizes> : message = "Alignment sealed"
OphiuchusFinishRunPrompt<localizes> : message = "Finish run for the team"
OphiuchusWrongMark<localizes> : message = "The mark does not fit. Read the opposite wing's relief and turn again."
OphiuchusSealHeld<localizes> : message = "ALIGNMENT SEALED"
OphiuchusWaitingForOtherSeal<localizes> : message = "Alignment sealed. The passage opens when both wings seal their marks."
OphiuchusSealNeedsRelief<localizes> : message = "Alignment sealed. Send this wing's relief so the other wing can finish."
OphiuchusSanctuaryOpening<localizes> : message = "Both serpent seals are set. The sanctuary is opening."
OphiuchusSanctuaryOpen<localizes> : message = "Ophiuchus is solved. Enter the sanctuary to finish the run when your team is ready."

# The recovered design places Ophiuchus beyond twelve sigils. This shared alignment puzzle is provisional.
house_of_twelve_ophiuchus := class(creative_device):
    @editable
    Campaign : []house_of_twelve_zodiac_progression = array{}
    @editable
    DayHead : ophiuchus_console = ophiuchus_console{}
    @editable
    NightTail : ophiuchus_console = ophiuchus_console{}
    @editable
    var Feedback : hud_message_device = hud_message_device{}
    @editable
    var SanctuaryBarrier : barrier_device = barrier_device{}
    # Optional leaves in left, right order as seen from the Court.
    @editable
    SanctuaryLeaves : []creative_prop = array{}
    @editable
    var FinishRun : button_device = button_device{}
    @editable
    EndRun : end_game_device = end_game_device{}
    @editable
    VictoryCues : []trigger_device = array{}
    @editable
    SanctuaryLights : []customizable_light_device = array{}

    Marks : []message = array{OphiuchusUnset, OphiuchusSun, OphiuchusMoon, OphiuchusStar}
    AlignmentOffsetsCm : []float = array{0.0, -122.0, 0.0, 122.0}
    HeadMark : int = 3
    TailMark : int = 2
    var Head : ophiuchus_alignment = ophiuchus_alignment{}
    var Tail : ophiuchus_alignment = ophiuchus_alignment{}
    var SanctuaryOpening : logic = false
    var SanctuaryOpen : logic = false
    var RunEnded : logic = false
    var RoundRevision : int = 0
    var SanctuaryHome : []zodiac_prop_pose = array{}
    RoundStopped : event(logic) = event(logic){}
    var Subscriptions : []cancelable = array{}

    BindTaggedDevices() : void =
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_day_readrelief), Bound := button_device[ObjectRef]):
            set DayHead.ReadRelief = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_day_turn), Bound := button_device[ObjectRef]):
            set DayHead.Turn = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_day_seal), Bound := button_device[ObjectRef]):
            set DayHead.Seal = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_day_incoming), Bound := billboard_device[ObjectRef]):
            set DayHead.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_day_status), Bound := billboard_device[ObjectRef]):
            set DayHead.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_night_readrelief), Bound := button_device[ObjectRef]):
            set NightTail.ReadRelief = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_night_turn), Bound := button_device[ObjectRef]):
            set NightTail.Turn = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_night_seal), Bound := button_device[ObjectRef]):
            set NightTail.Seal = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_night_incoming), Bound := billboard_device[ObjectRef]):
            set NightTail.Incoming = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_night_status), Bound := billboard_device[ObjectRef]):
            set NightTail.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_feedback), Bound := hud_message_device[ObjectRef]):
            set Feedback = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_sanctuarybarrier), Bound := barrier_device[ObjectRef]):
            set SanctuaryBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(ophiuchus_finishrun), Bound := button_device[ObjectRef]):
            set FinishRun = Bound

    OnBegin<override>()<suspends> : void =
        BindTaggedDevices()
        StopRound()
        ResetAlignment(DayHead, Head)
        ResetAlignment(NightTail, Tail)
        set RunEnded = false
        SanctuaryBarrier.Enable()
        for (Lamp : SanctuaryLights):
            Lamp.TurnOff()
        if (SanctuaryHome.Length = 0):
            set SanctuaryHome = CaptureZodiacPropPoses(SanctuaryLeaves)
        else:
            RestoreZodiacPropPoses(SanctuaryHome)
        FinishRun.Disable()
        FinishRun.SetInteractionText(OphiuchusFinishRunPrompt)
        DayHead.ReadRelief.SetInteractionText(OphiuchusSendReliefPrompt)
        NightTail.ReadRelief.SetInteractionText(OphiuchusSendReliefPrompt)
        DayHead.Seal.SetInteractionText(OphiuchusSealHeadPrompt)
        NightTail.Seal.SetInteractionText(OphiuchusSealTailPrompt)
        RefreshMark(DayHead, Head)
        RefreshMark(NightTail, Tail)

        if (Campaign[0]):
            WriteZodiacBoard(DayHead.Incoming, OphiuchusReliefWaiting)
            WriteZodiacBoard(NightTail.Incoming, OphiuchusReliefWaiting)
            DayRead := DayHead.ReadRelief.InteractedWithEvent.Subscribe(ReadDayRelief)
            NightRead := NightTail.ReadRelief.InteractedWithEvent.Subscribe(ReadNightRelief)
            DayTurn := DayHead.Turn.InteractedWithEvent.Subscribe(TurnHead)
            NightTurn := NightTail.Turn.InteractedWithEvent.Subscribe(TurnTail)
            DaySeal := DayHead.Seal.InteractedWithEvent.Subscribe(SealHead)
            NightSeal := NightTail.Seal.InteractedWithEvent.Subscribe(SealTail)
            Finish := FinishRun.InteractedWithEvent.Subscribe(FinishZodiacWing)
            set Subscriptions = array{DayRead, NightRead, DayTurn, NightTurn, DaySeal, NightSeal, Finish}
        else:
            WriteZodiacBoard(DayHead.Incoming, OphiuchusNeedsCampaign)
            WriteZodiacBoard(NightTail.Incoming, OphiuchusNeedsCampaign)

    OnEnd<override>() : void =
        StopRound()

    ResetAlignment(Console : ophiuchus_console, Local : ophiuchus_alignment) : void =
        set Local.ReliefSent = false
        set Local.MarkIndex = 0
        set Local.Sealed = false
        if (Local.PointerHome.Length = 0):
            set Local.PointerHome = CaptureZodiacPropPoses(Console.AlignmentPointer)

    StopRound() : void =
        set RoundRevision = RoundRevision + 1
        set SanctuaryOpening = false
        set SanctuaryOpen = false
        RoundStopped.Signal(true)
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}

    CanWork(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        if (RunEnded? or SanctuaryOpening? or SanctuaryOpen?):
            return false
        if (Progression := Campaign[0], Member := player[Actor]):
            Unlocked := Progression.CanPlayOphiuchus()
            if (not Unlocked?):
                Feedback.Show(Actor, OphiuchusNeedsSigils, ?DisplayTime := 5.0)
                return false
            Allowed := Progression.Wings.CanUse(Member, Wing)
            if (Allowed?):
                return Progression.Wings.CanUseTeammate(Actor, Teammate)
            Feedback.Show(Actor, OphiuchusOtherWing, ?DisplayTime := 5.0)
        false

    ReadDayRelief(Actor : agent) : void =
        SendRelief(Actor, zodiac_wing.Day, Head, NightTail.Incoming, OphiuchusTailClue)

    ReadNightRelief(Actor : agent) : void =
        SendRelief(Actor, zodiac_wing.Night, Tail, DayHead.Incoming, OphiuchusHeadClue)

    SendRelief(Actor : agent, Wing : zodiac_wing, Local : ophiuchus_alignment, PartnerBoard : billboard_device, Text : message) : void =
        Allowed := CanWork(Actor, Wing, zodiac_teammate.Reader)
        if (Allowed?):
            if (not Local.ReliefSent?):
                set Local.ReliefSent = true
                WriteZodiacBoard(PartnerBoard, Text)
            Feedback.Show(Actor, OphiuchusClueSent, ?DisplayTime := 4.0)

    CanAdjust(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate, Local : ophiuchus_alignment, Partner : ophiuchus_alignment) : logic =
        Allowed := CanWork(Actor, Wing, Teammate)
        if (not Allowed?):
            return false
        if (Local.Sealed?):
            if (Local.ReliefSent?):
                Feedback.Show(Actor, OphiuchusWaitingForOtherSeal, ?DisplayTime := 5.0)
            else:
                Feedback.Show(Actor, OphiuchusSealNeedsRelief, ?DisplayTime := 5.0)
            return false
        if (not Partner.ReliefSent?):
            Feedback.Show(Actor, OphiuchusReliefWaiting, ?DisplayTime := 5.0)
            return false
        true

    TurnHead(Actor : agent) : void =
        TurnAlignment(Actor, zodiac_wing.Day, DayHead, Head, Tail)

    TurnTail(Actor : agent) : void =
        TurnAlignment(Actor, zodiac_wing.Night, NightTail, Tail, Head)

    TurnAlignment(Actor : agent, Wing : zodiac_wing, Console : ophiuchus_console, Local : ophiuchus_alignment, Partner : ophiuchus_alignment) : void =
        Allowed := CanAdjust(Actor, Wing, zodiac_teammate.Mechanist, Local, Partner)
        if (Allowed?):
            set Local.MarkIndex = NextZodiacOption(Local.MarkIndex, Marks.Length)
            RefreshMark(Console, Local)

    RefreshMark(Console : ophiuchus_console, Local : ophiuchus_alignment) : void =
        Selected := Local.MarkIndex
        if (Mark := Marks[Selected]):
            WriteZodiacBoard(Console.Status, OphiuchusMark(Localize(Mark)))
        Next := NextZodiacOption(Selected, Marks.Length)
        if (Next = 0):
            Console.Turn.SetInteractionText(OphiuchusClearMarkPrompt)
        else if (NextMark := Marks[Next]):
            Console.Turn.SetInteractionText(OphiuchusTurnPrompt(Localize(NextMark)))
        for (Index -> Lamp : Console.MarkLamps):
            if (Index + 1 = Selected):
                Lamp.TurnOn()
            else:
                Lamp.TurnOff()
        if (Offset := AlignmentOffsetsCm[Selected]):
            for (Pose : Local.PointerHome):
                Shift := Pose.Rest.Rotation.RotateVector(vector3{X := Offset})
                SetZodiacPropDisplayPose(Pose.Prop, Pose.Rest.Translation + Shift, Pose.Rest.Rotation, logic{Selected > 0})

    SealHead(Actor : agent) : void =
        SealAlignment(Actor, zodiac_wing.Day, DayHead, Head, Tail, HeadMark)

    SealTail(Actor : agent) : void =
        SealAlignment(Actor, zodiac_wing.Night, NightTail, Tail, Head, TailMark)

    SealAlignment(Actor : agent, Wing : zodiac_wing, Console : ophiuchus_console, Local : ophiuchus_alignment, Partner : ophiuchus_alignment, Target : int) : void =
        Allowed := CanAdjust(Actor, Wing, zodiac_teammate.Keeper, Local, Partner)
        if (not Allowed?):
            return
        if (Local.MarkIndex <> Target):
            Feedback.Show(Actor, OphiuchusWrongMark, ?DisplayTime := 5.0)
            return

        set Local.Sealed = true
        WriteZodiacBoard(Console.Status, OphiuchusSealHeld)
        Console.Turn.SetInteractionText(OphiuchusSealedPrompt)
        Console.Seal.SetInteractionText(OphiuchusSealedPrompt)
        if (Partner.Sealed?):
            set SanctuaryOpening = true
            if (SanctuaryLeaves.Length > 0):
                Feedback.Show(OphiuchusSanctuaryOpening, ?DisplayTime := 4.0)
                Revision := RoundRevision
                spawn{OpenSanctuary(Actor, Revision)}
            else:
                RevealSanctuary(Actor)
        else if (Local.ReliefSent?):
            Feedback.Show(Actor, OphiuchusWaitingForOtherSeal, ?DisplayTime := 5.0)
        else:
            Feedback.Show(Actor, OphiuchusSealNeedsRelief, ?DisplayTime := 5.0)

    OpenSanctuary(Actor : agent, Revision : int)<suspends> : void =
        if (Revision <> RoundRevision or not SanctuaryOpening?):
            return
        Opened := race:
            block:
                RoundStopped.Await()
                false
            block:
                OpenZodiacExit(SanctuaryLeaves, SanctuaryBarrier)
                true
        if (Opened?, Revision = RoundRevision, SanctuaryOpening?):
            RevealSanctuary(Actor)

    RevealSanctuary(Actor : agent) : void =
        set SanctuaryOpening = false
        set SanctuaryOpen = true
        SanctuaryBarrier.Disable()
        FinishRun.Enable()
        for (Lamp : SanctuaryLights):
            Lamp.TurnOn()
        Recipient := FindZodiacClearRecipient(GetPlayspace().GetPlayers(), Actor)
        for (Cue : VictoryCues):
            TriggerZodiacClear(Cue, Recipient)
        Feedback.Show(OphiuchusSanctuaryOpen, ?DisplayTime := 8.0)

    FinishZodiacWing(Actor : agent) : void =
        if (not SanctuaryOpen? or RunEnded?):
            return
        if (Progression := Campaign[0]):
            Allowed := Progression.CanPlayOphiuchus()
            if (Allowed?):
                for (Member : GetPlayspace().GetPlayers()):
                    if (Member = Actor):
                        set RunEnded = true
                        FinishRun.Disable()
                        Progression.RecordCampaignPlaytestEvent("finish_requested")
                        EndRun.Activate(Member)
                        return
