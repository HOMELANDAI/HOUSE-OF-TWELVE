using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

# The handoff specifies three switchable teammates. These roles are prototypes.
zodiac_teammate := enum{Reader, Mechanist, Keeper}

SoloReader<localizes> : message = "Reader"
SoloMechanist<localizes> : message = "Mechanist"
SoloKeeper<localizes> : message = "Keeper"
SoloSwitchReaderPrompt<localizes> : message = "Switch to Reader"
SoloSwitchMechanistPrompt<localizes> : message = "Switch to Mechanist"
SoloSwitchKeeperPrompt<localizes> : message = "Switch to Keeper"
SoloReadClues<localizes> : message = "Verify evidence and send clues."
SoloSetControls<localizes> : message = "Set the room's lock controls."
SoloSealLocks<localizes> : message = "Seal the room's lock."
SoloTeamIntro<localizes> : message = "Solo. Work both wings. Switch teammates at a station."
SoloCoopStatus<localizes> : message = "CO-OP\nWork your assigned wing."
SoloTeammateStatus<localizes>(Name : string, Work : string) : message = "{Name} active\n{Work}"
SoloTeammateNeeded<localizes>(Name : string, Work : string) : message = "Switch to the {Name} at a teammate station. {Work}"

ZodiacTeammateName(Teammate : zodiac_teammate) : message =
    if (Teammate = zodiac_teammate.Mechanist):
        return SoloMechanist
    if (Teammate = zodiac_teammate.Keeper):
        return SoloKeeper
    return SoloReader

ZodiacTeammateWork(Teammate : zodiac_teammate) : message =
    if (Teammate = zodiac_teammate.Mechanist):
        return SoloSetControls
    if (Teammate = zodiac_teammate.Keeper):
        return SoloSealLocks
    return SoloReadClues

zodiac_teammate_station := class<concrete>():
    @editable
    Reader : button_device = button_device{}
    @editable
    Mechanist : button_device = button_device{}
    @editable
    Keeper : button_device = button_device{}
    @editable
    Status : billboard_device = billboard_device{}

house_of_twelve_solo_team := class(creative_device):
    @editable
    Stations : []zodiac_teammate_station = array{}
    @editable
    Feedback : hud_message_device = hud_message_device{}

    var Active : zodiac_teammate = zodiac_teammate.Reader
    var Subscriptions : []cancelable = array{}

    OnBegin<override>()<suspends> : void =
        StopWatching()
        set Active = zodiac_teammate.Reader
        Playspace := GetPlayspace()
        Joined := Playspace.PlayerAddedEvent().Subscribe(RefreshAfterPlayerChange)
        Left := Playspace.PlayerRemovedEvent().Subscribe(RefreshAfterPlayerChange)
        set Subscriptions = array{Joined, Left}
        for (Station : Stations):
            Station.Reader.SetInteractionText(SoloSwitchReaderPrompt)
            Station.Mechanist.SetInteractionText(SoloSwitchMechanistPrompt)
            Station.Keeper.SetInteractionText(SoloSwitchKeeperPrompt)
            ReaderInput := Station.Reader.InteractedWithEvent.Subscribe(ChooseReader)
            MechanistInput := Station.Mechanist.InteractedWithEvent.Subscribe(ChooseMechanist)
            KeeperInput := Station.Keeper.InteractedWithEvent.Subscribe(ChooseKeeper)
            set Subscriptions = Subscriptions + array{ReaderInput, MechanistInput, KeeperInput}
        RefreshStations()

    OnEnd<override>() : void =
        StopWatching()

    StopWatching() : void =
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}

    RefreshAfterPlayerChange(Member : player) : void =
        RefreshStations()

    RefreshStations() : void =
        Players := GetPlayspace().GetPlayers()
        Text := ActiveStatus()
        for (Station : Stations):
            if (Players.Length = 1):
                Station.Reader.Enable()
                Station.Mechanist.Enable()
                Station.Keeper.Enable()
                WriteZodiacBoard(Station.Status, Text)
            else:
                Station.Reader.Disable()
                Station.Mechanist.Disable()
                Station.Keeper.Disable()
                WriteZodiacBoard(Station.Status, SoloCoopStatus)

    ActiveStatus() : message =
        return SoloTeammateStatus(Localize(ZodiacTeammateName(Active)), Localize(ZodiacTeammateWork(Active)))

    ChooseReader(Actor : agent) : void =
        Choose(Actor, zodiac_teammate.Reader)

    ChooseMechanist(Actor : agent) : void =
        Choose(Actor, zodiac_teammate.Mechanist)

    ChooseKeeper(Actor : agent) : void =
        Choose(Actor, zodiac_teammate.Keeper)

    Choose(Actor : agent, Teammate : zodiac_teammate) : void =
        IsSolo := IsSoloPlayer(Actor)
        if (IsSolo?):
            set Active = Teammate
            RefreshStations()
            Feedback.Show(Actor, ActiveStatus(), ?DisplayTime := 4.0)

    IsSoloPlayer(Actor : agent) : logic =
        Players := GetPlayspace().GetPlayers()
        if (Players.Length = 1, Member := player[Actor], OnlyPlayer := Players[0], Member = OnlyPlayer):
            return true
        false

    CanPerform(Actor : agent, Teammate : zodiac_teammate) : logic =
        if (Stations.Length > 0, Active <> Teammate):
            IsSolo := IsSoloPlayer(Actor)
            if (IsSolo?):
                Name := Localize(ZodiacTeammateName(Teammate))
                Work := Localize(ZodiacTeammateWork(Teammate))
                Feedback.Show(Actor, SoloTeammateNeeded(Name, Work), ?DisplayTime := 5.0)
                return false
        true
