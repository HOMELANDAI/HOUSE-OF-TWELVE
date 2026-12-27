using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

ZodiacGatesOpening<localizes> : message = "Both sigils set. The paired passages are opening."

zodiac_prop_pose := struct:
    Prop : creative_prop
    Rest : transform

CaptureZodiacPropPoses(Props : []creative_prop) : []zodiac_prop_pose =
    var Poses : []zodiac_prop_pose = array{}
    for (Prop : Props):
        if (Prop.IsValid[]):
            Pose := zodiac_prop_pose{Prop := Prop, Rest := Prop.GetTransform()}
            set Poses = Poses + array{Pose}
    Poses

RestoreZodiacPropPoses(Poses : []zodiac_prop_pose) : void =
    for (Pose : Poses):
        Prop := Pose.Prop
        if (Prop.IsValid[], Prop.TeleportTo[Pose.Rest.Translation, Pose.Rest.Rotation]):
            Prop.Show()

# Hide a feedback prop if its pose cannot be shown at the selected setting.
SetZodiacPropDisplayPose(Prop : creative_prop, Position : vector3, Orientation : rotation, Visible : logic) : void =
    if (Prop.IsValid[]):
        if (Prop.TeleportTo[Position, Orientation]):
            if (Visible?):
                Prop.Show()
                return
        Prop.Hide()

# Keep the pair's controls and gate motion scoped to one run.
zodiac_pair_exit_flow := class:
    var Opening : logic = false
    var StandaloneTrackerReset : logic = false
    var RoundRevision : int = 0
    var Home : []zodiac_prop_pose = array{}
    var Subscriptions : []cancelable = array{}
    RoundStopped : event(logic) = event(logic){}

    Stop() : void =
        set Opening = false
        set StandaloneTrackerReset = false
        set RoundRevision = RoundRevision + 1
        RoundStopped.Signal(true)
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}

    RestoreExits(DayLeaves : []creative_prop, DayBarrier : barrier_device, NightLeaves : []creative_prop, NightBarrier : barrier_device) : void =
        DayBarrier.Enable()
        NightBarrier.Enable()
        if (Home.Length = 0):
            set Home = CaptureZodiacPropPoses(DayLeaves + NightLeaves)
        else:
            RestoreZodiacPropPoses(Home)

    SetUpStandaloneTracker(Sigils : tracker_device, Players : []player) : void =
        Sigils.SetTarget(2)
        for (Member : Players):
            Sigils.Reset(Member)
            Sigils.Assign(Member)
            set StandaloneTrackerReset = true

    AssignStandaloneTracker(Sigils : tracker_device, Member : player, PairCleared : logic) : void =
        # An empty round needs to wait for its first player before Reset can run.
        if (not StandaloneTrackerReset?):
            Sigils.Reset(Member)
            set StandaloneTrackerReset = true
        Sigils.Assign(Member)
        if (PairCleared?):
            Sigils.SetValue(2)

    Begin(Campaign : []house_of_twelve_zodiac_progression, PairNumber : int) : logic =
        if (Opening?):
            return false
        if (Progression := Campaign[0]):
            Allowed := Progression.CanPlayPair(PairNumber)
            if (not Allowed?):
                return false
        set Opening = true
        true

    OpenForRound(StartingRevision : int, DayLeaves : []creative_prop, DayBarrier : barrier_device, NightLeaves : []creative_prop, NightBarrier : barrier_device)<suspends> : logic =
        if (StartingRevision <> RoundRevision or not Opening?):
            return false
        Opened := race:
            block:
                RoundStopped.Await()
                false
            block:
                OpenZodiacPairExits(DayLeaves, DayBarrier, NightLeaves, NightBarrier)
                true
        if (Opened?, StartingRevision = RoundRevision, Opening?):
            return true
        false

    Finish(Campaign : []house_of_twelve_zodiac_progression, PairNumber : int, Sigils : tracker_device, Recipient : ?agent) : logic =
        if (not Opening?):
            return false
        set Opening = false
        if (Progression := Campaign[0]):
            return Progression.TryCompletePair(PairNumber)
        if (Recipient?):
            Sigils.SetValue(2)
        true

FindZodiacClearRecipient(Players : []player, Actor : agent) : ?agent =
    for (Member : Players):
        if (Member = Actor):
            return option{Member}
    if (First := Players[0]):
        return option{First}
    false

TriggerZodiacClear(Cue : trigger_device, Recipient : ?agent) : void =
    if (Member := Recipient?):
        Cue.Trigger(Member)
    else:
        Cue.Trigger()

OpenZodiacPairExits(DayLeaves : []creative_prop, DayBarrier : barrier_device, NightLeaves : []creative_prop, NightBarrier : barrier_device)<suspends> : void =
    sync:
        OpenZodiacExit(DayLeaves, DayBarrier)
        OpenZodiacExit(NightLeaves, NightBarrier)

# The hinges are on the landing side of the barrier. Use that offset
# to pick the opening direction from the installed poses.
OpenZodiacExit(Leaves : []creative_prop, Frame : barrier_device)<suspends> : void =
    var Angle : float = 90.0
    if (Left := Leaves[0], Right := Leaves[1], Left.IsValid[], Right.IsValid[]):
        LeftPivot := Left.GetTransform().Translation
        RightPivot := Right.GetTransform().Translation
        AcrossGate := RightPivot - LeftPivot
        TowardLanding := (LeftPivot + RightPivot) * 0.5 - Frame.GetTransform().Translation
        PositiveSwing := CrossProduct(vector3{Z := 1.0}, AcrossGate)
        if (DotProduct(PositiveSwing, TowardLanding) < 0.0):
            set Angle = -90.0
    sync:
        SwingZodiacLeaf(Leaves, 0, Angle)
        SwingZodiacLeaf(Leaves, 1, -Angle)

SwingZodiacLeaf(Leaves : []creative_prop, Index : int, Angle : float)<suspends> : void =
    if (Leaf := Leaves[Index], Leaf.IsValid[]):
        Closed := Leaf.GetTransform()
        OpenRotation := Closed.Rotation.ApplyLocalRotationZ(DegreesToRadians(Angle))
        Result := Leaf.MoveTo(Closed.Translation, OpenRotation, 1.05)
        if (Result = move_to_result.WillNotReachDestination, Leaf.IsValid[]):
            if (Leaf.TeleportTo[Closed.Translation, OpenRotation]):
                return
            Leaf.Hide()
