using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }

# The prop starts with its arrow at Monday. Each position is relative to
# that pose so repeated turns and resets cannot accumulate a rotation error.
forge_calendar_motion := class:
    Pointer : creative_prop
    MondayPose : transform
    AnglePerSlot : float
    var ShownWeekday : int = 0

    ShowWeekday(Index : int) : void =
        if (Index <> ShownWeekday, Pointer.IsValid[]):
            Orientation := MondayPose.Rotation.ApplyLocalRotationY(AnglePerSlot * (Index * 1.0))
            if (Pointer.TeleportTo[MondayPose.Translation, Orientation]):
                set ShownWeekday = Index

MakeForgeCalendarMotion(Parts : []creative_prop, WeekdayCount : int) : ?forge_calendar_motion =
    if (Pointer := Parts[0], Pointer.IsValid[], WeekdayCount > 0):
        option{forge_calendar_motion{
            Pointer := Pointer,
            MondayPose := Pointer.GetTransform(),
            AnglePerSlot := DegreesToRadians(-360.0 / (WeekdayCount * 1.0))
        }}
    else:
        false
