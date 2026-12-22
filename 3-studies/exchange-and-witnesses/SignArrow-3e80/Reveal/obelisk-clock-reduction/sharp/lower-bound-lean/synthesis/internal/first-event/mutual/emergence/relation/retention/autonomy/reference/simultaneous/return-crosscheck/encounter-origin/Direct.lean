namespace EncounterOrigin
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.Weave Encounter.Export Encounter.Composition
open Pulse AgainQ
open BoundaryFoundation
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000

structure Seed where
  p : Trial
  i : State
  aux : H
  f : Frame
  ready : Ready p f
  k : Kit
  free : Blank k
  flag : H
  cold : flag.1=0
  bank : Bank

def zeroH : H := (0,0)
def exampleSeed : Seed :=
  ⟨⟨(1,2),by decide⟩,(0,0,0,0),zeroH,(zeroH,zeroH),by unfold Ready; decide +kernel,
    ⟨zeroH,zeroH,zeroH,zeroH,zeroH,zeroH,⟨zeroH,zeroH,zeroH,zeroH⟩⟩,
    by repeat' constructor,
    zeroH,rfl,(zeroH,zeroH)⟩
def pair (d : Seed) := get d.p d.i d.aux d.f
theorem lit (d : Seed) : Lit (pair d).1.1 (pair d).2.1 :=
  (made d.p d.i d.aux d.f d.ready).1
def second (d : Seed) : Trial :=
  ⟨((pair d).1.1,(pair d).2.1),(lit d).1,(lit d).2.1⟩
def mirror (d : Seed) : Trial :=
  ⟨(d.p.val.2,d.p.val.1),d.p.property.2,d.p.property.1⟩
def contrast (p : Trial) := xor p.val.1 p.val.2
theorem unequal (p : Trial) : contrast p ≠ 0 ↔ p.val.1 ≠ p.val.2 :=
  (by decide +kernel : ∀ a b : V, xor a b ≠ 0 ↔ a ≠ b) _ _
theorem madeApart (d : Seed) : Apart d.p (second d) := by
  refine ⟨(unequal d.p).mpr d.ready.1,(unequal (second d)).mpr (lit d).2.2,?_⟩
  have v := (made d.p d.i d.aux d.f d.ready).2
  change F (second d).val.1 (second d).val.2=d.p.val.2 at v
  have c : contrast (second d)=d.p.val.2 := by
    rw [F,ite_eq_right (not_or.mpr (second d).property),ite_eq_right (show (second d).val.1≠(second d).val.2 from (lit d).2.2)] at v
    exact v
  change contrast d.p ≠ contrast (second d)
  rw [c];exact (by decide +kernel : ∀ x y : V, x ≠ 0 → xor x y ≠ y) _ _ d.p.property.1
theorem mirrored (d : Seed) :
    mirror d ≠ d.p ∧ (mirror d).val.1≠(mirror d).val.2 ∧ contrast (mirror d)=contrast d.p := by
  refine ⟨fun u => d.ready.1 (congrArg (fun p : Trial => p.val.1) u.symm),d.ready.1.symm,?_⟩
  exact (by decide +kernel : ∀ x y : V, xor x y=xor y x) _ _

def act (p : Trial) := block p.val.1 p.val.2
theorem sq (p : Trial) (h : p.val.1≠p.val.2) (s : Bank) : act p (act p s) = sign s :=
  square _ _ h s
theorem parallel (p r : Trial) (h : contrast p=contrast r) (s : Bank) :
    act r (act p s) = act p (act r s) := by
  have b : ∀ x y z : V, xor (xor x y) z=xor (xor x z) y := by decide +kernel
  have a : ∀ x y z t : V, xor (xor (xor x y) t) z=xor (xor (xor x z) t) y := by decide +kernel
  unfold contrast at h
  simp only [act,block,shift,Obelisk.Readings.MixedWrites.BoundaryTransport.join,h]
  exact Prod.ext (Prod.ext rfl (b _ _ _)) (Prod.ext rfl (congrArg (fun x : V => xor x _) (a _ _ _ _)))
theorem alternating (p r : Trial) (hp : p.val.1≠p.val.2) (hr : r.val.1≠r.val.2)
    (s : Bank) : act r (act p (act r (act p s))) =
    if contrast p=contrast r then s else sign s := by
  split
  next h =>
    rw [parallel p r h s,sq _ hp]
    change block _ _ (sign (act r s))=_
    rw [silent]
    change sign (act r (act r s))=_
    rw [sq _ hr,(Composition.live s).2]
  next h =>
    have sw : act r (act p s)=sign (act p (act r s)) :=
      exchange _ _ _ _ ((unequal p).mpr hp) ((unequal r).mpr hr) h s
    have central (t : Trial) (z : Bank) : act t (sign z)=sign (act t z) := silent _ _ _
    rw [sw,central,central,sq _ hp,central,sq _ hr,(Composition.live s).2]

def letters (d : Seed) (r : Trial) (w : W) : Compile.Word :=
  w.map fun c => if c then r else d.p
def run (d : Seed) (r : Trial) (w : W) := Compile.walk (letters d r w) d.bank
def state (d : Seed) (r : Trial) (w : W) :=
  Track.play (pair d).1 (pair d).2 d.i d.aux (letters d r w) (d.bank,d.k,d.flag)
def signal (d : Seed) (r : Trial) (w : W) := (state d r w).2.2.1
theorem stateEq (d : Seed) (r : Trial) (w : W) :
    state d r w=(run d r w,d.k,Track.code (pair d).1 (pair d).2
      (Track.offsetBit (pair d).1 (pair d).2 d.bank) d.flag.2 (run d r w)) :=
  Track.cold _ _ _ (lit d) d.free _ d.cold _ _ _ _
theorem same (d : Seed) (r : Trial) {u v : W} (h : run d r u=run d r v) :
    Future (signal d r) u=Future (signal d r) v := by
  funext w
  have e : run d r (u++w)=run d r (v++w) := by
    unfold run letters at *
    rw [List.map_append,List.map_append,Compile.cat,Compile.cat,h]
  simp only [Future,signal,stateEq,e]
theorem bump (d : Seed) (r : Trial) (w : W) :
    run d r (w++[false,false])=sign (run d r w) := by
  unfold run letters
  rw [List.map_append,Compile.cat]
  exact sq d.p d.ready.1 _
theorem visible (d : Seed) (r : Trial) :
    signal d r [] ≠ signal d r [false,false] := by
  have b := bump d r []
  change run d r [false,false]=sign d.bank at b
  have v := reports (pair d).1 (pair d).2 d.bank [] (letters d r [false,false]) b
  have a : report (pair d).1 (pair d).2 d.bank []=false := by
    simp [AgainQ.report,Compile.walk]
  rw [a] at v
  have iden (w : W) : signal d r w =
      color (pair d).1.1 (report (pair d).1 (pair d).2 d.bank (letters d r w)) := by
    unfold signal; rw [stateEq];rfl
  rw [iden,iden,v,show letters d r []=[] from rfl,a]
  exact (lit d).1.symm
end EncounterOrigin
