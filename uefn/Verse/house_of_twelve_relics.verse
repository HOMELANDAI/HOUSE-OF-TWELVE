using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

zodiac_projection_playtest_channel := class(log_channel){}

zodiac_projection_departure := class:
    RoundNumber : int
    Entering : logic
    RequestedAt : float
    var AwaitingArrival : logic = true

zodiac_relic_installation := class<concrete>():
    @editable
    Pickup : button_device = button_device{}
    @editable
    RelicProp : []creative_prop = array{}

zodiac_relic_record := class:
    Title : message
    ClearsNeeded : int
    SearchArea : message

zodiac_relic_listener := class:
    Hunt : house_of_twelve_relics
    Index : int

    Collect(Actor : agent) : void =
        Hunt.TryCollect(Actor, Index)

RelicForgeSlate<localizes> : message = "Forge Slate"
RelicEmberStrike<localizes> : message = "Ember Strike"
RelicSplitTicket<localizes> : message = "Split Ticket"
RelicBrassCounterweight<localizes> : message = "Brass Counterweight"
RelicVaultKey<localizes> : message = "Vault Key"
RelicCastCoin<localizes> : message = "Cast Coin"
RelicEvidenceSeal<localizes> : message = "Evidence Seal"
RelicNegativeStrip<localizes> : message = "Negative Strip"
RelicTwinExposure<localizes> : message = "Twin Exposure"
RelicSplicedFrame<localizes> : message = "Spliced Frame"
RelicTrailCompass<localizes> : message = "Trail Compass"
RelicHorizonBadge<localizes> : message = "Horizon Badge"
RelicTidalLantern<localizes> : message = "Tidal Lantern"
RelicDrownedKey<localizes> : message = "Drowned Key"
RelicMissionCanister<localizes> : message = "Mission Canister"
RelicLanderToken<localizes> : message = "Lander Token"
RelicLionMedallion<localizes> : message = "Lion Medallion"
RelicSunCrown<localizes> : message = "Sun Crown"
RelicWindLens<localizes> : message = "Wind Lens"
RelicWaterFlask<localizes> : message = "Water Flask"
RelicPressedLeaf<localizes> : message = "Pressed Leaf"
RelicSeedWeight<localizes> : message = "Seed Weight"
RelicSilverFish<localizes> : message = "Silver Fish"
RelicShellReel<localizes> : message = "Shell Reel"
RelicBridgeSplice<localizes> : message = "Bridge Splice"
RelicSerpentFrame<localizes> : message = "Serpent Frame"

RelicProjectionLocked<localizes>(Count : int, Total : int) : message = "PROJECTION ROOM\nRELICS {Count}/{Total}"
RelicProjectionLast<localizes>(Count : int, Total : int, Area : string) : message = "RELICS {Count}/{Total}\nSearch {Area}"
RelicProjectionOpen<localizes>(Total : int) : message = "PROJECTION ROOM OPEN\nRELICS {Total}/{Total}"
RelicPickupPrompt<localizes>(Title : string) : message = "Collect {Title}"
RelicProjectionEntryPrompt<localizes> : message = "Enter projection room"
RelicProjectionReturnPrompt<localizes> : message = "Return to foyer"
RelicCollection<localizes>(Found : string, Count : int, Total : int) : message = "{Found} collected  {Count}/{Total}"
RelicCollectionComplete<localizes> : message = "All 26 relics collected. The projection room is open in the first foyer."
RelicSetupMissing<localizes> : message = "Assign the campaign and 26 separate pickup buttons and props."
RelicReelAries<localizes> : message = "Aries and Libra"
RelicReelTaurus<localizes> : message = "Taurus and Scorpio"
RelicReelGemini<localizes> : message = "Gemini and Sagittarius"
RelicReelCancer<localizes> : message = "Cancer and Capricorn"
RelicReelLeo<localizes> : message = "Leo and Aquarius"
RelicReelVirgo<localizes> : message = "Virgo and Pisces"
RelicAreaThirdLanding<localizes> : message = "Stage 3 landing"
RelicAreaSerpentCourt<localizes> : message = "Serpent Court"
RelicReelTitle<localizes>(Current : int, Total : int, Name : string) : message = "REEL {Current}/{Total}\n{Name}"
RelicNextReelPrompt<localizes> : message = "Next reel"
RelicViewReelPrompt<localizes>(Title : string) : message = "View {Title}"
RelicReelWaiting<localizes> : message = "Collect all relics to start the projector."
RelicReelsNeedSetup<localizes> : message = "PROJECTOR SETUP\nAssign six reel props."

house_of_twelve_relics := class(creative_device):
    @editable
    Campaign : []house_of_twelve_zodiac_progression = array{}
    # Bind the placements in catalog order. Each slot has its own button and prop.
    @editable
    Relics : []zodiac_relic_installation = array{}
    @editable
    Collection : tracker_device = tracker_device{}
    @editable
    Feedback : hud_message_device = hud_message_device{}
    @editable
    ProjectionEntry : button_device = button_device{}
    @editable
    ProjectionStatus : billboard_device = billboard_device{}
    @editable
    ProjectionArrival : teleporter_device = teleporter_device{}
    @editable
    ReturnToFoyer : button_device = button_device{}
    @editable
    FoyerArrival : teleporter_device = teleporter_device{}
    @editable
    NextReel : button_device = button_device{}
    @editable
    ReelStatus : billboard_device = billboard_device{}
    @editable
    ReelFrames : []creative_prop = array{}

    Catalog : []zodiac_relic_record = array{
        zodiac_relic_record{Title := RelicForgeSlate, ClearsNeeded := 0, SearchArea := RelicReelAries},
        zodiac_relic_record{Title := RelicEmberStrike, ClearsNeeded := 0, SearchArea := RelicReelAries},
        zodiac_relic_record{Title := RelicSplitTicket, ClearsNeeded := 0, SearchArea := RelicReelAries},
        zodiac_relic_record{Title := RelicBrassCounterweight, ClearsNeeded := 0, SearchArea := RelicReelAries},
        zodiac_relic_record{Title := RelicVaultKey, ClearsNeeded := 1, SearchArea := RelicReelTaurus},
        zodiac_relic_record{Title := RelicCastCoin, ClearsNeeded := 1, SearchArea := RelicReelTaurus},
        zodiac_relic_record{Title := RelicEvidenceSeal, ClearsNeeded := 1, SearchArea := RelicReelTaurus},
        zodiac_relic_record{Title := RelicNegativeStrip, ClearsNeeded := 1, SearchArea := RelicReelTaurus},
        zodiac_relic_record{Title := RelicTwinExposure, ClearsNeeded := 2, SearchArea := RelicReelGemini},
        zodiac_relic_record{Title := RelicSplicedFrame, ClearsNeeded := 2, SearchArea := RelicReelGemini},
        zodiac_relic_record{Title := RelicTrailCompass, ClearsNeeded := 2, SearchArea := RelicReelGemini},
        zodiac_relic_record{Title := RelicHorizonBadge, ClearsNeeded := 2, SearchArea := RelicReelGemini},
        zodiac_relic_record{Title := RelicTidalLantern, ClearsNeeded := 3, SearchArea := RelicReelCancer},
        zodiac_relic_record{Title := RelicDrownedKey, ClearsNeeded := 3, SearchArea := RelicReelCancer},
        zodiac_relic_record{Title := RelicMissionCanister, ClearsNeeded := 3, SearchArea := RelicReelCancer},
        zodiac_relic_record{Title := RelicLanderToken, ClearsNeeded := 3, SearchArea := RelicReelCancer},
        zodiac_relic_record{Title := RelicLionMedallion, ClearsNeeded := 4, SearchArea := RelicReelLeo},
        zodiac_relic_record{Title := RelicSunCrown, ClearsNeeded := 4, SearchArea := RelicReelLeo},
        zodiac_relic_record{Title := RelicWindLens, ClearsNeeded := 4, SearchArea := RelicReelLeo},
        zodiac_relic_record{Title := RelicWaterFlask, ClearsNeeded := 4, SearchArea := RelicReelLeo},
        zodiac_relic_record{Title := RelicPressedLeaf, ClearsNeeded := 5, SearchArea := RelicReelVirgo},
        zodiac_relic_record{Title := RelicSeedWeight, ClearsNeeded := 5, SearchArea := RelicReelVirgo},
        zodiac_relic_record{Title := RelicSilverFish, ClearsNeeded := 5, SearchArea := RelicReelVirgo},
        zodiac_relic_record{Title := RelicShellReel, ClearsNeeded := 5, SearchArea := RelicReelVirgo},
        # Provisional extra discoveries beyond the two in each Zodiac chamber.
        zodiac_relic_record{Title := RelicBridgeSplice, ClearsNeeded := 3, SearchArea := RelicAreaThirdLanding},
        zodiac_relic_record{Title := RelicSerpentFrame, ClearsNeeded := 6, SearchArea := RelicAreaSerpentCourt}
    }
    ReelTitles : []message = array{RelicReelAries, RelicReelTaurus, RelicReelGemini, RelicReelCancer, RelicReelLeo, RelicReelVirgo}
    ReelRepeatWindowSeconds : float = 0.1
    var Collected : [int]logic = map{}
    var ReelIndex : int = 0
    var ReelAdvanceTimes : [player]float = map{}
    var Ready : logic = false
    var TrackerResetForRound : logic = false
    var Subscriptions : []cancelable = array{}
    ProjectionPlaytestLog : log = log{Channel := zodiac_projection_playtest_channel}
    var ProjectionPlayers : [player]int = map{}
    var ProjectionDepartures : [player]zodiac_projection_departure = map{}

    OnBegin<override>()<suspends> : void =
        StopWatching()
        set Ready = false
        set Collected = map{}
        set ReelIndex = 0
        set ReelAdvanceTimes = map{}
        set TrackerResetForRound = false
        set ProjectionPlayers = map{}
        set ProjectionDepartures = map{}
        ProjectionEntry.SetInteractionText(RelicProjectionEntryPrompt)
        ProjectionEntry.Disable()
        ReturnToFoyer.SetInteractionText(RelicProjectionReturnPrompt)
        NextReel.SetInteractionText(RelicNextReelPrompt)
        NextReel.Disable()
        ReelsInstalled := HasEveryReel()
        if (ReelsInstalled?):
            WriteZodiacBoard(ReelStatus, RelicReelWaiting)
        else:
            Print("Projection Room needs six valid reel props.")
            WriteZodiacBoard(ReelStatus, RelicReelsNeedSetup)
        SetZodiacPropsVisible(ReelFrames, false)
        for (Relic : Relics):
            Relic.Pickup.Disable()
            SetZodiacPropsVisible(Relic.RelicProp, true)

        Valid := HasEveryRelic()
        if (Progression := Campaign[0], Valid?):
            Collection.SetTarget(Catalog.Length)
            for (Member : GetPlayspace().GetPlayers()):
                Collection.Reset(Member)
                Collection.Assign(Member)
                set TrackerResetForRound = true
            Joined := GetPlayspace().PlayerAddedEvent().Subscribe(AssignJoiningPlayer)
            Enter := ProjectionEntry.InteractedWithEvent.Subscribe(UseProjectionEntry)
            Leave := ReturnToFoyer.InteractedWithEvent.Subscribe(UseProjectionReturn)
            Advance := NextReel.InteractedWithEvent.Subscribe(AdvanceReel)
            Returned := FoyerArrival.TeleportedEvent.Subscribe(ArriveInFoyer)
            set Subscriptions = array{Joined, Enter, Leave, Advance, Returned}
            if (Progression.LogCampaignPlaytestEvents?):
                Entered := ProjectionArrival.TeleportedEvent.Subscribe(ArriveInProjectionRoom)
                Left := GetPlayspace().PlayerRemovedEvent().Subscribe(ClearProjectionDeparture)
                set Subscriptions = Subscriptions + array{Entered, Left}
            set Ready = true
            for (Index -> Relic : Relics):
                if (Record := Catalog[Index]):
                    Relic.Pickup.SetInteractionText(RelicPickupPrompt(Localize(Record.Title)))
                Listener := zodiac_relic_listener{Hunt := Self, Index := Index}
                Pickup := Relic.Pickup.InteractedWithEvent.Subscribe(Listener.Collect)
                set Subscriptions = Subscriptions + array{Pickup}
                Relic.Pickup.Enable()
            RefreshCollection()
        else:
            WriteZodiacBoard(ProjectionStatus, RelicSetupMissing)

    HasEveryRelic() : logic =
        if (Relics.Length <> Catalog.Length):
            return false
        var PropAnchors : []vector3 = array{}
        var PickupAnchors : []vector3 = array{}
        for (Relic : Relics):
            if (Prop := Relic.RelicProp[0], Prop.IsValid[]):
                PropAnchor := Prop.GetTransform().Translation
                PickupAnchor := Relic.Pickup.GetTransform().Translation
                PropUsed := HasRelicAnchor(PropAnchors, PropAnchor)
                PickupUsed := HasRelicAnchor(PickupAnchors, PickupAnchor)
                if (PropUsed? or PickupUsed?):
                    return false
                set PropAnchors = PropAnchors + array{PropAnchor}
                set PickupAnchors = PickupAnchors + array{PickupAnchor}
        if (PropAnchors.Length = Catalog.Length):
            return true
        false

    HasRelicAnchor(Anchors : []vector3, Anchor : vector3) : logic =
        for (Existing : Anchors):
            if (Existing.X = Anchor.X, Existing.Y = Anchor.Y, Existing.Z = Anchor.Z):
                return true
        false

    HasEveryReel() : logic =
        if (ReelFrames.Length <> ReelTitles.Length):
            return false
        for (Frame : ReelFrames):
            if (not Frame.IsValid[]):
                return false
        true

    OnEnd<override>() : void =
        set Ready = false
        StopWatching()

    StopWatching() : void =
        for (Subscription : Subscriptions):
            Subscription.Cancel()
        set Subscriptions = array{}

    TryCollect(Actor : agent, Index : int) : void =
        if (Ready?, Member := player[Actor], Progression := Campaign[0], Relic := Relics[Index], Record := Catalog[Index], not Collected[Index]?):
            Accessible := Progression.CanSearchRelics(Record.ClearsNeeded)
            Present := IsPresent(Member)
            if (Accessible?, Present?, set Collected[Index] = true):
                Relic.Pickup.Disable()
                SetZodiacPropsVisible(Relic.RelicProp, false)
                RefreshCollection()
                if (Collected.Length = Catalog.Length):
                    ProjectionEntry.Enable()
                    RefreshReel()
                    Feedback.Show(RelicCollectionComplete, ?DisplayTime := 7.0)
                else:
                    Feedback.Show(RelicCollection(Localize(Record.Title), Collected.Length, Catalog.Length), ?DisplayTime := 4.0)

    IsPresent(Member : player) : logic =
        for (Present : GetPlayspace().GetPlayers()):
            if (Present = Member):
                return true
        false

    RefreshCollection() : void =
        Count := Collected.Length
        Collection.SetValue(Count)
        if (Count = Catalog.Length):
            WriteZodiacBoard(ProjectionStatus, RelicProjectionOpen(Catalog.Length))
            return

        if (Count = Catalog.Length - 1):
            for (Index -> Record : Catalog):
                if (not Collected[Index]?):
                    WriteZodiacBoard(ProjectionStatus, RelicProjectionLast(Count, Catalog.Length, Localize(Record.SearchArea)))
                    return

        WriteZodiacBoard(ProjectionStatus, RelicProjectionLocked(Count, Catalog.Length))

    AssignJoiningPlayer(Member : player) : void =
        if (Ready?):
            if (not TrackerResetForRound?):
                Collection.Reset(Member)
                set TrackerResetForRound = true
            Collection.Assign(Member)
            Collection.SetValue(Collected.Length)

    EnterProjectionRoom(Actor : agent) : void =
        TravelToProjectionDestination(Actor, ProjectionArrival, true, false)

    LeaveProjectionRoom(Actor : agent) : void =
        TravelToProjectionDestination(Actor, FoyerArrival, false, false)

    UseProjectionEntry(Actor : agent) : void =
        TravelToProjectionDestination(Actor, ProjectionArrival, true, true)

    UseProjectionReturn(Actor : agent) : void =
        TravelToProjectionDestination(Actor, FoyerArrival, false, true)

    TravelToProjectionDestination(Actor : agent, Destination : teleporter_device, Entering : logic, FromButton : logic) : void =
        if (Entering? and (not Ready? or Collected.Length <> Catalog.Length)):
            return
        if (Member := player[Actor]):
            Present := IsPresent(Member)
            if (Present?):
                ClearProjectionDeparture(Member)
                if (FromButton?):
                    RecordProjectionDeparture(Member, Entering)
                Destination.Teleport(Member)

    ClearProjectionDeparture(Member : player) : void =
        if (Departure := ProjectionDepartures[Member]):
            set Departure.AwaitingArrival = false

    ProjectionTraceRound() : int =
        if (Ready?, Collected.Length = Catalog.Length, Progression := Campaign[0], Progression.LogCampaignPlaytestEvents?, Progression.DifficultyLocked?):
            return Progression.PlaytestRound
        0

    RecordProjectionDeparture(Member : player, Entering : logic) : void =
        Revision := ProjectionTraceRound()
        if (Revision > 0):
            Now := GetSimulationElapsedTime()
            Departure := zodiac_projection_departure{RoundNumber := Revision, Entering := Entering, RequestedAt := Now}
            if (set ProjectionDepartures[Member] = Departure):
                if (Entering?):
                    RecordProjectionEvent(Member, Revision, "enter_pressed")
                else:
                    RecordProjectionEvent(Member, Revision, "return_pressed")

    ArriveInProjectionRoom(Actor : agent) : void =
        RecordProjectionArrival(Actor, true)

    ArriveInFoyer(Actor : agent) : void =
        RecordProjectionArrival(Actor, false)
        if (Ready?, Collected.Length = Catalog.Length, Member := player[Actor], Progression := Campaign[0]):
            Present := IsPresent(Member)
            if (Present?):
                Progression.AnnounceResume(Member)

    RecordProjectionArrival(Actor : agent, Entering : logic) : void =
        Revision := ProjectionTraceRound()
        if (Revision > 0, Member := player[Actor], Departure := ProjectionDepartures[Member], Departure.AwaitingArrival?, Departure.RoundNumber = Revision, Departure.Entering = Entering):
            set Departure.AwaitingArrival = false
            Elapsed := GetSimulationElapsedTime() - Departure.RequestedAt
            Present := IsPresent(Member)
            if (Present?, Elapsed <= 8.0):
                if (Entering?):
                    RecordProjectionEvent(Member, Revision, "enter_arrived")
                else:
                    RecordProjectionEvent(Member, Revision, "return_arrived")

    ProjectionPlayerNumber(Member : player) : int =
        if (Existing := ProjectionPlayers[Member]):
            return Existing
        NextPlayer := ProjectionPlayers.Length + 1
        if (set ProjectionPlayers[Member] = NextPlayer):
            return NextPlayer
        0

    RecordProjectionEvent(Member : player, Revision : int, EventName : string) : void =
        PlayerSlot := ProjectionPlayerNumber(Member)
        if (PlayerSlot > 0):
            Count := Collected.Length
            ReelReady := HasEveryReel()
            var VisibleReel : int = 0
            if (ReelReady?):
                set VisibleReel = ReelIndex + 1
            ProjectionPlaytestLog.Print("HOT_PROJECTION_V1 round={Revision} player={PlayerSlot} event={EventName} relics={Count} reel={VisibleReel}")

    AdvanceReel(Actor : agent) : void =
        if (Ready?, Collected.Length = Catalog.Length, ReelFrames.Length = ReelTitles.Length, Member := player[Actor]):
            Present := IsPresent(Member)
            Now := GetSimulationElapsedTime()
            # The button can report the same press again on the next simulation update.
            if (Previous := ReelAdvanceTimes[Member], Now - Previous < ReelRepeatWindowSeconds):
                return
            if (Present?, set ReelAdvanceTimes[Member] = Now):
                set ReelIndex = NextZodiacOption(ReelIndex, ReelTitles.Length)
                RefreshReel()
                Revision := ProjectionTraceRound()
                if (Revision > 0):
                    RecordProjectionEvent(Member, Revision, "reel_advanced")

    RefreshReel() : void =
        SetZodiacPropsVisible(ReelFrames, false)
        ReelsInstalled := HasEveryReel()
        if (ReelsInstalled?, Frame := ReelFrames[ReelIndex], Title := ReelTitles[ReelIndex]):
            Frame.Show()
            WriteZodiacBoard(ReelStatus, RelicReelTitle(ReelIndex + 1, ReelTitles.Length, Localize(Title)))
            Next := NextZodiacOption(ReelIndex, ReelTitles.Length)
            if (NextTitle := ReelTitles[Next]):
                NextReel.SetInteractionText(RelicViewReelPrompt(Localize(NextTitle)))
            NextReel.Enable()
        else:
            NextReel.Disable()
            NextReel.SetInteractionText(RelicNextReelPrompt)
            WriteZodiacBoard(ReelStatus, RelicReelsNeedSetup)
