#!/bin/sh
# From the folder containing this file. Leave results and source unchanged.
set -eu
here=$PWD
if [ -d "$here/archive" ]; then ROOT="$here/archive"; else ROOT=$(cd ../.. && pwd); fi
export ROOT PYTHONDONTWRITEBYTECODE=1
dest=$(mktemp -d "${TMPDIR:-/tmp}/field-run.XXXXXXXX")
echo "Fresh replay directory $dest"
if [ -z "${B:-}" ]; then
    W=$dest/build; export W
    sh build.sh
    B=$W/target/release/obelisk-lang; export B
fi
cp ./*.py ./*.json ./*.bin ./*.lean ./*.in "$dest/"
cd "$dest"
python3 bridge.py > results.json
cmp results.json "$here/results.json"
python3 replay.py
python3 consumer.py
diff -qr native "$here/native"
cmp live.json "$here/live.json"
python3 uniform.py example.json Example.obl > example-meta.json
python3 verify.py
python3 verify_live.py
python3 circuit_check.py > circuit.json
cmp circuit.json "$here/circuit.json"
lean Components.lean > lean.txt
cmp lean.txt "$here/lean.txt"
mkdir synthesis-native
python3 synthesis.py > synthesis.json
cmp synthesis.json "$here/synthesis.json"
python3 routed_compiler.py
python3 field_replay.py
diff -qr synthesis-native "$here/synthesis-native"
python3 verify_synthesis.py > synth-check.json
cmp synth-check.json "$here/synth-check.json"
lean Synthesis.lean > synthesis-lean.txt
cmp synthesis-lean.txt "$here/synthesis-lean.txt"
python3 lift.py
python3 carry.py > carry.json
cmp carry.json "$here/carry.json"
python3 carry_native.py
diff -qr carry-native "$here/carry-native"
python3 check_carry.py
lean Carry.lean > carry-lean.txt
cmp carry-lean.txt "$here/carry-lean.txt"
python3 sensor_only.py > sensor-only.json
cmp sensor-only.json "$here/sensor-only.json"
python3 zero_native.py
cmp zero.json "$here/zero.json"
diff -qr zero-native "$here/zero-native"
python3 check_zero.py > zero-check.json
cmp zero-check.json "$here/zero-check.json"
lean Zero.lean > zero-lean.txt
cmp zero-lean.txt "$here/zero-lean.txt"
python3 causal.py > calendar.json
cmp calendar.json "$here/calendar.json"
python3 order_native.py
cmp order.json "$here/order.json"
diff -qr order-native "$here/order-native"
python3 check_order.py > order-check.json
cmp order-check.json "$here/order-check.json"
python3 two_relations.py > two-check.json
cmp two-check.json "$here/two-check.json"
lean Order.lean > order-lean.txt
cmp order-lean.txt "$here/order-lean.txt"
python3 tailgame.py > pattern-prices.json
cmp pattern-prices.json "$here/pattern-prices.json"
cmp policy2.bin "$here/policy2.bin"
cmp policy63.bin "$here/policy63.bin"
python3 live_pattern.py > observed.json
cmp observed.json "$here/observed.json"
python3 hidden.py > hidden.json
cmp hidden.json "$here/hidden.json"
python3 lift_policy.py
python3 fork.py
python3 check_pattern.py > pattern-check.json
cmp pattern-check.json "$here/pattern-check.json"
python3 pattern_native.py
cmp pattern.json "$here/pattern.json"
diff -qr pattern-native "$here/pattern-native"
lean Pattern.lean > pattern-lean.txt
cmp pattern-lean.txt "$here/pattern-lean.txt"
python3 scale_native.py
cmp scale.json "$here/scale.json"
diff -qr scale-native "$here/scale-native"
python3 check_scale.py > scale-check.json
cmp scale-check.json "$here/scale-check.json"
lean Scale.lean > scale-lean.txt
cmp scale-lean.txt "$here/scale-lean.txt"
python3 dimension_native.py
cmp dimension.json "$here/dimension.json"
diff -qr dimension-native "$here/dimension-native"
python3 check_dimension.py > dimension-check.json
cmp dimension-check.json "$here/dimension-check.json"
lean Dimension.lean > dimension-lean.txt
cmp dimension-lean.txt "$here/dimension-lean.txt"
python3 penalty_native.py
cmp penalty.json "$here/penalty.json"
diff -qr penalty-native "$here/penalty-native"
python3 check_penalty.py > penalty-check.json
cmp penalty-check.json "$here/penalty-check.json"
lean Penalty.lean > penalty-lean.txt
cmp penalty-lean.txt "$here/penalty-lean.txt"
python3 temporal_native.py
cmp temporal.json "$here/temporal.json"
diff -qr temporal-native "$here/temporal-native"
python3 check_temporal.py > temporal-check.json
cmp temporal-check.json "$here/temporal-check.json"
lean Temporal.lean > temporal-lean.txt
cmp temporal-lean.txt "$here/temporal-lean.txt"
python3 flags_native.py
cmp flags.json "$here/flags.json"
diff -qr flags-native "$here/flags-native"
python3 check_flags.py > flags-check.json
cmp flags-check.json "$here/flags-check.json"
lean Flags.lean > flags-lean.txt
cmp flags-lean.txt "$here/flags-lean.txt"
python3 interleave_native.py
diff -qr interleave-native "$here/interleave-native"
python3 check_interleave.py > interleave-check.json
cmp interleave-check.json "$here/interleave-check.json"
lean Interleave.lean > interleave-lean.txt
cmp interleave-lean.txt "$here/interleave-lean.txt"
python3 grid_native.py
diff -qr grid-native "$here/grid-native"
python3 check_grid.py > grid-check.json
cmp grid-check.json "$here/grid-check.json"
lean Grid.lean > grid-lean.txt
cmp grid-lean.txt "$here/grid-lean.txt"
python3 reach_native.py
diff -qr reach-native "$here/reach-native"
python3 check_reach.py > reach-check.json
cmp reach-check.json "$here/reach-check.json"
lean Reach.lean > reach-lean.txt
cmp reach-lean.txt "$here/reach-lean.txt"
python3 shared_native.py
diff -qr shared-native "$here/shared-native"
python3 check_shared.py > shared-check.json
cmp shared-check.json "$here/shared-check.json"
python3 sweep.py > sweep-check.json
cmp sweep-check.json "$here/sweep-check.json"
python3 check_budget.py > budget-check.json
cmp budget-check.json "$here/budget-check.json"
lean Shared.lean > shared-lean.txt
cmp shared-lean.txt "$here/shared-lean.txt"
python3 late_native.py
diff -qr late-native "$here/late-native"
python3 atlas.py > atlas-check.json
cmp atlas-check.json "$here/atlas-check.json"
python3 check_late.py > late-check.json
cmp late-check.json "$here/late-check.json"
python3 late_budget.py > late-budget.json
cmp late-budget.json "$here/late-budget.json"
python3 late_pair.py > late-pair.json
cmp late-pair.json "$here/late-pair.json"
lean Late.lean > late-lean.txt
cmp late-lean.txt "$here/late-lean.txt"
python3 overlap.py > overlap-pair.json
cmp overlap-pair.json "$here/overlap-pair.json"
python3 check_overlap.py > overlap-check.json
cmp overlap-check.json "$here/overlap-check.json"
python3 overlap_native.py
diff -qr overlap-native "$here/overlap-native"
lean Overlap.lean > overlap-lean.txt
cmp overlap-lean.txt "$here/overlap-lean.txt"
python3 parity_finish.py > finish-check.json
cmp finish-check.json "$here/finish-check.json"
python3 check_continuous.py > continuous-check.json
cmp continuous-check.json "$here/continuous-check.json"
python3 continuous_native.py
diff -qr continuous-native "$here/continuous-native"
lean Continuous.lean > continuous-lean.txt
cmp continuous-lean.txt "$here/continuous-lean.txt"
if [ "${VISUALS:-0}" = 1 ]; then
    python3 visuals.py
    cmp explorer.html "$here/explorer.html"
    python3 ui_test.py
    python3 route_view.py
    cmp routes.html "$here/routes.html"
    python3 route_test.py
    python3 carry_view.py
    cmp carry.html "$here/carry.html"
    python3 carry_test.py
    python3 zero_view.py
    cmp zero.html "$here/zero.html"
    cmp zero.svg "$here/zero.svg"
    python3 zero_ui.py
    python3 order_view.py
    cmp order.html "$here/order.html"
    cmp order.svg "$here/order.svg"
    python3 order_ui.py
    python3 pattern_view.py
    cmp pattern.html "$here/pattern.html"
    cmp pattern.svg "$here/pattern.svg"
    python3 pattern_ui.py
    python3 scale_view.py
    cmp scale.html "$here/scale.html"
    cmp scale.svg "$here/scale.svg"
    python3 scale_ui.py
    python3 dimension_view.py
    cmp dimension.html "$here/dimension.html"
    cmp dimension.svg "$here/dimension.svg"
    cmp threshold.svg "$here/threshold.svg"
    python3 dimension_ui.py
    python3 penalty_view.py
    cmp penalty.html "$here/penalty.html"
    cmp penalty.svg "$here/penalty.svg"
    python3 penalty_ui.py
    python3 temporal_view.py
    cmp temporal.html "$here/temporal.html"
    cmp temporal.svg "$here/temporal.svg"
    python3 temporal_ui.py
    python3 flags_view.py
    cmp flags.html "$here/flags.html"
    cmp flags.svg "$here/flags.svg"
    python3 flags_ui.py
    python3 interleave_view.py
    cmp interleave.html "$here/interleave.html"
    cmp interleave.svg "$here/interleave.svg"
    python3 interleave_ui.py
    python3 grid_view.py
    cmp grid.html "$here/grid.html"
    cmp grid.svg "$here/grid.svg"
    python3 grid_ui.py
    python3 reach_view.py
    cmp reach.html "$here/reach.html"
    cmp reach.svg "$here/reach.svg"
    python3 reach_ui.py
    python3 shared_view.py
    cmp shared.html "$here/shared.html"
    cmp shared.svg "$here/shared.svg"
    cmp sweep.svg "$here/sweep.svg"
    python3 shared_ui.py
    python3 late_view.py
    cmp late.html "$here/late.html"
    cmp late.svg "$here/late.svg"
    python3 late_ui.py
    python3 overlap_view.py
    cmp overlap.html "$here/overlap.html"
    cmp overlap.svg "$here/overlap.svg"
    python3 overlap_ui.py
    python3 continuous_view.py
    cmp continuous.html "$here/continuous.html"
    cmp continuous.svg "$here/continuous.svg"
    python3 continuous_ui.py
fi
echo PASS
