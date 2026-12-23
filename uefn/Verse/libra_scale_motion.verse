using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }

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

    RequestBalance(LeftMinusRight : int) : void =
        set RequestedDifference = LeftMinusRight
        if (not Moving?, RequestedDifference <> LastHandledDifference):
            set Moving = true
            spawn{MoveToRequestedBalance()}

    # Finish one synchronized move before starting the most recent request.
    # A burst of presses cannot start competing moves on the same prop.
    MoveToRequestedBalance()<suspends> : void =
        loop:
            Difference := RequestedDifference
            if (Difference = LastHandledDifference):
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
                set LastHandledDifference = Difference
            else:
                break
        set Moving = false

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
