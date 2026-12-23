using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }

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
            Leaf.Hide()
