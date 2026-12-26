using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

stage_one_difficulty := enum{Easy, Intermediate, Expert}

SetZodiacPropsVisible(Props : []creative_prop, Visible : logic) : void =
    for (Prop : Props):
        if (Prop.IsValid[]):
            if (Visible?):
                Prop.Show()
            else:
                Prop.Hide()

codex_study_host := interface:
    CanUseWing(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic
    Notify(Actor : agent, Text : message) : void
    NotifyPair(Text : message) : void

NextZodiacOption(Current : int, OptionCount : int) : int =
    Next := Current + 1
    if (Next < OptionCount):
        return Next
    0

ZodiacNextOptionPrompt<localizes>(Control : string, Choice : string) : message = "Set {Control} to {Choice}"
ZodiacClearOptionPrompt<localizes>(Control : string) : message = "Clear {Control}"

SetZodiacNextOptionPrompt(Button : button_device, Control : message, Current : int, Options : []message) : void =
    Next := NextZodiacOption(Current, Options.Length)
    if (Choice := Options[Next]):
        # Named apparatus options reserve index zero for Unset.
        if (Next = 0):
            Button.SetInteractionText(ZodiacClearOptionPrompt(Localize(Control)))
        else:
            Button.SetInteractionText(ZodiacNextOptionPrompt(Localize(Control), Localize(Choice)))

SetZodiacControlPrompts(Buttons : []button_device, Prompt : message) : void =
    for (Button : Buttons):
        Button.SetInteractionText(Prompt)

codex_study_station := class<concrete>():
    @editable
    Board : billboard_device = billboard_device{}
    @editable
    ChangeChoice : button_device = button_device{}
    @editable
    ConfirmChoice : button_device = button_device{}

    Show() : void =
        Board.ShowText()
        ChangeChoice.SetInteractionText(StudyChangeChoicePrompt)
        ConfirmChoice.SetInteractionText(StudyConfirmChoicePrompt)
        ChangeChoice.Enable()
        ConfirmChoice.Enable()

    Hide() : void =
        Board.HideText()
        ChangeChoice.Disable()
        ConfirmChoice.Disable()

stage_one_study_devices := class<concrete>():
    @editable
    FirstStation : codex_study_station = codex_study_station{}
    @editable
    SecondStation : codex_study_station = codex_study_station{}
    @editable
    RecoverPage : button_device = button_device{}
    @editable
    RevealPageCues : []trigger_device = array{}
    # Optional props in tray, folio order. The tray's local +X faces the player.
    @editable
    DrawerParts : []creative_prop = array{}

    Disable() : void =
        FirstStation.Hide()
        SecondStation.Hide()
        RecoverPage.Disable()
        SetZodiacPropsVisible(DrawerParts, false)

StudyChangeChoicePrompt<localizes> : message = "Change choice"
StudyConfirmChoicePrompt<localizes> : message = "Confirm choice"
StudySelectOptionPrompt<localizes>(Choice : string) : message = "Select {Choice}"
StudyConfirmOptionPrompt<localizes>(Choice : string) : message = "Confirm {Choice}"
StudyVerifiedPrompt<localizes> : message = "Record verified"
StudyRecoverFolioPrompt<localizes> : message = "Recover the Codex folio"
ZodiacStudySetupMissing<localizes> : message = "This pair needs a Codex study in each wing for Intermediate."
ZodiacExpertSetupMissing<localizes> : message = "This pair needs both registers and a signal relay in each wing for Expert."
StudySelection<localizes>(Prompt : string, Choice : string) : message = "{Prompt}\nSelected {Choice}"
StudyAccepted<localizes>(Choice : string) : message = "Record verified\n{Choice}"
StudyWrongChoice<localizes> : message = "The record rejects this choice. Check its evidence and try again."
StudyPageRevealed<localizes> : message = "Both records agree. Collect the Codex folio at the drawer."
StudyPageRecovered<localizes> : message = "You recovered the other wing's page. Send it from your bridge console."
StudyPageRequired<localizes> : message = "Verify both records and recover the page from your Codex drawer."
StudyFolioReady<localizes> : message = "Collect the Codex folio at the drawer, then use the bridge console."

# Draft 3 supplies the difficulty structure. These Intermediate records are
# prototype clues for the opposite wing, derived from the Stage 1 answers.
CopperLedger<localizes> : message = "Venus's sealed tag marks the copper crate. The iron tag copies the mark with a break in its circle. Which tag is genuine?"
CopperChoice<localizes> : message = "Copper"
IronChoice<localizes> : message = "Iron"
WeightsLedger<localizes> : message = "The crate holds two trays of three weights. Count every weight in one crate."
FourWeights<localizes> : message = "Four weights"
SixWeights<localizes> : message = "Six weights"
EightWeights<localizes> : message = "Eight weights"
MarsCalendar<localizes> : message = "The sealed calendar starts on Monday. Mars owns slot two. An unsealed note reads Friday. Find Mars's day."
EmperorLedger<localizes> : message = "The Emperor's mark shows I before V. Subtract one from five. Which drum number matches?"
ThirdDrum<localizes> : message = "Drum III"
FourthDrum<localizes> : message = "Drum IV"
FifthDrum<localizes> : message = "Drum V"

codex_study_question := class:
    Station : codex_study_station
    Prompt : message
    Options : []message
    CorrectChoice : int
    var Selection : int = 0
    var Verified : logic = false

    Refresh() : void =
        if (Choice := Options[Selection]):
            Selected := Localize(Choice)
            if (Verified?):
                Station.Board.SetText(StudyAccepted(Selected))
                SetZodiacControlPrompts(array{Station.ChangeChoice, Station.ConfirmChoice}, StudyVerifiedPrompt)
            else:
                Station.Board.SetText(StudySelection(Localize(Prompt), Selected))
                Station.ConfirmChoice.SetInteractionText(StudyConfirmOptionPrompt(Selected))
                Next := NextZodiacOption(Selection, Options.Length)
                if (NextChoice := Options[Next]):
                    Station.ChangeChoice.SetInteractionText(StudySelectOptionPrompt(Localize(NextChoice)))
            Station.Board.UpdateDisplay()

zodiac_codex_study := class:
    Stage : codex_study_host
    Wing : zodiac_wing
    Devices : stage_one_study_devices
    First : codex_study_question
    Second : codex_study_question
    DrawerTravelCm : float = 38.0
    DrawerTravelTime : float = 0.34
    var DrawerOpened : logic = false
    var PageRecovered : logic = false
    var Stopped : logic = false
    var Subscriptions : []cancelable = array{}
    var DrawerHome : []zodiac_prop_pose = array{}
    DrawerStopped : event(logic) = event(logic){}

    SetUp() : void =
        set DrawerHome = CaptureZodiacPropPoses(Devices.DrawerParts)
        Devices.RecoverPage.Disable()
        Devices.RecoverPage.SetInteractionText(StudyRecoverFolioPrompt)
        SetZodiacPropsVisible(Devices.DrawerParts, true)
        Devices.FirstStation.Show()
        Devices.SecondStation.Show()
        First.Refresh()
        Second.Refresh()
        set Subscriptions = array{
            First.Station.ChangeChoice.InteractedWithEvent.Subscribe(ChangeFirst),
            First.Station.ConfirmChoice.InteractedWithEvent.Subscribe(ConfirmFirst),
            Second.Station.ChangeChoice.InteractedWithEvent.Subscribe(ChangeSecond),
            Second.Station.ConfirmChoice.InteractedWithEvent.Subscribe(ConfirmSecond),
            Devices.RecoverPage.InteractedWithEvent.Subscribe(Recover)
        }

    Stop() : void =
        set Stopped = true
        DrawerStopped.Signal(true)
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}
        RestoreZodiacPropPoses(DrawerHome)
        Devices.Disable()

    ChangeFirst(Actor : agent) : void =
        Change(Actor, First)

    ChangeSecond(Actor : agent) : void =
        Change(Actor, Second)

    ConfirmFirst(Actor : agent) : void =
        Confirm(Actor, First)

    ConfirmSecond(Actor : agent) : void =
        Confirm(Actor, Second)

    Change(Actor : agent, Question : codex_study_question) : void =
        Allowed := Stage.CanUseWing(Actor, Wing, zodiac_teammate.Reader)
        if (Allowed?, not Question.Verified?):
            set Question.Selection = NextZodiacOption(Question.Selection, Question.Options.Length)
            Question.Refresh()

    Confirm(Actor : agent, Question : codex_study_question) : void =
        Allowed := Stage.CanUseWing(Actor, Wing, zodiac_teammate.Reader)
        if (not Allowed? or Question.Verified?):
            return
        if (Question.Selection <> Question.CorrectChoice):
            Stage.Notify(Actor, StudyWrongChoice)
            return

        set Question.Verified = true
        Question.Refresh()
        # Both records are latched before the first suspension. Only the final
        # verification can start the reveal.
        if (First.Verified?, Second.Verified?):
            spawn{OpenDrawer(Actor)}

    OpenDrawer(Actor : agent)<suspends> : void =
        if (Stopped?):
            return
        Opened := race:
            block:
                DrawerStopped.Await()
                false
            block:
                SlideDrawer()
                true
        if (Opened?, not Stopped?):
            set DrawerOpened = true
            Devices.RecoverPage.Enable()
            Stage.Notify(Actor, StudyPageRevealed)
            for (Cue : Devices.RevealPageCues):
                Cue.Trigger(Actor)

    SlideDrawer()<suspends> : void =
        if (Tray := Devices.DrawerParts[0], Tray.IsValid[]):
            Travel := Tray.GetTransform().Rotation.RotateVector(vector3{X := DrawerTravelCm})
            if (Folio := Devices.DrawerParts[1], Folio.IsValid[]):
                sync:
                    SlideDrawerPart(Tray, Travel)
                    SlideDrawerPart(Folio, Travel)
            else:
                SlideDrawerPart(Tray, Travel)

    SlideDrawerPart(Part : creative_prop, Travel : vector3)<suspends> : void =
        if (Part.IsValid[]):
            Pose := Part.GetTransform()
            Destination := Pose.Translation + Travel
            Result := Part.MoveTo(Destination, Pose.Rotation, DrawerTravelTime)
            if (Result = move_to_result.WillNotReachDestination, not Stopped?, Part.IsValid[]):
                if (not Part.TeleportTo[Destination, Pose.Rotation]):
                    Print("House of Twelve could not place a Codex drawer prop in its open pose.")

    Recover(Actor : agent) : void =
        Allowed := Stage.CanUseWing(Actor, Wing, zodiac_teammate.Reader)
        if (Allowed?, DrawerOpened?, not PageRecovered?):
            set PageRecovered = true
            Devices.RecoverPage.Disable()
            if (Folio := Devices.DrawerParts[1], Folio.IsValid[]):
                Folio.Hide()
            Stage.Notify(Actor, StudyPageRecovered)

    CanUseRecoveredPage(Actor : agent) : logic =
        if (PageRecovered?):
            return true
        if (DrawerOpened?):
            Stage.Notify(Actor, StudyFolioReady)
        else:
            Stage.Notify(Actor, StudyPageRequired)
        false

MakeColdForgeStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Day,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := CopperLedger,
            Options := array{CopperChoice, IronChoice},
            CorrectChoice := 0
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := WeightsLedger,
            Options := array{FourWeights, EightWeights, SixWeights},
            CorrectChoice := 2
        }
    }

MakeHallOfScalesStudy(Stage : codex_study_host, Devices : stage_one_study_devices) : zodiac_codex_study =
    zodiac_codex_study{
        Stage := Stage,
        Wing := zodiac_wing.Night,
        Devices := Devices,
        First := codex_study_question{
            Station := Devices.FirstStation,
            Prompt := MarsCalendar,
            Options := array{MondayName, TuesdayName, FridayName},
            CorrectChoice := 1
        },
        Second := codex_study_question{
            Station := Devices.SecondStation,
            Prompt := EmperorLedger,
            Options := array{FifthDrum, FourthDrum, ThirdDrum},
            CorrectChoice := 1
        }
    }

StopZodiacEvidence(DayStudy : ?zodiac_codex_study, NightStudy : ?zodiac_codex_study, Relay : ?zodiac_expert_bridge) : void =
    if (Study := DayStudy?):
        Study.Stop()
    if (Study := NightStudy?):
        Study.Stop()
    if (Bridge := Relay?):
        Bridge.Stop()
