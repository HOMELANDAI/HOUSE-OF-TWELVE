using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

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
    var Collected : [int]logic = map{}
    var ReelIndex : int = 0
    var Ready : logic = false
    var TrackerResetForRound : logic = false
    var Subscriptions : []cancelable = array{}

    OnBegin<override>()<suspends> : void =
        StopWatching()
        set Ready = false
        set Collected = map{}
        set ReelIndex = 0
        set TrackerResetForRound = false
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
        if (Campaign[0], Valid?):
            Collection.SetTarget(Catalog.Length)
            for (Member : GetPlayspace().GetPlayers()):
                Collection.Reset(Member)
                Collection.Assign(Member)
                set TrackerResetForRound = true
            Joined := GetPlayspace().PlayerAddedEvent().Subscribe(AssignJoiningPlayer)
            Enter := ProjectionEntry.InteractedWithEvent.Subscribe(EnterProjectionRoom)
            Leave := ReturnToFoyer.InteractedWithEvent.Subscribe(LeaveProjectionRoom)
            Advance := NextReel.InteractedWithEvent.Subscribe(AdvanceReel)
            set Subscriptions = array{Joined, Enter, Leave, Advance}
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
        if (Ready?, Collected.Length = Catalog.Length, Member := player[Actor]):
            Present := IsPresent(Member)
            if (Present?):
                ProjectionArrival.Teleport(Member)

    LeaveProjectionRoom(Actor : agent) : void =
        if (Member := player[Actor]):
            Present := IsPresent(Member)
            if (Present?):
                FoyerArrival.Teleport(Member)

    AdvanceReel(Actor : agent) : void =
        if (Ready?, Collected.Length = Catalog.Length, ReelFrames.Length = ReelTitles.Length, Member := player[Actor]):
            Present := IsPresent(Member)
            if (Present?):
                set ReelIndex = NextZodiacOption(ReelIndex, ReelTitles.Length)
                RefreshReel()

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
