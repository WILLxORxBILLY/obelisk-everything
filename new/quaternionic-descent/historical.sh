#!/bin/sh
set -eu
src=../../2-core-and-proofs/20261222-repo-obelisk-v6/core
work=${1:?use a new scratch path}
mkdir "$work"
cp -R "$src" "$work/core"
cd "$work/core"
lean --version | grep 'version 4.36.0,'
export LEAN_NUM_THREADS=4
set -- ObeliskV6.Forms.QuaternionSplit
for name in QuaternionClass QuaternionFiveClass QuaternionFourClass QuaternionBoundaries \
    QuaternionShaExact QuaternionShaThree QuaternionResolution QuaternionSETBoundaries \
    QuaternionDomainWall QuaternionFieldAnomaly QuaternionFieldDictionaryJoin \
    QuaternionPartitionFunction QuaternionStateSpace QuaternionSandwich ConeSign \
    NappeChoice NappeSpinLift BranchCharacters WilsonChoice WilsonLift LiftVariation \
    KleinBackgrounds SeamClasses LocalTomography ConeQuaternionMemory
do set -- "$@" "ObeliskV6.Bridges.$name"
done
lake build "$@"
for name do echo "import $name"; done > Audit.lean
for name in not_coboundary abelian_blind Twisted.not_coboundary Twisted.abelian_blind
do echo "#print axioms ObeliskV6.Bridges.QuaternionClass.$name" >> Audit.lean
done
lake env lean Audit.lean
