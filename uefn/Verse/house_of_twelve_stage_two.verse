using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }
using { /Verse.org/Simulation/Tags }

pair2_sigils := class(tag){}
pair2_stagecleared := class(tag){}
pair2_taurus_sendarchivepage := class(tag){}
pair2_taurus_codex := class(tag){}
pair2_taurus_status := class(tag){}
pair2_taurus_crown := class(tag){}
pair2_taurus_key := class(tag){}
pair2_taurus_bell := class(tag){}
pair2_taurus_seal := class(tag){}
pair2_taurus_exitbarrier := class(tag){}
pair2_scorpio_sendvaultpage := class(tag){}
pair2_scorpio_codex := class(tag){}
pair2_scorpio_status := class(tag){}
pair2_scorpio_moon := class(tag){}
pair2_scorpio_tide := class(tag){}
pair2_scorpio_root := class(tag){}
pair2_scorpio_seal := class(tag){}
pair2_scorpio_exitbarrier := class(tag){}

vault_of_offerings_devices := class<concrete>():
    @editable
    var SendArchivePage : button_device = button_device{}
    @editable
    var Codex : billboard_device = billboard_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var Crown : button_device = button_device{}
    @editable
    var Key : button_device = button_device{}
    @editable
    var Bell : button_device = button_device{}
    @editable
    var Seal : button_device = button_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lamps in Crown, Key, Bell order.
    @editable
    HeldLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

witness_archive_devices := class<concrete>():
    @editable
    var SendVaultPage : button_device = button_device{}
    @editable
    var Codex : billboard_device = billboard_device{}
    @editable
    var Status : billboard_device = billboard_device{}
    @editable
    var Moon : button_device = button_device{}
    @editable
    var Tide : button_device = button_device{}
    @editable
    var Root : button_device = button_device{}
    @editable
    var Seal : button_device = button_device{}
    @editable
    var ExitBarrier : barrier_device = barrier_device{}
    @editable
    ExitLeaves : []creative_prop = array{}
    # Optional lamps in Moon, Tide, Root order.
    @editable
    WitnessLamps : []customizable_light_device = array{}
    @editable
    Study : []stage_one_study_devices = array{}
    @editable
    Expert : []zodiac_expert_wing_devices = array{}

# Stage 2 room names, evidence and solutions are development prototypes.
VaultPage<localizes> : message = "Keep the token that opens a door. Return the other two tokens to their niches, then seal the vault."
ArchivePage<localizes> : message = "The moon rose first. The tide followed it. The root was entered later. Reveal the first two witnesses in order, then seal the record."
VaultAwaitingPage<localizes> : message = "The Vault needs the ledger from the Night Wing's bridge console."
ArchiveAwaitingPage<localizes> : message = "The Archive needs the witness page from the Day Wing's bridge console."
VaultDelivered<localizes> : message = "The ledger is on the Vault of Offerings Codex board."
ArchiveDelivered<localizes> : message = "The witness page is on the Witness Archive Codex board."
StageTwoLocked<localizes> : message = "Clear the Aries and Libra chambers to open Stage 2."
StageTwoOtherWing<localizes> : message = "In co-op, your partner handles the other wing's controls."
SendWitnessPagePrompt<localizes> : message = "Send the witness page"
SendVaultLedgerPrompt<localizes> : message = "Send the vault ledger"
VaultCrownName<localizes> : message = "crown"
VaultKeyName<localizes> : message = "key"
VaultBellName<localizes> : message = "bell"
ReturnOfferingPrompt<localizes>(Token : string) : message = "Return the {Token}"
TakeOfferingPrompt<localizes>(Token : string) : message = "Take the {Token}"
SealVaultPrompt<localizes> : message = "Seal the vault"
VaultSealedPrompt<localizes> : message = "Vault sealed"
OfferingHeld<localizes> : message = "Held"
OfferingReturned<localizes> : message = "Returned"
OfferingsStatus<localizes>(Crown : string, Key : string, Bell : string) : message = "Crown {Crown}\nKey {Key}\nBell {Bell}"
VaultWrongOfferings<localizes> : message = "The vault stays closed. Check the bridge clue for the one token to keep."
VaultSealed<localizes> : message = "Taurus sigil set. Both exits open when Scorpio's record is sealed."
VaultPendingWitnessPage<localizes> : message = "Taurus sigil set.\nSend the witness page from the Day bridge."
RevealMoonPrompt<localizes> : message = "Reveal Moon"
RevealTidePrompt<localizes> : message = "Reveal Tide"
RevealRootPrompt<localizes> : message = "Reveal Root"
SealRecordPrompt<localizes> : message = "Seal the record"
WitnessesReadyPrompt<localizes> : message = "Record ready"
RecordSealedPrompt<localizes> : message = "Record sealed"
WitnessesNone<localizes> : message = "No witnesses revealed"
WitnessesMoon<localizes> : message = "1. Moon"
WitnessesReady<localizes> : message = "1. Moon\n2. Tide\nSeal the record"
WrongWitness<localizes> : message = "The shutters reset. Check the order of the two witnesses."
WitnessesIncomplete<localizes> : message = "Reveal both witnesses in order before sealing the record."
ArchiveSealed<localizes> : message = "Scorpio sigil set. Both exits open when Taurus's vault is sealed."
ArchivePendingVaultLedger<localizes> : message = "Scorpio sigil set.\nSend the vault ledger from the Night bridge."
StageTwoCleared<localizes> : message = "Stage 2 cleared. Taurus and Scorpio sigils collected. Both exits are open."
VaultCompleteStatus<localizes> : message = "Taurus sigil set. Both exits are open."
ArchiveCompleteStatus<localizes> : message = "Scorpio sigil set. Both exits are open."

house_of_twelve_stage_two := class(creative_device, codex_study_host):
    @editable
    Taurus : vault_of_offerings_devices = vault_of_offerings_devices{}
    @editable
    Scorpio : witness_archive_devices = witness_archive_devices{}
    @editable
    var Feedback : hud_message_device = hud_message_device{}
    @editable
    var Sigils : tracker_device = tracker_device{}
    @editable
    var StageCleared : trigger_device = trigger_device{}
    # Use one campaign controller for the full island. An empty array allows
    # the pair to be tested on its own.
    @editable
    Campaign : []house_of_twelve_zodiac_progression = array{}
    @editable
    Difficulty : stage_one_difficulty = stage_one_difficulty.Easy

    PairNumber : int = 2
    WitnessOrder : []int = array{0, 1}
    var Wings : zodiac_wing_roster = zodiac_wing_roster{}
    var Ready : logic = false
    var HeldOfferings : []logic = array{true, true, true}
    var WitnessesRevealed : int = 0
    var VaultPageReceived : logic = false
    var ArchivePageReceived : logic = false
    var VaultSolved : logic = false
    var ArchiveSolved : logic = false
    var PairCleared : logic = false
    ExitFlow : zodiac_pair_exit_flow = zodiac_pair_exit_flow{}
    var TaurusStudy : ?zodiac_codex_study = false
    var ScorpioStudy : ?zodiac_codex_study = false
    var ExpertBridge : ?zodiac_expert_bridge = false

    # The placed native devices can override the corresponding editor references.
    BindTaggedDevices() : void =
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_sendarchivepage), Bound := button_device[ObjectRef]):
            set Taurus.SendArchivePage = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_codex), Bound := billboard_device[ObjectRef]):
            set Taurus.Codex = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_status), Bound := billboard_device[ObjectRef]):
            set Taurus.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_crown), Bound := button_device[ObjectRef]):
            set Taurus.Crown = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_key), Bound := button_device[ObjectRef]):
            set Taurus.Key = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_bell), Bound := button_device[ObjectRef]):
            set Taurus.Bell = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_seal), Bound := button_device[ObjectRef]):
            set Taurus.Seal = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_taurus_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Taurus.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_sendvaultpage), Bound := button_device[ObjectRef]):
            set Scorpio.SendVaultPage = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_codex), Bound := billboard_device[ObjectRef]):
            set Scorpio.Codex = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_status), Bound := billboard_device[ObjectRef]):
            set Scorpio.Status = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_moon), Bound := button_device[ObjectRef]):
            set Scorpio.Moon = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_tide), Bound := button_device[ObjectRef]):
            set Scorpio.Tide = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_root), Bound := button_device[ObjectRef]):
            set Scorpio.Root = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_seal), Bound := button_device[ObjectRef]):
            set Scorpio.Seal = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_scorpio_exitbarrier), Bound := barrier_device[ObjectRef]):
            set Scorpio.ExitBarrier = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair1_feedback), Bound := hud_message_device[ObjectRef]):
            set Feedback = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_sigils), Bound := tracker_device[ObjectRef]):
            set Sigils = Bound
        for (ObjectRef : FindCreativeObjectsWithTag(pair2_stagecleared), Bound := trigger_device[ObjectRef]):
            set StageCleared = Bound

    OnBegin<override>()<suspends> : void =
        BindTaggedDevices()
        StopRound()
        Revision := ExitFlow.RoundRevision
        ResetPuzzle()
        if (Progression := Campaign[0]):
            set Wings = Progression.Wings
        else:
            set Wings = zodiac_wing_roster{}
            Playspace := GetPlayspace()
            Joined := Playspace.PlayerAddedEvent().Subscribe(OnPlayerAdded)
            Left := Playspace.PlayerRemovedEvent().Subscribe(OnPlayerRemoved)
            set ExitFlow.Subscriptions = array{Joined, Left}
            Players := Playspace.GetPlayers()
            ExitFlow.SetUpStandaloneTracker(Sigils, Players)
            for (Member : Players):
                Wings.Assign(Member)

        Mode := ResolveZodiacDifficulty(Difficulty, Campaign)
        if (Revision <> ExitFlow.RoundRevision):
            return
        SetUpCodexStudies(Mode)
        SetUpExpert(Mode)
        if (Campaign[0]):
            if (Mode = stage_one_difficulty.Intermediate, not TaurusStudy?):
                ShowEvidenceError(ZodiacStudySetupMissing)
                return
            if (Mode = stage_one_difficulty.Expert, not ExpertBridge?):
                ShowEvidenceError(ZodiacExpertSetupMissing)
                return

        if (not ExpertBridge?):
            Taurus.SendArchivePage.Enable()
            Scorpio.SendVaultPage.Enable()
        set ExitFlow.Subscriptions = ExitFlow.Subscriptions + array{
            Taurus.SendArchivePage.InteractedWithEvent.Subscribe(SendArchivePage),
            Taurus.Crown.InteractedWithEvent.Subscribe(ToggleCrown),
            Taurus.Key.InteractedWithEvent.Subscribe(ToggleKey),
            Taurus.Bell.InteractedWithEvent.Subscribe(ToggleBell),
            Taurus.Seal.InteractedWithEvent.Subscribe(SealVault),
            Scorpio.SendVaultPage.InteractedWithEvent.Subscribe(SendVaultPage),
            Scorpio.Moon.InteractedWithEvent.Subscribe(RevealMoon),
            Scorpio.Tide.InteractedWithEvent.Subscribe(RevealTide),
            Scorpio.Root.InteractedWithEvent.Subscribe(RevealRoot),
            Scorpio.Seal.InteractedWithEvent.Subscribe(SealArchive)
        }
        set Ready = true

    OnEnd<override>() : void =
        StopRound()

    StopRound() : void =
        set Ready = false
        ExitFlow.Stop()
        StopZodiacEvidence(TaurusStudy, ScorpioStudy, ExpertBridge)
        set TaurusStudy = false
        set ScorpioStudy = false
        set ExpertBridge = false

    ResetPuzzle() : void =
        set HeldOfferings = array{true, true, true}
        set WitnessesRevealed = 0
        set VaultPageReceived = false
        set ArchivePageReceived = false
        set VaultSolved = false
        set ArchiveSolved = false
        set PairCleared = false
        ExitFlow.RestoreExits(Taurus.ExitLeaves, Taurus.ExitBarrier, Scorpio.ExitLeaves, Scorpio.ExitBarrier)
        Taurus.Codex.ShowText()
        Scorpio.Codex.ShowText()
        Taurus.SendArchivePage.Disable()
        Scorpio.SendVaultPage.Disable()
        WriteBoard(Taurus.Codex, VaultAwaitingPage)
        WriteBoard(Scorpio.Codex, ArchiveAwaitingPage)
        Taurus.SendArchivePage.SetInteractionText(SendWitnessPagePrompt)
        Scorpio.SendVaultPage.SetInteractionText(SendVaultLedgerPrompt)
        Taurus.Seal.SetInteractionText(SealVaultPrompt)
        Scorpio.Moon.SetInteractionText(RevealMoonPrompt)
        Scorpio.Tide.SetInteractionText(RevealTidePrompt)
        Scorpio.Root.SetInteractionText(RevealRootPrompt)
        Scorpio.Seal.SetInteractionText(SealRecordPrompt)
        RefreshVault()
        RefreshArchive()

    OnPlayerAdded(Member : player) : void =
        Wings.Assign(Member)
        ExitFlow.AssignStandaloneTracker(Sigils, Member, PairCleared)

    OnPlayerRemoved(Member : player) : void =
        Wings.Remove(Member)

    CanUseWing<override>(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        if (not Ready?):
            return false
        if (PairCleared?):
            Notify(Actor, StageTwoCleared)
            return false
        if (Progression := Campaign[0]):
            Open := Progression.CanPlayPair(PairNumber)
            if (not Open?):
                Notify(Actor, StageTwoLocked)
                return false
        if (Member := player[Actor]):
            Allowed := Wings.CanUse(Member, Wing)
            if (Allowed?):
                return Wings.CanUseTeammate(Actor, Teammate)
            Notify(Actor, StageTwoOtherWing)
        false

    SetUpCodexStudies(Mode : stage_one_difficulty) : void =
        for (Setup : Taurus.Study):
            Setup.Disable()
        for (Setup : Scorpio.Study):
            Setup.Disable()
        if (Mode = stage_one_difficulty.Intermediate):
            if (VaultDevices := Taurus.Study[0], ArchiveDevices := Scorpio.Study[0]):
                VaultStudy := MakeTaurusStudy(Self, VaultDevices)
                ArchiveStudy := MakeScorpioStudy(Self, ArchiveDevices)
                set TaurusStudy = option{VaultStudy}
                set ScorpioStudy = option{ArchiveStudy}
                VaultStudy.SetUp()
                ArchiveStudy.SetUp()
                return
            else if (Campaign.Length = 0):
                Print("Stage 2 is using Easy. Intermediate needs a Codex study setup in each wing.")

    SetUpExpert(Mode : stage_one_difficulty) : void =
        for (Setup : Taurus.Expert):
            Setup.Hide()
        for (Setup : Scorpio.Expert):
            Setup.Hide()
        if (Mode = stage_one_difficulty.Expert):
            if (DayDevices := Taurus.Expert[0], NightDevices := Scorpio.Expert[0]):
                Bridge := MakeStageTwoExpertBridge(Self, DayDevices, NightDevices)
                set ExpertBridge = option{Bridge}
                Taurus.Codex.HideText()
                Scorpio.Codex.HideText()
                Taurus.SendArchivePage.Disable()
                Scorpio.SendVaultPage.Disable()
                Bridge.SetUp()
                return
            else if (Campaign.Length = 0):
                Print("Stage 2 starts on Easy. Expert needs registers and a bridge relay in both wings.")

    ShowEvidenceError(Text : message) : void =
        Taurus.SendArchivePage.Disable()
        Scorpio.SendVaultPage.Disable()
        WriteBoard(Taurus.Status, Text)
        WriteBoard(Scorpio.Status, Text)

    StudyForWing(Wing : zodiac_wing) : ?zodiac_codex_study =
        if (Wing = zodiac_wing.Day):
            return TaurusStudy
        return ScorpioStudy

    CanActAfterStudy(Actor : agent, Wing : zodiac_wing, Teammate : zodiac_teammate) : logic =
        Allowed := CanUseWing(Actor, Wing, Teammate)
        if (not Allowed?):
            return false
        Study := StudyForWing(Wing)
        if (LocalStudy := Study?):
            return LocalStudy.CanUseRecoveredPage(Actor)
        true

    SendArchivePage(Actor : agent) : void =
        if (ExpertBridge?):
            return
        Allowed := CanActAfterStudy(Actor, zodiac_wing.Day, zodiac_teammate.Reader)
        if (Allowed?):
            if (not ArchivePageReceived?):
                set ArchivePageReceived = true
                WriteBoard(Scorpio.Codex, ArchivePage)
                if (VaultSolved?):
                    RefreshVault()
                if (Wings.Day?, Reader := Wings.Night?):
                    Notify(Reader, ArchiveDelivered)
            Notify(Actor, ArchiveDelivered)

    SendVaultPage(Actor : agent) : void =
        if (ExpertBridge?):
            return
        Allowed := CanActAfterStudy(Actor, zodiac_wing.Night, zodiac_teammate.Reader)
        if (Allowed?):
            if (not VaultPageReceived?):
                set VaultPageReceived = true
                WriteBoard(Taurus.Codex, VaultPage)
                if (ArchiveSolved?):
                    RefreshArchive()
                if (Wings.Night?, Reader := Wings.Day?):
                    Notify(Reader, VaultDelivered)
            Notify(Actor, VaultDelivered)

    CanWorkVault(Actor : agent, Teammate : zodiac_teammate) : logic =
        Allowed := CanActAfterStudy(Actor, zodiac_wing.Day, Teammate)
        if (not Allowed?):
            return false
        if (VaultSolved?):
            Notify(Actor, VaultSealGuide())
            return false
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        if (not VaultPageReceived?):
            Notify(Actor, VaultAwaitingPage)
            return false
        true

    ToggleCrown(Actor : agent) : void =
        ToggleOffering(Actor, 0)

    ToggleKey(Actor : agent) : void =
        ToggleOffering(Actor, 1)

    ToggleBell(Actor : agent) : void =
        ToggleOffering(Actor, 2)

    ToggleOffering(Actor : agent, Index : int) : void =
        Allowed := CanWorkVault(Actor, zodiac_teammate.Mechanist)
        if (Allowed?, Held := HeldOfferings[Index]):
            var Keep : logic = true
            if (Held?):
                set Keep = false
            if (set HeldOfferings[Index] = Keep):
                RefreshVault()

    SealVault(Actor : agent) : void =
        Allowed := CanWorkVault(Actor, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        if (Crown := HeldOfferings[0], Key := HeldOfferings[1], Bell := HeldOfferings[2], not Crown?, Key?, not Bell?):
            set VaultSolved = true
            RefreshVault()
            CheckPair(Actor, VaultSealGuide())
        else:
            Notify(Actor, VaultWrongOfferings)

    RefreshVault() : void =
        for (Index -> Lamp : Taurus.HeldLamps):
            if (Held := HeldOfferings[Index], Held?):
                Lamp.TurnOn()
            else:
                Lamp.TurnOff()
        if (VaultSolved?):
            for (Button : array{Taurus.Crown, Taurus.Key, Taurus.Bell, Taurus.Seal}):
                Button.SetInteractionText(VaultSealedPrompt)
            WriteBoard(Taurus.Status, VaultSealGuide())
        else if (Crown := HeldOfferings[0], Key := HeldOfferings[1], Bell := HeldOfferings[2]):
            Taurus.Crown.SetInteractionText(OfferingAction(VaultCrownName, Crown))
            Taurus.Key.SetInteractionText(OfferingAction(VaultKeyName, Key))
            Taurus.Bell.SetInteractionText(OfferingAction(VaultBellName, Bell))
            WriteBoard(Taurus.Status, OfferingsStatus(OfferingText(Crown), OfferingText(Key), OfferingText(Bell)))

    OfferingAction(Token : message, Held : logic) : message =
        if (Held?):
            return ReturnOfferingPrompt(Localize(Token))
        return TakeOfferingPrompt(Localize(Token))

    OfferingText(Held : logic) : string =
        if (Held?):
            return Localize(OfferingHeld)
        return Localize(OfferingReturned)

    VaultSealGuide() : message =
        if (PairCleared?):
            return VaultCompleteStatus
        if (not ExpertBridge?, not ArchivePageReceived?):
            return VaultPendingWitnessPage
        return VaultSealed

    CanWorkArchive(Actor : agent, Teammate : zodiac_teammate) : logic =
        Allowed := CanActAfterStudy(Actor, zodiac_wing.Night, Teammate)
        if (not Allowed?):
            return false
        if (ArchiveSolved?):
            Notify(Actor, ArchiveSealGuide())
            return false
        if (Bridge := ExpertBridge?):
            return Bridge.CanUseApparatus(Actor)
        if (not ArchivePageReceived?):
            Notify(Actor, ArchiveAwaitingPage)
            return false
        true

    RevealMoon(Actor : agent) : void =
        RevealWitness(Actor, 0)

    RevealTide(Actor : agent) : void =
        RevealWitness(Actor, 1)

    RevealRoot(Actor : agent) : void =
        RevealWitness(Actor, 2)

    RevealWitness(Actor : agent, Index : int) : void =
        Allowed := CanWorkArchive(Actor, zodiac_teammate.Mechanist)
        if (not Allowed?):
            return
        if (Expected := WitnessOrder[WitnessesRevealed]):
            if (Index = Expected):
                set WitnessesRevealed = WitnessesRevealed + 1
            else:
                set WitnessesRevealed = 0
                Notify(Actor, WrongWitness)
            RefreshArchive()

    SealArchive(Actor : agent) : void =
        Allowed := CanWorkArchive(Actor, zodiac_teammate.Keeper)
        if (not Allowed?):
            return
        if (WitnessesRevealed = WitnessOrder.Length):
            set ArchiveSolved = true
            RefreshArchive()
            CheckPair(Actor, ArchiveSealGuide())
        else:
            Notify(Actor, WitnessesIncomplete)

    RefreshArchive() : void =
        for (Index -> Lamp : Scorpio.WitnessLamps):
            if (Index < WitnessesRevealed):
                Lamp.TurnOn()
            else:
                Lamp.TurnOff()
        if (ArchiveSolved?):
            for (Button : array{Scorpio.Moon, Scorpio.Tide, Scorpio.Root, Scorpio.Seal}):
                Button.SetInteractionText(RecordSealedPrompt)
            WriteBoard(Scorpio.Status, ArchiveSealGuide())
        else if (WitnessesRevealed = WitnessOrder.Length):
            for (Button : array{Scorpio.Moon, Scorpio.Tide, Scorpio.Root}):
                Button.SetInteractionText(WitnessesReadyPrompt)
            WriteBoard(Scorpio.Status, WitnessesReady)
        else if (WitnessesRevealed = 1):
            WriteBoard(Scorpio.Status, WitnessesMoon)
        else:
            WriteBoard(Scorpio.Status, WitnessesNone)

    ArchiveSealGuide() : message =
        if (PairCleared?):
            return ArchiveCompleteStatus
        if (not ExpertBridge?, not VaultPageReceived?):
            return ArchivePendingVaultLedger
        return ArchiveSealed

    CheckPair(Actor : agent, WaitingForPartner : message) : void =
        if (not Ready? or PairCleared?):
            return
        if (VaultSolved?, ArchiveSolved?):
            Starting := ExitFlow.Begin(Campaign, PairNumber)
            if (not Starting?):
                return
            if (Taurus.ExitLeaves.Length > 0 or Scorpio.ExitLeaves.Length > 0):
                Feedback.Show(ZodiacGatesOpening, ?DisplayTime := 4.0)
                Revision := ExitFlow.RoundRevision
                spawn{OpenPairedExits(Actor, Revision)}
            else:
                FinishPairClear(Actor)
        else:
            Feedback.Show(WaitingForPartner, ?DisplayTime := 6.0)

    OpenPairedExits(Actor : agent, Revision : int)<suspends> : void =
        Opened := ExitFlow.OpenForRound(Revision, Taurus.ExitLeaves, Taurus.ExitBarrier, Scorpio.ExitLeaves, Scorpio.ExitBarrier)
        if (Opened?):
            FinishPairClear(Actor)

    FinishPairClear(Actor : agent) : void =
        Recipient := FindZodiacClearRecipient(GetPlayspace().GetPlayers(), Actor)
        Accepted := ExitFlow.Finish(Campaign, PairNumber, Sigils, Recipient)
        if (not Accepted?):
            return
        set PairCleared = true
        Taurus.ExitBarrier.Disable()
        Scorpio.ExitBarrier.Disable()
        RefreshVault()
        RefreshArchive()
        Feedback.Show(StageTwoCleared, ?DisplayTime := 8.0)
        TriggerZodiacClear(StageCleared, Recipient)

    WriteBoard(Board : billboard_device, Text : message) : void =
        Board.SetText(Text)
        Board.UpdateDisplay()

    Notify<override>(Actor : agent, Text : message) : void =
        Feedback.Show(Actor, Text, ?DisplayTime := 5.0)

    NotifyPair<override>(Text : message) : void =
        Feedback.Show(Text, ?DisplayTime := 5.0)
