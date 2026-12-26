using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }

# A positive difference lowers the left pan. The beam turns around its
# center pivot, while the two hanging assemblies follow their hooks and stay level.
libra_scale_motion := class:
    Beam : creative_prop
    LeftPan : creative_prop
    RightPan : creative_prop
    BeamNeutral : transform
    LeftNeutral : transform
    RightNeutral : transform
    TiltAxis : vector3

    DegreesPerWeight : float = 3.5
    TransitionTime : float = 0.24

    var RequestedDifference : int = 0
    var LastHandledDifference : int = 0
    var Moving : logic = false
    var MotionRevision : int = 0
    MotionStopped : event(logic) = event(logic){}

    ResetBalance() : void =
        set MotionRevision = MotionRevision + 1
        MotionStopped.Signal(true)
        set Moving = false
        set RequestedDifference = 0
        set LastHandledDifference = 0
        RestoreNeutral(Beam, BeamNeutral)
        RestoreNeutral(LeftPan, LeftNeutral)
        RestoreNeutral(RightPan, RightNeutral)

    RestoreNeutral(Part : creative_prop, Neutral : transform) : void =
        if (Part.IsValid[], Part.TeleportTo[Neutral.Translation, Neutral.Rotation]):
            return

    RequestBalance(LeftMinusRight : int) : void =
        set RequestedDifference = LeftMinusRight
        if (not Moving?, RequestedDifference <> LastHandledDifference):
            set Moving = true
            Revision := MotionRevision
            spawn{MoveToRequestedBalance(Revision)}

    MoveToRequestedBalance(Revision : int)<suspends> : void =
        if (Revision <> MotionRevision):
            return
        race:
            MotionStopped.Await()
            MoveToLatestBalance(Revision)
        if (Revision = MotionRevision):
            set Moving = false

    # Finish one synchronized move before starting the most recent request.
    # A burst of presses cannot start competing moves on the same prop.
    MoveToLatestBalance(Revision : int)<suspends> : void =
        loop:
            Difference := RequestedDifference
            if (Revision <> MotionRevision or Difference = LastHandledDifference):
                break
            if (Beam.IsValid[], LeftPan.IsValid[], RightPan.IsValid[]):
                Pivot := BeamNeutral.Translation
                Angle := DegreesToRadians(DegreesPerWeight * (Difference * 1.0))
                Tilt := MakeRotation(TiltAxis, Angle)
                LeftHook := Pivot + Tilt.RotateVector(LeftNeutral.Translation - Pivot)
                RightHook := Pivot + Tilt.RotateVector(RightNeutral.Translation - Pivot)
                BeamAngle := BeamNeutral.Rotation.RotateBy(Tilt)
                sync:
                    Beam.MoveTo(Pivot, BeamAngle, TransitionTime)
                    LeftPan.MoveTo(LeftHook, LeftNeutral.Rotation, TransitionTime)
                    RightPan.MoveTo(RightHook, RightNeutral.Rotation, TransitionTime)
                if (Revision = MotionRevision):
                    set LastHandledDifference = Difference
            else:
                break

MakeLibraScaleMotion(Parts : []creative_prop) : ?libra_scale_motion =
    if:
        Parts.Length = 3
        Beam := Parts[0]
        LeftPan := Parts[1]
        RightPan := Parts[2]
        Beam.IsValid[]
        LeftPan.IsValid[]
        RightPan.IsValid[]
        BeamNeutral := Beam.GetTransform()
        LeftNeutral := LeftPan.GetTransform()
        RightNeutral := RightPan.GetTransform()
        Span := RightNeutral.Translation - LeftNeutral.Translation
        TiltAxis := CrossProduct(Span, vector3{Z := 1.0}).MakeUnitVector[]
    then:
        option{libra_scale_motion{
            Beam := Beam,
            LeftPan := LeftPan,
            RightPan := RightPan,
            BeamNeutral := BeamNeutral,
            LeftNeutral := LeftNeutral,
            RightNeutral := RightNeutral,
            TiltAxis := TiltAxis
        }}
    else:
        false
