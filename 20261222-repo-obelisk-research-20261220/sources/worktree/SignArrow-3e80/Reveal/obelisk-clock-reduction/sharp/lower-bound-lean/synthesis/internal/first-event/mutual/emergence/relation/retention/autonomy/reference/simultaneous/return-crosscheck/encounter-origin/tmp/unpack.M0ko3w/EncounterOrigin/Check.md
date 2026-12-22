# Verification

[Proof](Probe.lean) · [Tour extension](ContactTour.lean) · [Axiom receipt](Audit.log) · [External pins](dependencies.sha256) · [Native digests](evidence/pins.json)

The proof package is a local replay for the specified Mac workspace. It uses Lean 4.36.0 and existing read-only compilation caches. It does not include those caches, the local Obelisk binaries, or their license and build dependencies. The manifest pins the selected external source and object files, including the Palomar dependencies. The normal Obelisk and Mathlib environment must already be present. The script checks this workspace's pins before replay.

## Run in a fresh copy in a writable study directory

```sh
bash replay.sh
```

The proof checks can also be run directly from the package root.

```sh
mkdir -p tmp
. ./env.sh
lean -j1 -DwarningAsError=true -o Probe.olean Probe.lean >Probe.log
lean -j1 -DwarningAsError=true -o ContactTour.olean ContactTour.lean >ContactTour.log
python3 -B audit.py
```

**Lean.** Probe.lean embeds the two prior conditional reductions in Joined.lean and includes each new proof in order. The prior files correspond to higher-frontier-dec18/otherness/Common.lean and higher-frontier-dec18/foundation/Probe.lean, with imports consolidated. Cut supplies the live operator and flag lemmas. The independent replay needs no intermediate Joined or New object. The second file imports the checked Probe and the existing ClosedLoop module. All new theorems print their axiom dependencies. The source check, log check and local replay use no native decision shortcut and no Lake invocation.

**Native.** The checked requests in evidence/native each have a corresponding original request and output. The replay makes a new copy of the saved pins, regenerates the finite records, asks the core engine to check each expected SHA-256, and compares the core repair costs with local recovery. It also reruns the existing mixed-write gate replay on copies of the inputs. The 'contact', 'past' and 'same_otherness' jobs encode the two-row collisions proved in Lean. They measure the resulting repair, without simulating the microscopic gates. The two opening jobs instead compute equivalence of entire occupancy subtrees by product reachability. The thirteen-state job refines the proposed binary readout to stability. The native 'instant_to_future' cost of eleven auxiliary symbols concerns this particular output map.

**Enumeration.** cuts.py reads the 17 transitions from Lean. catalog.py translates the candidate partitions into Enum.lean. The latter is already included in Probe.lean. The kernel checks every candidate and the converse, so an untrusted generator cannot validate a missing case. The supplementary counts grouped by size and two-sided composition in the native log come from Python. The classification, sharp minima, all-word reductions and counterexamples are Lean statements.

**Scope.** The earlier controls are recorded in evidence/old.log. The Palomar gate replay is recorded separately in evidence/internal.log. The diagram tests compare all 116 selections at three widths against the stored equivalence relations in a scripted DOM. They test behavior and label coordinates, without a browser screenshot. Local scratch directories, generated object files and temporary links are excluded from the archive.
