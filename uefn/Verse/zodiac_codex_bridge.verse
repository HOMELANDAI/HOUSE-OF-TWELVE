using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

zodiac_codex_console_devices := class<concrete>():
    @editable
    var Send : button_device = button_device{}
    @editable
    var Incoming : billboard_device = billboard_device{}

    Reset() : void =
        Send.Disable()
        Incoming.ShowText()
        WriteZodiacBoard(Incoming, BridgeWaitingForPage)

BridgeWaitingForPage<localizes> : message = "Your Codex page is at the opposite wing's bridge console."
BridgePageSent<localizes> : message = "Your page is on the opposite wing's Codex board."
BridgePageReady<localizes> : message = "Your Codex page is ready. Read the bridge board in your wing."
BridgeSealNeedsPage<localizes> : message = "Your lock is set. Send your Codex page from this wing's bridge."

zodiac_codex_route := class:
    Stage : codex_study_host
    Roster : zodiac_wing_roster
    SenderWing : zodiac_wing
    SendButton : button_device
    ReceiverBoard : billboard_device
    Page : message
    SenderStudy : ?zodiac_codex_study
    var Sent : logic = false
    var Subscription : ?cancelable = false

    SetUp(Prompt : message) : void =
        SendButton.SetInteractionText(Prompt)
        SendButton.Enable()
        Handle := SendButton.InteractedWithEvent.Subscribe(Send)
        set Subscription = option{Handle}

    Stop() : void =
        if (Handle := Subscription?):
            Handle.Cancel()
            set Subscription = false
        SendButton.Disable()

    Send(Actor : agent) : void =
        Allowed := Stage.CanUseWing(Actor, SenderWing, zodiac_teammate.Reader)
        if (not Allowed?):
            return
        if (not Sent?):
            FolioReady := CanUseZodiacFolio(Actor, SenderStudy)
            if (not FolioReady?):
                return
            set Sent = true
            WriteZodiacBoard(ReceiverBoard, Page)
            if (DayOwner := Roster.Day?, NightOwner := Roster.Night?):
                if (SenderWing = zodiac_wing.Day):
                    Stage.Notify(NightOwner, BridgePageReady)
                else:
                    Stage.Notify(DayOwner, BridgePageReady)
        Stage.Notify(Actor, BridgePageSent)

    CanRead(Actor : agent) : logic =
        if (Sent?):
            return true
        Stage.Notify(Actor, BridgeWaitingForPage)
        false

MakeZodiacCodexRoute(
    Stage : codex_study_host, Roster : zodiac_wing_roster, SenderWing : zodiac_wing,
    Sender : zodiac_codex_console_devices, Receiver : zodiac_codex_console_devices, Page : message, SenderStudy : ?zodiac_codex_study
) : zodiac_codex_route =
    zodiac_codex_route{
        Stage := Stage,
        Roster := Roster,
        SenderWing := SenderWing,
        SendButton := Sender.Send,
        ReceiverBoard := Receiver.Incoming,
        Page := Page,
        SenderStudy := SenderStudy
    }

BridgeSealGuide(Outgoing : ?zodiac_codex_route, Waiting : message) : message =
    if (Route := Outgoing?, not Route.Sent?):
        return BridgeSealNeedsPage
    return Waiting

CanUseZodiacFolio(Actor : agent, Study : ?zodiac_codex_study) : logic =
    if (LocalStudy := Study?):
        return LocalStudy.CanUseRecoveredPage(Actor)
    true

WriteZodiacBoard(Board : billboard_device, Text : message) : void =
    Board.SetText(Text)
    Board.UpdateDisplay()
