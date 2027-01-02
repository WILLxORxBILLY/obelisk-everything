#!/bin/bash
# Reruns every check of framework-20261223 and reports pass/fail per file.
# Usage: tools/run_all.sh [WORK]   (run tools/setup.sh first with the same WORK)
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
FW="$(cd "$HERE/.." && pwd)"
REPO="$(cd "$FW/.." && pwd)"
WORK="${1:-$HOME/obelisk-check-tools}"
export PATH="$WORK/lean-4.15.0-linux/bin:$PATH"
OBL="$WORK/oblbuild/rust/target/release/obelisk-lang"
ML="$WORK/mathlib"
fail=0
report() { if [ "$2" = 0 ]; then echo "PASS  $1"; else echo "FAIL  $1 ($3)"; fail=1; fi; }

# 1. Lean 4.15.0 core files (finite checks and core proofs)
for f in Chain Cone Gamma Wiring Cycle Geometry Reduce Dynamics Physics LangId CommGauge GenProbTime \
         Firing Candidates Fpolicy Core Extension DynamicsKernel GenProbTimeKernel ReduceKernel WiringCert CostCert SensorCert SignSquare Lincoln Five StartFixesPairs ConstantAfterStep StartFixesWeights Pairs Ledger Threes Sums Particle WitnessIsRecord Copies Net BareCore SmallCodes Cuts CellsCount Answers MenuWords PoolCode Joint Keeper69 Drift73 Moves FourCells Levels Growth Together LawReads LawFork EllisForced TraceReading BothLaws LookIsFire Break81 NoQueryTells WhatIsLeftOut RepeatIsAnEvent WhatMakesItNew WhatIsAStep PathLaw ActsInEveryWorld OnlyThoseTwo OneRule WhatPairsKeep OwnTurn NoSign Still OneEnd Ways SameAndOther OwnRule OwnWays CycleSign SignOutcome RoundBill PastCarrier UnmadeSign EllisJoin EllisCube EllisOwnI EllisCubeLaw EllisCubeSwitch EllisCubeStarts EllisUnrolled FiringAdds KeepOrReplace OnceOrAgain Once CopyUnseen WhatIsCounted lincoln/Forced ThreeFinite WhichPlaces WhoCanMeet OneLawTwoSames WhoWasFirst PairsForDisclosures TheRecordHoldsTheSign WhyTwice OrderEverywhere ReadByARule TurnCarriesFiring OneOpposite Going OnePast Somewhere TwoIsForced StopsForGood CostUnseen TwoCover EllisTwos EllisFours EllisStep EllisSheet EllisKept EllisFour EllisWorld EllisStates EllisThree EllisCells EllisMoments EllisNear EllisPoints EllisForget EllisList EllisSquare EllisJoint SignBit TwiceTurn OrderIsTheSign WhatFiringMakes Disclosures UnchangedReading SeveralPlanes TwoPlaneProfiles LeftOverPlane OneTurnOneMember BringingOneIn NoRulePicksIt EveryChargedIsMade FullSilentSets SameFrame AnyPattern Ports EllisPair Count BondWays; do
  out=$(cd "$FW/checks" && timeout 1200 lean "$f.lean" 2>&1); rc=$?
  echo "$out" | grep -q "error" && rc=1
  report "checks/$f.lean" $rc "see output"
done
for f in NeverMadeScan ActorScan RewriteScan StoppingLawScan WhichStartsScan BalancedScan TwoPairsStarts LooseEndScan EveryWorldScan ShapeScan NoneFavouredScan EveryFrameScan MemoryScan EveryRoundScan LinkTableScan BeatScan TwoCountsScan OneStartScan OneRuleScan WaysScan CubeSignsScan SameAndOtherScan OwnRuleScan OwnWaysScan NoneToSpareScan WhatComesOutScan PaidStepScan ManyProductsScan BondWallScan StringShapeScan CostOfSourceScan OneComparingScan CoherentSourceScan CycleSignScan ActsBillScan SignOutcomeScan RoundBillScan PastCarrierScan UnmadeSignScan TwoUsesScan AllUsesScan OpenSweepScan NoNamesScan BillFrontierScan SignBitScan TwiceTurnScan NoDirectionScan OrderScan MadeScan GrowScan ReadingScan SeveralPlanesScan TwoPlaneScan LeftOverScan OneTurnScan BringingInScan TwoSetsScan PortScan RulesOnMorePairs WhatElseIsRead NoExtraBit HowManyAnswers EveryStart EqualOrOpposite AnyStart HowManyReadings OneWeightScan NeitherSignScan WhatKeepsALeadScan HowReadilyScan InRoundsScan OutsideClockScan EachRunAlikeScan NoNextScan RoundByCountingScan SquareLawScan DepthScan EdgeScan InCommonScan TurnsTravelScan TwoColoursScan BeatsBetweenScan PartAndWholeScan WhatLiesBetweenScan OtherToARegionScan BorderOrContentScan MeanStepsScan EveryStepIsLightScan OneTimeEachScan EvenlyAllRoundScan NoRoundNetScan WhereTheTurnWavesScan WhatPairsKeepScan SixWaysScan OwnTurnScan ThreeWaysScan NoSignScan OneFrameScan LongWavesScan AlwaysLostScan FliesApartScan LinkTurnsScan StillScan OthersHoldScan StringsScan HappenedScan EvenlyScan BondWaysScan ActScan LineScan PastShapeScan StartOrderScan LookBackScan PassingScan MeetingScan BehindScan CountsScan TwinScan BendScan EachWayScan AlikeScan TiedScan PlaceScan RoomRingScan RoundLinkScan BendNewsScan NewtonScan LawCountScan StrongScan MassScan MassAttackScan BothPayScan RuleOfSumsScan NetBlindScan BothPayHalfScan JoinModTwoScan RingTwistScan FactDirectionScan StrengthScan CountScan GrowingScan SharedScan OnePastScan AgreeScan TournamentScan SomewhereScan KeptScan TakeInScan BushScan AgreeBushScan AskingScan AskingStarts AskingSides BetweenScan PortAskingScan TwoAlikeScan EachWithEachScan EveryChangeScan SureIsSureScan OneMotionScan RingOrderScan AllWaysScan EvenRingScan RegionScan ManyRecordsScan StepsScan MirrorScan LastingScan PartnerScan WhyThreeScan RingAngleScan TwoKindsScan FallScan PassOnScan LightScan PushPullScan WhichIsWhichScan WhyTwoScan PairOffScan OneCubeScan JoinedScan SmallMassScan WriterScan BothAtOnceScan SeesBothScan ForGoodScan UnwrittenScan SeenFarScan GrowsFarScan NoFreeScan OwnCountScan LightAndThingsScan SameCubeScan StepWritesScan AllAtOnceScan OneAfterOtherScan WeaveScan PlaceKeepsScan HoldAndPartScan ComesBackScan NobodyGoesScan RolledUpScan WallScan AloneCostsScan WhichNetScan SameAgainScan AllOrNoneScan GetsHeavyScan EachOnceScan BeatIsANameScan; do
  out=$(python3 -I "$FW/checks/$f.py" 2>&1); rc=$?; msg=$(echo "$out" | tail -1)
  # some scans print numbers that the chain uses, so the output must also match the saved log
  if [ $rc = 0 ] && [ "$out" != "$(cat "$FW/checks/$f.log")" ]; then rc=1; msg="output differs from the saved log"; fi
  report "checks/$f.py" $rc "$msg"
done
# step 378: five directions beyond weak fields. About a minute and 5 GB of memory; left out with SKIP_FIVE=1
if [ "${SKIP_FIVE:-0}" != 1 ]; then
  out=$(python3 -I "$FW/checks/StrongFive.py" 2>&1); rc=$?; msg=$(echo "$out" | tail -1)
  if [ $rc = 0 ] && [ "$out" != "$(cat "$FW/checks/StrongFive.log")" ]; then rc=1; msg="output differs from the saved log"; fi
  report "checks/StrongFive.py (step 378)" $rc "$msg"
fi
# PolicyCert imports WiringCert as a module (its viable set and classes are proved there)
mkdir -p "$WORK/olean"
out=$(cd "$FW/checks" && lean -R . -o "$WORK/olean/WiringCert.olean" WiringCert.lean 2>&1 && \
      LEAN_PATH="$WORK/olean" timeout 2400 lean PolicyCert.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/PolicyCert.lean (imports WiringCert)" $rc "see output"
# NoDirection imports the firing rule's PairLaw as a module (the no-priority laws are defined there)
out=$(cd "$FW/checks/firing" && lean -R . -o "$WORK/olean/PairLaw.olean" PairLaw.lean 2>&1 && cd "$FW/checks" && \
      LEAN_PATH="$WORK/olean" timeout 1200 lean NoDirection.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/NoDirection.lean (imports firing/PairLaw)" $rc "see output"
# Now (Lincoln session) imports OnlyThoseTwo as a module
out=$(cd "$FW/checks" && lean -R . -o "$WORK/olean/OnlyThoseTwo.olean" OnlyThoseTwo.lean 2>&1 && \
      LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Now.olean" Now.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Late.olean" Late.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Audit22.olean" Audit22.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean Audit23.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/EveryRun.olean" EveryRun.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean Audit25.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Audit25.olean" Audit25.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Order.olean" Order.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Settled.olean" Settled.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Now176.olean" Now176.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/When.olean" When.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean Audit27.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Now.lean, Late.lean, Audit22.lean, Audit23.lean, EveryRun.lean, Audit25.lean, Order.lean, Now176.lean, Audit27.lean (import OnlyThoseTwo)" $rc "see output"
# When (Maldacena session) imports Now
out=$(cd "$FW/checks" && LEAN_PATH="$WORK/olean" lean When.lean 2>&1 && LEAN_PATH="$WORK/olean" lean Settled.lean 2>&1 && LEAN_PATH="$WORK/olean" lean OneStart.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/When.lean, Settled.lean and OneStart.lean (import Now)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean/Begins.olean" Begins.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Audit30.olean" Audit30.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/OneStart.olean" OneStart.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/EveryWorld.olean" EveryWorld.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean Audit31.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/Silence.olean" Silence.lean 2>&1 && LEAN_PATH="$WORK/olean" lean -o "$WORK/olean/First.olean" First.lean 2>&1 && LEAN_PATH="$WORK/olean" lean Audit32.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Begins.lean, Audit30.lean, EveryWorld.lean, Audit31.lean, Silence.lean, First.lean, Audit32.lean" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean/Answers.olean" Answers.lean 2>&1 && LEAN_PATH="$WORK/olean" lean Audit33.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Audit33.lean (imports Answers)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean/OneFact.olean" OneFact.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean -o "$WORK/olean/Audit34.olean" Audit34.lean 2>&1 && lean -o "$WORK/olean/ToWhom.olean" ToWhom.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean Audit35.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/OneFact.lean, Audit34.lean (imports OneFact), ToWhom.lean, Audit35.lean (imports ToWhom, Silence, Audit34)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean/Turn.olean" Turn.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean Audit36.lean 2>&1 && LEAN_PATH="$WORK/olean" timeout 1800 lean Places.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Turn.lean, Audit36.lean and Places.lean (import Turn)" $rc "see output"
mkdir -p "$WORK/olean37"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/Turn.olean" Turn.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Audit36.olean" Audit36.lean 2>&1 && cd lincoln/r37 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Order.olean" Order.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Audit37.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/lincoln/r37/Order.lean, Audit37.lean (round 37; own olean folder, since checks/Order.lean is round 26)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/SameAndOther.olean" SameAndOther.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Someone.olean" Someone.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Bystander.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Audit38.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Someone.lean (imports SameAndOther), Bystander.lean and Audit38.lean (import Someone)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/Quiet.olean" Quiet.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Audit39.olean" Audit39.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Lines.olean" Lines.lean 2>&1 && lean -o "$WORK/olean37/Short.olean" Short.lean 2>&1 && lean -o "$WORK/olean37/OwnRule.olean" OwnRule.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Audit40.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Quiet.lean, Audit39.lean (imports Quiet, SameAndOther, Turn), Lines.lean (imports Audit39), Short.lean, Audit40.lean (imports Lines, Short, OwnRule)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/OwnWays.olean" OwnWays.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/NoneToSpare.olean" NoneToSpare.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/WhatComesOut.olean" WhatComesOut.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/PaidStep.olean" PaidStep.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/ManyProducts.olean" ManyProducts.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean CostOfSource.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean OneComparing.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean CoherentSource.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean -o "$WORK/olean37/ActsBill.olean" ActsBill.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean TwoUses.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/NoneToSpare.lean, WhatComesOut.lean, PaidStep.lean, ManyProducts.lean, CostOfSource.lean, OneComparing.lean, CoherentSource.lean, ActsBill.lean, TwoUses.lean (each imports the one before; the first OwnWays)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/OwnWays.olean" OwnWays.lean 2>&1 && lean -o "$WORK/olean37/Worlds.olean" Worlds.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Audit42.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Worlds.lean, Audit42.lean (imports Worlds, OwnWays)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/Worlds.olean" Worlds.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Past.olean" Past.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Audit43.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Flight.olean" Flight.lean 2>&1 && lean -o "$WORK/olean37/Count.olean" Count.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean -o "$WORK/olean37/Audit44.olean" Audit44.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Past.lean (imports Worlds), Audit43.lean, Flight.lean (import Past), Audit44.lean (imports Flight, Count)" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/Many.olean" Many.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Audit41.olean" Audit41.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Audit43.olean" Audit43.lean 2>&1 && LEAN_PATH="$WORK/olean37" lean -o "$WORK/olean37/Everything.olean" Everything.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Audit45.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Everything.lean (imports Audit43, Audit41), Audit45.lean (imports Everything)" $rc "see output"
out=$(cd "$FW/checks" && LEAN_PATH="$WORK/olean37" timeout 1800 lean -o "$WORK/olean37/Happen.olean" Happen.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean -o "$WORK/olean37/Two.olean" Two.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 2400 lean Audit46.lean 2>&1); rc=$?
echo "$out" | grep -qi "error\|sorry" && rc=1
report "checks/Happen.lean (imports Audit44), Two.lean (imports Happen), Audit46.lean (imports Two): round 46, what makes something happen" $rc "see output"
out=$(cd "$FW/checks" && lean -o "$WORK/olean37/Many.olean" Many.lean 2>&1 && LEAN_PATH="$WORK/olean37" timeout 1800 lean Audit41.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorry" && rc=1
report "checks/Many.lean, Audit41.lean (imports Many)" $rc "see output"

# 1c. the Turok session files (Lean 4.36 + Mathlib, via the v6 core build)
if [ -d "$WORK/../v6root" ] || [ -n "${V6ROOT:-}" ]; then bash "$FW/checks/turok/build.sh" "${V6ROOT:-$WORK/../v6root}" "$WORK/lean-4.36.0-linux/bin/lean"; rc=$?; report "checks/turok (13 files)" $rc "see build.sh"; fi

# 1d. the Lincoln session's Bit, Start, State (Lean 4.15.0 core, built in order)
bash "$FW/checks/lincoln/state/build.sh" "$(command -v lean)"; rc=$?; report "checks/lincoln/state (10 files)" $rc "see build.sh"
bash "$FW/checks/lincoln/past/build.sh" "$(command -v lean)"; rc=$?; report "checks/lincoln/past (Finite, Past, OneMark, OneRun, GoBack, One, TwoForward, Apart, News, Which, Ready, Seen, Whole, Blind, Audit21)" $rc "see build.sh"

# 1b. the firing rule from Billy's decisions (Lean written on charming-lamport)
if [ -x "$WORK/lean-4.36.0-linux/bin/lean" ]; then bash "$FW/checks/firing/build.sh" "$WORK"; rc=$?; report "checks/firing (8 files)" $rc "see build.sh"; fi

# 2. Mathlib files (all-size proofs); each must show only standard axioms
for f in AllSizes AllSizes2 Classify Symplectic GaugeCount Selection FinsterBridge Wedge CellsForced Pool Glue RealForced MovesGen Crossing Invariants EllisFlow EllisHalves EllisGravity LawCounts NeverStops WhichStartsStop BalancedStart ShapeOfWhatIsMade CountsAndSign CubeSigns OneWeight NeitherSign WhatKeepsALead HowReadily InRounds OutsideClock EachRunAlike RoundByCounting NoSizeOfItsOwn InCommon TurnsTravel TwoColours BeatsBetween PartAndWhole WhatLiesBetween OtherToARegion BorderOrContent MeanSteps EveryStepIsLight OneTimeEach EvenlyAllRound NoRoundNet WhereTheTurnWaves SignedTotal SixWays ThreeWays AllOfIt OneFrame LongWaves AlwaysLost FliesApart LinkTurns SlowActs OthersHold Strings SeenMoving Happened OneBit Evenly ActIsFact EvenOnTheWay LookBack Passing Meeting Behind Counts TwinShare Bend EachWay Alike AtPlace BendNews Mass BoundBody RuleOfSums NetBlind JoinModTwo RingTwist FactDirection Strength Growing Shared Branches Agree Tournament EmptyPlace KeptStart TakeIn Asking Between PortAsking TwoAlike EachWithEach EveryChange SureIsSure OneMotion RingOrder AllWays EvenRing Region ManyRecords Steps Mirror Lasting Partner WhyThree RingAngle TwoKinds Fall PassOn Light PushPull WhichIsWhich WhyTwo PairOff OneCube Joined Writer BothAtOnce SeesBoth ForGood Unwritten SeenFar GrowsFar NoFree SameCube StepWrites AllAtOnce OneAfterOther Weave PlaceKeeps HoldAndPart ComesBack NobodyGoes RolledUp AloneCosts SameAgain AllOrNone GetsHeavy NothingLost BeatIsAName NoneFavoured DifferencesDie NoneLeftOut Memory EqualOdds EveryRound LinkTable EllisFramePlace EllisFrameSign EllisFrameMembers EllisNet EllisPlaceWays EllisPlaceTime TablesNotPools EllisFire EllisLaw EllisSwitch EllisCrossing EllisLoopHalves EllisSlide RouteByTwos EllisRoute EllisCarry EllisEnds EllisPlanes EllisLoops ThreeForced EllisMeet EllisTimeStep EllisSpeed EllisApart EllisScale EllisNets EllisShort EllisBell EllisPort EllisPower EllisDisc EllisTold EllisReader EllisReal EllisOne EllisWeight EllisCount EllisBranch EllisStand EllisShape EllisRuler EllisGrowth EllisSignal EllisLarge EllisClock EllisCrowd EllisThird EllisFall EllisNews EllisStretch EllisRatio EllisTick EllisPlus EllisExpand EllisEmpty EllisRow EllisContent EllisPrice EllisHeavy EllisBound EllisMove EllisShells EllisEdge EllisLoss EllisShine EllisVoid EllisPlaces EllisUnfold EllisChoice EllisWay EllisSeam EllisScaleLaw EllisTrace EllisWaves EllisBox EllisLoose EllisPairAll EllisNew EllisBounce EllisRest EllisMoment EllisRoot EllisSettle EllisShorts EllisMeasure ClosureSign ExperiencedShare GoesOnOrder; do
  cp "$FW/checks/$f.lean" "$ML/" && out=$(cd "$ML" && timeout 1800 lake env lean "$f.lean" 2>&1); rc=$?
  echo "$out" | grep -q "error\|sorryAx" && rc=1
  report "checks/$f.lean" $rc "error or sorry"
done

# 2b. Turok's TwistSign (written on Lean 4.36; builds unchanged on 4.15.0 with Mathlib v4.15.0, same axioms)
cp "$FW/checks/turok/joint-twist/TwistSign.lean" "$ML/TwistSign.lean" && out=$(cd "$ML" && timeout 1800 lake env lean TwistSign.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorryAx" && rc=1
report "checks/turok/joint-twist/TwistSign.lean (on 4.15)" $rc "error or sorry"
cp "$FW/checks/turok/joint-converse/Converse.lean" "$ML/Converse.lean" && out=$(cd "$ML" && timeout 2400 lake env lean Converse.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorryAx" && rc=1
report "checks/turok/joint-converse/Converse.lean (builds on 4.15 and 4.36)" $rc "error or sorry"
# Turok, joint-pauli: Pauli.lean imports Converse; build Converse to an olean beside it, then Pauli (Lean 4.15, Mathlib)
JP=$(mktemp -d); cp "$FW/checks/turok/joint-converse/Converse.lean" "$FW/checks/turok/joint-pauli/Pauli.lean" "$JP/"
MLP=${MLP:-$(cd "$ML" && lake env sh -c 'echo $LEAN_PATH' | tr ':' '\n' | sed "s|^\./\./|$ML/|; s|^\./|$ML/|" | paste -sd:)}
out=$(cd "$JP" && LEAN_PATH="$MLP:$JP" "$WORK/lean-4.15.0-linux/bin/lean" -o Converse.olean -i Converse.ilean Converse.lean >/dev/null 2>&1 && LEAN_PATH="$MLP:$JP" "$WORK/lean-4.15.0-linux/bin/lean" Pauli.lean 2>&1); rc=$?
echo "$out" | grep -q "error\|sorryAx" && rc=1; rm -rf "$JP"
report "checks/turok/joint-pauli/Pauli.lean (on 4.15)" $rc "error or sorry"
# Turok, Common_15_Kept: the symmetry law's part 4, rebuilt natively with no shared code; each judgment turned round alone
F="$FW/checks/turok/obl/Common_15_Kept.obl"; T15=$(mktemp -d); "$OBL" run "$F" > "$T15/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T15/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T15/flip.obl"
  "$OBL" run "$T15/flip.obl" > "$T15/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T15/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T15"
report "checks/turok/obl/Common_15_Kept.obl (symmetry law part 4, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_16_Forced.obl"; T16=$(mktemp -d); "$OBL" run "$F" > "$T16/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T16/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T16/flip.obl"
  "$OBL" run "$T16/flip.obl" > "$T16/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T16/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T16"
report "checks/turok/obl/Common_16_Forced.obl (midnight link theorem part 6, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_17_Ring.obl"; T17=$(mktemp -d); "$OBL" run "$F" > "$T17/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T17/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T17/flip.obl"
  "$OBL" run "$T17/flip.obl" > "$T17/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T17/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T17"
report "checks/turok/obl/Common_17_Ring.obl (Ellis run 87, one sign to tell round a ring, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_18_Bend.obl"; T18=$(mktemp -d); "$OBL" run "$F" > "$T18/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T18/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T18/flip.obl"
  "$OBL" run "$T18/flip.obl" > "$T18/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T18/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T18"
report "checks/turok/obl/Common_18_Bend.obl (Ellis run 87, the bend half: one reading left round a ring, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_19_Weigh.obl"; T19=$(mktemp -d); "$OBL" run "$F" > "$T19/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T19/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T19/flip.obl"
  "$OBL" run "$T19/flip.obl" > "$T19/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T19/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T19"
report "checks/turok/obl/Common_19_Weigh.obl (step 390, each thing acts as it weighs, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_20_Clocks.obl"; T20=$(mktemp -d); "$OBL" run "$F" > "$T20/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T20/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T20/flip.obl"
  "$OBL" run "$T20/flip.obl" > "$T20/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T20/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T20"
report "checks/turok/obl/Common_20_Clocks.obl (step 176, depth, size and kinds as clocks, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_21_Balance.obl"; T21=$(mktemp -d); "$OBL" run "$F" > "$T21/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T21/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T21/flip.obl"
  "$OBL" run "$T21/flip.obl" > "$T21/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T21/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T21"
report "checks/turok/obl/Common_21_Balance.obl (Pusey's general rule p(u) t(u, v) = p(v) t(v, u), native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_22_Runs.obl"; T22=$(mktemp -d); "$OBL" run "$F" > "$T22/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T22/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T22/flip.obl"
  "$OBL" run "$T22/flip.obl" > "$T22/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T22/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T22"
report "checks/turok/obl/Common_22_Runs.obl (step 176's run half, only the order of parts is fixed over all 145,152 full runs, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_23_Bill.obl"; T23=$(mktemp -d); "$OBL" run "$F" > "$T23/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T23/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T23/flip.obl"
  "$OBL" run "$T23/flip.obl" > "$T23/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T23/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T23"
report "checks/turok/obl/Common_23_Bill.obl (the two comparings step 276 left open, within the factor 1, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
out=$(OBL="$OBL" bash "$FW/mass-attack/replay.sh" 2>&1); rc=$?
report "mass-attack/replay.sh (step 280, Maldacena: step 374 attacked, what a mass is)" $rc "$(echo "$out" | grep -c '^PASS') PASS lines"
out=$(OBL="$OBL" bash "$FW/both-pay/replay.sh" 2>&1); rc=$?
report "both-pay/replay.sh (step 284, Maldacena: the bill's factor 1 where both sides pay)" $rc "$(echo "$out" | grep -c '^PASS') PASS lines"

# 3. the bridge to .obl's own Lean dictionary, rebuilt from the untouched collection file
out=$("$FW/checks/build_obl_bridge.sh" "$ML" 2>&1); rc=$?
echo "$out" | grep -q "error\|sorryAx" && rc=1
report "checks/OblBridge.lean (via build_obl_bridge.sh)" $rc "error or sorry"

# 3b. the existing Obelisk core (v6, Lean 4.36.0) and the bridge to it; slow (about 25 minutes)
if [ "${SKIP_V6CORE:-0}" != 1 ]; then
  out=$("$FW/checks/build_v6core.sh" "$WORK" 2>&1); rc=$?
  echo "$out" | grep -qE "error:|error\(" && rc=1
  report "existing v6 core build + checks/ExistingBridge.lean" $rc "see build_v6core.sh"
fi

# 3c. optional, slow (about 2 hours): the v6 Analysis layer, its bridge, and the study-proof sweep
if [ "${FULL:-0}" = 1 ]; then
  out=$("$FW/checks/build_v6root.sh" "$WORK" 2>&1); rc=0
  echo "$out" | grep -E "error" | grep -v "Guardrails.Smoke.Wick\|Guardrails.lean\|build failed" | grep -q . && rc=1
  report "existing v6 Analysis layer + checks/AnalysisBridge.lean" $rc "see build_v6root.sh"
  python3 "$FW/checks/study_sweep/sweep.py" "$WORK" "$REPO" | tail -2
fi

# 4. .obl files, decided by obelisk-lang (all judgments must be satisfied)
# the Turok originals Donut, Push, Search and Common_8_Phase do not parse as one file each; their split copies in turok/obl/split are run instead
for f in "$FW"/checks/obl/*.obl "$FW"/chain-obl/*.obl "$FW"/checks/ellis/obl/*.obl "$FW"/checks/ellis/obl/third/*.obl "$FW"/checks/ellis/obl/fourth/*.obl "$FW"/checks/ellis/obl/fifth/*.obl "$FW"/checks/ellis/obl/sixth/*.obl "$FW"/checks/ellis/obl/seventh/*.obl "$FW"/checks/ellis/obl/eighth/*.obl "$FW"/checks/ellis/obl/ninth/*.obl "$FW"/checks/ellis/obl/tenth/*.obl "$FW"/checks/ellis/obl/eleventh/*.obl "$FW"/checks/ellis/obl/twelfth/*.obl "$FW"/checks/ellis/obl/thirteenth/*.obl "$FW"/checks/ellis/obl/fourteenth/*.obl "$FW"/checks/ellis/obl/fifteenth/*.obl "$FW"/checks/ellis/obl/sixteenth/*.obl "$FW"/checks/ellis/obl/seventeenth/*.obl "$FW"/checks/ellis/obl/eighteenth/*.obl "$FW"/checks/ellis/obl/nineteenth/*.obl "$FW"/checks/ellis/obl/twentieth/*.obl "$FW"/checks/ellis/obl/twentyfirst/*.obl "$FW"/checks/ellis/obl/twentysecond/*.obl "$FW"/checks/ellis/obl/twentythird/*.obl "$FW"/checks/ellis/obl/twentyfourth/*.obl "$FW"/checks/ellis/obl/twentyfifth/*.obl "$FW"/checks/ellis/obl/twentysixth/*.obl "$FW"/checks/ellis/obl/twentyeighth/*.obl "$FW"/checks/ellis/obl/twentyninth/*.obl "$FW"/checks/ellis/obl/thirtieth/*.obl "$FW"/checks/ellis/obl/thirtyfirst/*.obl "$FW"/checks/ellis/obl/thirtysecond/*.obl "$FW"/checks/ellis/obl/thirtythird/*.obl "$FW"/checks/ellis/obl/thirtyfourth/*.obl "$FW"/checks/ellis/obl/thirtyfifth/*.obl "$FW"/checks/ellis/obl/thirtysixth/*.obl "$FW"/checks/ellis/obl/thirtyseventh/*.obl "$FW"/checks/ellis/obl/thirtyeighth/*.obl "$FW"/checks/ellis/obl/thirtyninth/*.obl "$FW"/checks/ellis/obl/fortieth/*.obl "$FW"/checks/ellis/obl/fortyfirst/*.obl "$FW"/checks/ellis/obl/fortysecond/*.obl "$FW"/checks/ellis/obl/fortythird/*.obl "$FW"/checks/ellis/obl/fortyfourth/*.obl "$FW"/checks/ellis/obl/fortyfifth/*.obl "$FW"/checks/ellis/obl/fortysixth/*.obl "$FW"/checks/ellis/obl/fortyseventh/*.obl "$FW"/checks/ellis/obl/fortyeighth/*.obl "$FW"/checks/ellis/obl/fortyninth/*.obl "$FW"/checks/ellis/obl/fiftieth/*.obl "$FW"/checks/ellis/obl/fiftyfirst/*.obl "$FW"/checks/ellis/obl/fiftysecond/*.obl "$FW"/checks/ellis/obl/fiftythird/*.obl "$FW"/checks/ellis/obl/fiftyfourth/*.obl "$FW"/checks/ellis/obl/fiftyfifth/*.obl "$FW"/checks/ellis/obl/fiftysixth/*.obl "$FW"/checks/ellis/obl/fiftyseventh/*.obl "$FW"/checks/ellis/obl/fiftyeighth/*.obl "$FW"/checks/ellis/obl/fiftyninth/*.obl "$FW"/checks/ellis/obl/sixtieth/*.obl "$FW"/checks/ellis/obl/sixtyfirst/*.obl "$FW"/checks/ellis/obl/sixtysecond/*.obl "$FW"/checks/ellis/obl/sixtythird/*.obl "$FW"/checks/ellis/obl/sixtyfourth/*.obl "$FW"/checks/ellis/obl/sixtyfifth/*.obl "$FW"/checks/ellis/obl/sixtysixth/*.obl "$FW"/checks/ellis/obl/sixtyseventh/*.obl "$FW"/checks/ellis/obl/sixtyeighth/*.obl "$FW"/checks/ellis/obl/sixtyninth/*.obl "$FW"/checks/ellis/obl/seventieth/*.obl "$FW"/checks/ellis/obl/seventyfirst/*.obl "$FW"/checks/ellis/obl/seventysecond/*.obl "$FW"/checks/ellis/obl/seventythird/*.obl "$FW"/checks/ellis/obl/seventyfourth/*.obl "$FW"/checks/lincoln/*.obl "$FW"/checks/lincoln/r37/*.obl "$FW"/checks/lincoln/state/*.obl "$FW"/checks/turok/obl/split/*.obl \
         $(ls "$FW"/checks/turok/obl/*.obl | grep -v -e '/Donut.obl$' -e '/Push.obl$' -e '/Search.obl$' -e '/Common_8_Phase.obl$'); do
  "$OBL" run "$f" > /tmp/obl_out.json 2> /tmp/obl_err.txt; rc=$?
  report "${f#$FW/}" $rc "$(head -c 120 /tmp/obl_err.txt)"
done

# 4b. copies added to the cases of every .obl file must change no verdict (step 90), except that perp must report them; a case that is not a copy must change some
out=$(python3 -I "$FW/checks/CopyTest.py" "$OBL" 2>&1); rc=$?
report "checks/CopyTest.py" $rc "$(echo "$out" | tail -2 | head -1)"
out=$(python3 -I "$FW/checks/lincoln/past/one_mark.py" 2>&1); rc=$?
report "checks/lincoln/past/one_mark.py" $rc "$(echo "$out" | tail -1)"
out=$(python3 -I "$FW/checks/lincoln/whole.py" 2>&1); rc=$?
[ $rc = 0 ] && [ "$out" != "$(cat "$FW/checks/lincoln/whole.log")" ] && rc=1
report "checks/lincoln/whole.py" $rc "$(echo "$out" | tail -1)"
out=$(python3 -I "$FW/checks/lincoln/dry.py" 2>&1); rc=$?
[ "$out" = "$(cat "$FW/checks/lincoln/dry.log")" ] || rc=1
report "checks/lincoln/dry.py (round 46: own step, one act left out, stops after 3, 49 or 77 acts)" $rc "$(echo "$out" | tail -1)"
out=$(python3 -I "$FW/checks/lincoln/tie.py" 2>&1); rc=$?
[ "$out" = "$(cat "$FW/checks/lincoln/tie.log")" ] || rc=1
report "checks/lincoln/tie.py (tie orders under waiting: kinds by loops)" $rc "$(echo "$out" | tail -1 | cut -c1-80)"
out=$(python3 -I "$FW/checks/lincoln/kinds.py" 2>&1); rc=$?
[ "$out" = "$(cat "$FW/checks/lincoln/kinds.log")" ] || rc=1
report "checks/lincoln/kinds.py (678 nets: the loops tell the kinds)" $rc "$(echo "$out" | tail -1 | cut -c1-80)"
out=$(bash "$FW/checks/ellis/computed/push_count.sh" 2>&1 | grep -v ": 0 totals"); rc=$?
[ "$out" = "$(cat "$FW/checks/ellis/computed/push_count.log")" ] && rc=0 || rc=1
report "checks/ellis/computed/push_count.sh (strings that pass beads: the numbers allow a push)" $rc "$(echo "$out" | sed -n 3p)"
out=$(awk -f "$FW/checks/ellis/computed/ends.awk" "$FW/checks/ellis/computed/families12" 2>&1); rc=$?
[ "$out" = "$(cat "$FW/checks/ellis/computed/families12.ends.log")" ] || rc=1
report "checks/ellis/computed/ends.awk on families12 (run 74: where the news goes)" $rc "$(echo "$out" | head -1)"
out=$(awk -f "$FW/checks/ellis/computed/supply.awk" "$FW/checks/ellis/computed/long20" "$FW/checks/ellis/computed/families12" 2>&1); rc=$?
[ "$out" = "$(cat "$FW/checks/ellis/computed/supply.log")" ] || rc=1
report "checks/ellis/computed/supply.awk (run 74: the shape with long news supplied)" $rc "$(echo "$out" | sed -n 5p)"
out=$(OBL="$OBL" bash "$FW/closure/replay.sh" 2>&1); rc=$?
report "closure/replay.sh (primitive closure audit: cross signs, .obl X1 to X3, plate, Lean if set)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" bash "$FW/closure/least-gap/replay.sh" 2>&1); rc=$?
report "closure/least-gap/replay.sh (Ellis run 75: a ground for the least gap)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" bash "$FW/closure/near/replay.sh" 2>&1); rc=$?
report "closure/near/replay.sh (Ellis run 76: H-near)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" bash "$FW/closure/near-rule/replay.sh" 2>&1); rc=$?
report "closure/near-rule/replay.sh (Ellis run 77: a near rule that meets the law)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/links/replay.sh" 2>&1); rc=$?
report "closure/links/replay.sh (Ellis run 78: who still acts after a cut)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/settle/replay.sh" 2>&1); rc=$?
report "closure/settle/replay.sh (Ellis run 79: the cutting act settles only the thirds it cuts)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/core/replay.sh" 2>&1); rc=$?
report "closure/core/replay.sh (Ellis run 80: one demand and one reading for the lengths)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/ways/replay.sh" 2>&1); rc=$?
report "closure/ways/replay.sh (Ellis run 81: the mean of all ways is the least-squares way)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/rings/replay.sh" 2>&1); rc=$?
report "closure/rings/replay.sh (Ellis run 82: ring signs as pieces; all_is_even)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/twins/replay.sh" 2>&1); rc=$?
report "closure/twins/replay.sh (Ellis run 83: a past is a pick by layers; each pick once is each thing once)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/reader/replay.sh" 2>&1); rc=$?
report "closure/reader/replay.sh (Ellis run 84: no act twice gives the least gap exactly)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/place/replay.sh" 2>&1); rc=$?
report "closure/place/replay.sh (Ellis run 85: places need room; far is joining acts)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/grain/replay.sh" 2>&1); rc=$?
report "closure/grain/replay.sh (Ellis run 86: there is no grain)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/midnight/replay.sh" 2>&1); rc=$?
report "closure/midnight/replay.sh (the midnight foundation: Force on a shared link)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/symmetry/replay.sh" 2>&1); rc=$?
report "closure/symmetry/replay.sh (the symmetry law of selection)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/weight/replay.sh" 2>&1); rc=$?
report "closure/weight/replay.sh (the weight on readers is forced: it stands or falls with the trace rule)" $rc "$(echo "$out" | tail -1)"
MLP=$(cd "$ML" && lake env sh -c 'echo $LEAN_PATH' | tr ':' '\n' | sed "s|^\./\./|$ML/|; s|^\./|$ML/|" | paste -sd:)
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" MATHLIB_LEAN_PATH="$MLP" bash "$FW/../new/who-acts/replay.sh" 2>&1); rc=$?
report "new/who-acts/replay.sh (Lincoln: who acts; the price of one act at a time)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" bash "$FW/../new/start-fork/replay.sh" 2>&1); rc=$?
report "new/start-fork/replay.sh (Lincoln: the start fork; E6 tells places from links)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" MATHLIB_LEAN_PATH="$MLP" OPENBLAS_NUM_THREADS=1 bash "$FW/../new/agreeing-pasts/replay.sh" 2>&1); rc=$?
report "new/agreeing-pasts/replay.sh (Lincoln round 59: do pasts that agree fill space? it turns on decision 3's two readings)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" MATHLIB_LEAN_PATH="$MLP" OPENBLAS_NUM_THREADS=1 bash "$FW/../new/what-lasts/replay.sh" 2>&1); rc=$?
report "new/what-lasts/replay.sh (Lincoln round 60: what every act leaves alone is the kernel of the start's table)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/forced/replay.sh" 2>&1); rc=$?
report "closure/forced/replay.sh (Ellis run 87: one thing to tell round a ring; the laws)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/time/replay.sh" 2>&1); rc=$?
report "closure/time/replay.sh (Ellis run 88: time; the beat of gravity on the net)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/four/replay.sh" 2>&1); rc=$?
report "closure/four/replay.sh (Ellis run 89: four directions; do two pasts meet)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/start/replay.sh" 2>&1); rc=$?
report "closure/start/replay.sh (Ellis run 90: the start is not made of links)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/first/replay.sh" 2>&1); rc=$?
report "closure/first/replay.sh (Ellis run 91: the first silence is free; a second reading makes a branch)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/who/replay.sh" 2>&1); rc=$?
report "closure/who/replay.sh (Ellis run 92: nobody reads how a thing was made; a newcomer is a double)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/minus/replay.sh" 2>&1); rc=$?
report "closure/minus/replay.sh (Ellis run 93: the minus of order is one bit, seen by asking; five rounds tell it)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/answer/replay.sh" 2>&1); rc=$?
report "closure/answer/replay.sh (Ellis run 94: the sharing theorem; a record needs three sides)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/judge/replay.sh" 2>&1); rc=$?
report "closure/judge/replay.sh (Ellis run 95: the judge is outside the place; two cells, five things each two other, four ways)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/onei/replay.sh" 2>&1); rc=$?
report "closure/onei/replay.sh (Ellis run 96: one i for all places; a third place decides; completeness is one bit)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/keep/replay.sh" 2>&1); rc=$?
report "closure/keep/replay.sh (Ellis run 97: whoever keeps a record has an i; every record has three cells of its own)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(bash "$FW/closure/attacks/replay.sh" 2>&1); rc=$?
report "closure/attacks/replay.sh (Ellis: the small programs behind the attacks on steps 406 and 450, closure/weight, why four, and 1 + A)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/corner/replay.sh" 2>&1); rc=$?
report "closure/corner/replay.sh (Ellis run 98: a record makes one of five sure; time is the way from sure to open)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/share/replay.sh" 2>&1); rc=$?
report "closure/share/replay.sh (Ellis run 99: one time because facts do not clash; one fact gives one time to all who miss a copy)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/rest/replay.sh" 2>&1); rc=$?
report "closure/rest/replay.sh (Ellis run 100: time can be copied, space can not; the rest of the world holds a cell's space)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/nearby/replay.sh" 2>&1); rc=$?
report "closure/nearby/replay.sh (Ellis run 101: acts spread a cell's space, readings cut it; facts make a near)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/staynear/replay.sh" 2>&1); rc=$?
report "closure/staynear/replay.sh (Ellis run 102: no neighbour from nowhere; small things keep the far far; one tie survives a reading)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/hold/replay.sh" 2>&1); rc=$?
report "closure/hold/replay.sh (Ellis run 103: a tie is a group; what fell apart stays apart; a finite world must forget)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/room/replay.sh" 2>&1); rc=$?
report "closure/room/replay.sh (Ellis run 104: acts make no room; room must come in everywhere; twins and a reader make a cell)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/three/replay.sh" 2>&1); rc=$?
report "closure/three/replay.sh (Ellis run 105: one or three directions if a step is an act; when a mass is possible)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/once/replay.sh" 2>&1); rc=$?
report "closure/once/replay.sh (Ellis run 106: a step is one act just if each way counts once; once round is a minus)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/where/replay.sh" 2>&1); rc=$?
report "closure/where/replay.sh (Ellis run 107: going that moves nobody else makes places other; who writes goes to no place)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/far/replay.sh" 2>&1); rc=$?
report "closure/far/replay.sh (Ellis run 108: how far is how many facts lie between; the least world is a cube)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(OBL="$OBL" LEAN_BIN="$WORK/lean-4.15.0-linux/bin" MATHPROJ="$ML" bash "$FW/closure/join/replay.sh" 2>&1); rc=$?
report "closure/join/replay.sh (Ellis run 109: joined records make a net with three ties at each; the least pattern unrolls to the Laves graph, three directions)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(LEAN="$(command -v lean)" OBL="$OBL" bash "$FW/coherent-source/replay.sh" 2>&1); rc=$?
report "coherent-source/replay.sh (step 232, Maldacena session)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" bash "$FW/../new/primitive-closure/replay.sh" --no-browser 2>&1); rc=$?
report "new/primitive-closure/replay.sh (Lincoln session, joint handoff: both orders or a minus, never both, for two acts; three can leave a minus)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" bash "$FW/../new/own-past/replay.sh" --no-browser 2>&1); rc=$?
report "new/own-past/replay.sh (Lincoln session: own past; no minus just when one lead)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" bash "$FW/../new/goes-on/replay.sh" 2>&1); rc=$?
report "new/goes-on/replay.sh (Lincoln: it goes on, audits of sections 13 and 14)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" bash "$FW/../new/in-place/replay.sh" --no-browser 2>&1); rc=$?
report "new/in-place/replay.sh (Lincoln: Origin's square)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" bash "$FW/../new/price-count/replay.sh" 2>&1); rc=$?
report "new/price-count/replay.sh (Lincoln: when a price is a count of comparings)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" bash "$FW/../new/which-class/replay.sh" 2>&1); rc=$?
report "new/which-class/replay.sh (Lincoln: which class, and clocks)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" bash "$FW/../new/twins/replay.sh" 2>&1); rc=$?
report "new/twins/replay.sh (Lincoln: twins, and what a reading with a bend gives up)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" MATHPROJ="$ML" bash "$FW/../new/sure-of/replay.sh" 2>&1); rc=$?
report "new/sure-of/replay.sh (Lincoln: what a thing can be sure of; in step)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" MATHPROJ="$ML" bash "$FW/../new/caught-out/replay.sh" 2>&1); rc=$?
report "new/caught-out/replay.sh (Lincoln: which supplied lines can be caught from inside)" $rc "$(echo "$out" | tail -1)"
out=$(OBL="$OBL" LEAN="$WORK/lean-4.15.0-linux/bin/lean" bash "$FW/../new/midnight-audit/replay.sh" 2>&1); rc=$?
report "new/midnight-audit/replay.sh (Lincoln: audit of the midnight link theorem)" $rc "$(echo "$out" | tail -1)"
out=$(bash "$FW/primitive-closure/replay.sh" 2>&1); rc=$?
report "primitive-closure/replay.sh (step 282: closure of one contact, odd rings, waiting, .obl and Lean if set)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(bash "$FW/nine-roles/replay.sh" 2>&1); rc=$?
report "nine-roles/replay.sh (step 286: the length law, names and real signs, the 270 nine-role banks, .obl and Lean if set)" $rc "$(echo "$out" | grep -c '^ok') ok lines"
out=$(bash "$FW/terminal-witness/replay.sh" 2>&1); rc=$?
report "terminal-witness/replay.sh (step 298: the fork rule, 22 and 24 actions, all signed runs, .obl and Lean if set)" $rc "$(echo "$out" | grep -c '^ok') ok lines"

# 5. every quote from a local source must match word for word (Drive quotes have no local copy)
(cd "$REPO" && python3 -I "$HERE/quote_check.py" "$WORK/extras" | head -1)
echo "      (expected: 93 misses as of Dec 28: 91 Drive quotes, one message of Billy's and one withdrawn phrase, both in step 83)"

[ $fail = 0 ] && echo "ALL CHECKS PASS" || echo "SOME CHECKS FAILED"
exit $fail
