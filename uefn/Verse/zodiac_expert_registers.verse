using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

expert_mark := enum{Sun, Moon, Star}

expert_register_devices := class<concrete>():
    @editable
    Sun : button_device = button_device{}
    @editable
    Moon : button_device = button_device{}
    @editable
    Star : button_device = button_device{}
    @editable
    Status : billboard_device = billboard_device{}

    Show() : void =
        Sun.SetInteractionText(ExpertEnterSunPrompt)
        Moon.SetInteractionText(ExpertEnterMoonPrompt)
        Star.SetInteractionText(ExpertEnterStarPrompt)
        Sun.Enable()
        Moon.Enable()
        Star.Enable()
        Status.ShowText()

    Hide() : void =
        Sun.Disable()
        Moon.Disable()
        Star.Disable()
        Status.HideText()

zodiac_expert_wing_devices := class<concrete>():
    @editable
    First : expert_register_devices = expert_register_devices{}
    @editable
    Second : expert_register_devices = expert_register_devices{}
    @editable
    CommitSignal : button_device = button_device{}
    @editable
    IncomingSignal : billboard_device = billboard_device{}

    Hide() : void =
        First.Hide()
        Second.Hide()
        CommitSignal.Disable()
        IncomingSignal.HideText()

ExpertEnterSunPrompt<localizes> : message = "Enter Sun"
ExpertEnterMoonPrompt<localizes> : message = "Enter Moon"
ExpertEnterStarPrompt<localizes> : message = "Enter Star"
ExpertRegisterSealedPrompt<localizes> : message = "Register sealed"
ExpertSealBothPrompt<localizes> : message = "Seal both registers"
ExpertSealRemainingPrompt<localizes> : message = "Seal the remaining register"
ExpertSendSignalPrompt<localizes> : message = "Send signal"
ExpertRegisterCount<localizes>(Count : int, Total : int) : message = "REGISTER {Count}/{Total}"
ExpertRegisterComplete<localizes> : message = "REGISTER SEALED"
ExpertWrongMark<localizes> : message = "This register reset. Use the engraved rules to choose the marks."
ExpertBothRegistersRequired<localizes> : message = "Seal both registers in this wing before sending its signal."
ExpertSignalReady<localizes> : message = "Both registers are sealed. Send your signal at the bridge."
ExpertNoSignal<localizes> : message = "RELAY WAITING\nNo signal from the opposite wing"
ExpertSignalSent<localizes> : message = "Signal sent. The bridge must receive both signals before the apparatus will respond."
ExpertSignalsRequired<localizes> : message = "Seal both registers in each wing and send both bridge signals first."
ExpertBridgeOpen<localizes> : message = "Both signals received. Read the relay in your wing and operate its apparatus."

zodiac_expert_register := class:
    Stage : codex_study_host
    Wing : zodiac_wing
    Devices : expert_register_devices
    Order : []expert_mark
    var Relay : ?zodiac_expert_wing = false
    var Position : int = 0
    var Subscriptions : []cancelable = array{}

    SetUp() : void =
        Refresh()
        Devices.Show()
        Sun := Devices.Sun.InteractedWithEvent.Subscribe(PressSun)
        Moon := Devices.Moon.InteractedWithEvent.Subscribe(PressMoon)
        Star := Devices.Star.InteractedWithEvent.Subscribe(PressStar)
        set Subscriptions = array{Sun, Moon, Star}

    Stop() : void =
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}
        set Relay = false

    Complete() : logic =
        if (Position = Order.Length):
            return true
        false

    PressSun(Actor : agent) : void =
        ReadMark(Actor, expert_mark.Sun)

    PressMoon(Actor : agent) : void =
        ReadMark(Actor, expert_mark.Moon)

    PressStar(Actor : agent) : void =
        ReadMark(Actor, expert_mark.Star)

    ReadMark(Actor : agent, Mark : expert_mark) : void =
        Allowed := Stage.CanUseWing(Actor, Wing, zodiac_teammate.Reader)
        if (Allowed?, Expected := Order[Position]):
            if (Mark = Expected):
                set Position = Position + 1
            else:
                set Position = 0
                Stage.Notify(Actor, ExpertWrongMark)
            Refresh()
            if (Position = Order.Length):
                for (Button : array{Devices.Sun, Devices.Moon, Devices.Star}):
                    Button.SetInteractionText(ExpertRegisterSealedPrompt)
                if (WingRelay := Relay?):
                    WingRelay.RegisterSealed(Actor)

    Refresh() : void =
        if (Position = Order.Length):
            Devices.Status.SetText(ExpertRegisterComplete)
        else:
            Devices.Status.SetText(ExpertRegisterCount(Position, Order.Length))
        Devices.Status.UpdateDisplay()

zodiac_expert_wing := class:
    Wing : zodiac_wing
    Devices : zodiac_expert_wing_devices
    First : zodiac_expert_register
    Second : zodiac_expert_register
    Signal : message
    var Committed : logic = false

    SetUp() : void =
        set First.Relay = option{Self}
        set Second.Relay = option{Self}
        First.SetUp()
        Second.SetUp()
        Devices.CommitSignal.SetInteractionText(ExpertSealBothPrompt)
        Devices.CommitSignal.Enable()
        Devices.IncomingSignal.SetText(ExpertNoSignal)
        Devices.IncomingSignal.UpdateDisplay()
        Devices.IncomingSignal.ShowText()

    Stop() : void =
        First.Stop()
        Second.Stop()
        Devices.Hide()

    RegisterSealed(Actor : agent) : void =
        FirstReady := First.Complete()
        SecondReady := Second.Complete()
        if (FirstReady?, SecondReady?):
            Devices.CommitSignal.SetInteractionText(ExpertSendSignalPrompt)
            First.Stage.Notify(Actor, ExpertSignalReady)
        else:
            Devices.CommitSignal.SetInteractionText(ExpertSealRemainingPrompt)

zodiac_expert_bridge := class:
    Stage : codex_study_host
    Day : zodiac_expert_wing
    Night : zodiac_expert_wing
    var Subscriptions : []cancelable = array{}

    SetUp() : void =
        Day.SetUp()
        Night.SetUp()
        DaySignal := Day.Devices.CommitSignal.InteractedWithEvent.Subscribe(CommitDay)
        NightSignal := Night.Devices.CommitSignal.InteractedWithEvent.Subscribe(CommitNight)
        set Subscriptions = array{DaySignal, NightSignal}

    Stop() : void =
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}
        Day.Stop()
        Night.Stop()

    CommitDay(Actor : agent) : void =
        Commit(Actor, Day, Night)

    CommitNight(Actor : agent) : void =
        Commit(Actor, Night, Day)

    Commit(Actor : agent, Sender : zodiac_expert_wing, Receiver : zodiac_expert_wing) : void =
        Allowed := Stage.CanUseWing(Actor, Sender.Wing, zodiac_teammate.Reader)
        if (not Allowed? or Sender.Committed?):
            return
        FirstReady := Sender.First.Complete()
        SecondReady := Sender.Second.Complete()
        if (not FirstReady? or not SecondReady?):
            Stage.Notify(Actor, ExpertBothRegistersRequired)
            return

        set Sender.Committed = true
        Sender.Devices.CommitSignal.Disable()
        Receiver.Devices.IncomingSignal.SetText(Sender.Signal)
        Receiver.Devices.IncomingSignal.UpdateDisplay()
        if (Receiver.Committed?):
            Stage.NotifyPair(ExpertBridgeOpen)
        else:
            Stage.Notify(Actor, ExpertSignalSent)

    CanUseApparatus(Actor : agent) : logic =
        if (Day.Committed?, Night.Committed?):
            return true
        Stage.Notify(Actor, ExpertSignalsRequired)
        false

MakeZodiacExpertWing(Stage : codex_study_host, Wing : zodiac_wing, Devices : zodiac_expert_wing_devices, Signal : message, FirstOrder : []expert_mark, SecondOrder : []expert_mark) : zodiac_expert_wing =
    zodiac_expert_wing{
        Wing := Wing,
        Devices := Devices,
        Signal := Signal,
        First := zodiac_expert_register{
            Stage := Stage,
            Wing := Wing,
            Devices := Devices.First,
            Order := FirstOrder
        },
        Second := zodiac_expert_register{
            Stage := Stage,
            Wing := Wing,
            Devices := Devices.Second,
            Order := SecondOrder
        }
    }
