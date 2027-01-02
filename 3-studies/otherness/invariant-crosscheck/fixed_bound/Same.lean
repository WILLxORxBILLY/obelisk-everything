import Obelisk
import Link
namespace PortGap.Rail
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P}
variable (r : Rail H a) (h : Axiom H) (m : Room P)
include h m
theorem compare_pair (p q N T S U V W X k v l j x y g i1 j1 n1 b1 i2 j2 n2 b2 : ℕ)
    (ok :
      0 < N ∧ 0 < T ∧ 0 < S ∧ 0 < U ∧ 0 < V ∧ 0 < W ∧ 0 < X ∧
      0 < k ∧ 0 < v ∧ 0 < l ∧ 0 < j ∧ 0 < x ∧ 0 < y ∧ 0 < g ∧
      0 < i1 ∧ 0 < j1 ∧ 0 < n1 ∧ 0 < b1 ∧ 0 < i2 ∧ 0 < j2 ∧ 0 < n2 ∧ 0 < b2 ∧
      U ≠ V ∧ U+V=N*p+N*p ∧ V*U=T*T ∧ W ≠ X ∧ W+X=N*q+N*q ∧ X*W=S*S ∧
      N*q/2+N*q/2=N*q ∧ N*q+T=i1*n1 ∧ N*q+j1*b1=T ∧ i1*b1=k ∧ j1*n1=k+v ∧
      N*p/2+N*p/2=N*p ∧ N*p+S=i2*n2 ∧ S+j2*b2=N*p ∧ i2*b2=l ∧ j2*n2=j ∧
      x*l=N*N ∧ y*j=N*N ∧ k*x=g*g ∧ v*y=g*g ∧ k/2+k/2=k) :
    profile OrderFree (r.ray 0) (r.ray q) ≠ profile OrderFree (r.ray 0) (r.ray p) := by
  obtain ⟨pn,pt,ps,pu,pv,pw,px,pk,pv',pl,pj,px',py,pg,
    ai,aj,an,ab,bi,bj,bn,bb,du,su,mu,dw,sw,mw,
    ec,h1,h2,h3,h4,ed,l1,l2,l3,l4,o1,o2,o3,o4,ek⟩ := ok
  intro eq
  obtain ⟨z,a⟩ := r.refine_at N pn h
  have e0 : z.ray 0 = r.ray 0 :=
    Subtype.ext (congrArg (s H _) (show z.u 0 = r.u 0 by simpa using a 0))
  have e (b) : z.ray (N*b) = r.ray b := Subtype.ext (congrArg (s H _) (a b))
  have f : profile OrderFree (z.ray 0) (z.ray (N*q)) =
      profile OrderFree (z.ray 0) (z.ray (N*p)) := by rw [e0,e,e,eq]
  have u := z.either_yes h m _ _ _ _ pt pu pv du su mu
  have w := z.either_yes h m _ _ _ _ ps pw px dw sw mw
  rw [← f] at u
  rw [f] at w
  obtain ⟨A,eA,kA⟩ := z.high h m _ _ _ _ _ _ pt ai aj an ab ec h1 h2 u
  obtain ⟨B,eB,kB⟩ := z.low h m _ _ _ _ _ _ ps bi bj bn bb ed l1 l2 w
  rw [h3,h4] at kA
  rw [l3,l4] at kB
  obtain ⟨C,eC,kC⟩ := z.transfer h m B eB pl pj pn px' py o1 o2 kB
  obtain ⟨D,eD,kD⟩ := z.transfer h m C eC px' py pg pk pv' o3 o4 kC
  exact z.conflict h m A eA pk D eD kD ek kA

theorem ratio_2_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 2) :=
  r.compare_pair h m 2 1 7832087344426800 15567779767691424 1197848652677040 13929066107934432 17399283269772768 92142204052080 15572032484801520 12669171403061376 1618596041688150 43695713614640256 5582504715210150 1403835458821250 10988184569481600 4217277800845200 109044028464 66581391786 214591 116184 1128271886352 373536615270 14945 38728 (by decide)

theorem ratio_4_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 4) :=
  r.compare_pair h m 4 1 216388261800 692442437760 25369658280 346221218880 1384884875520 1492332840 431284190760 621183544650 75313736214 2484734178600 301254944856 18844623400 155429415000 108194130900 1119249630 857755272 812 555 4476998520 1513843944 199 555 (by decide)

theorem ratio_5_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 5) :=
  r.compare_pair h m 5 1 4471230400 4907448000 981489600 545272000 44167032000 109054400 8833406400 1814665216 439824784 45366630400 10995619600 440674150 1818169600 894246080 8724352 2097200 1075 208 218108800 102762800 107 208 (by decide)

theorem ratio_7_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 7) :=
  r.compare_pair h m 7 1 23611958893053200 119688205423407600 23372243574342000 51294945181460400 279272479321284400 20255944431096400 26967973355010000 117324612380915168 22819119724832 11732461238091516800 2281911972483200 47519833345550 244323448708904450 2361195889305320 330641818912 270760109600 433400 354839 8266045472800 99982998400 22823 1419356 (by decide)

theorem ratio_8_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 8) :=
  r.compare_pair h m 8 1 5409400 25965120 3245640 8655040 77895360 1081880 9736920 22989950 5062562 91959800 20250248 318200 1445000 2704700 270470 241832 116 85 1081880 470936 43 85 (by decide)

theorem ratio_9_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 9) :=
  r.compare_pair h m 9 1 49465920 392817600 29679552 235690560 654696000 9893184 89038656 335980288 116006912 755955648 261015552 3236800 9374450 32977280 775936 792960 570 433 1745856 959616 272 433 (by decide)

theorem ratio_10_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 10) :=
  r.compare_pair h m 10 1 93600 360000 36000 72000 1800000 7200 180000 345600 4050 8640000 101250 1014 86528 18720 21600 16650 21 16 108000 11250 9 80 (by decide)

theorem ratio_12_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 12) :=
  r.compare_pair h m 12 1 1037882683656 5860984566528 399185647560 1465246141632 23443938266112 79837129512 1995928237800 5600078914528 341612288738 50400710230752 3074510598642 21372723918 350364856608 345960894552 521811304 449413146 13221 10732 4696301736 1123314066 2737 10732 (by decide)

theorem ratio_14_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 14) :=
  r.compare_pair h m 14 1 754550797000 6338226694800 731333849400 2112742231600 19014680084400 568815216200 940286377800 3270272904800 8839961281250 6409734893408 17326324111250 88825343750 32860224800 538964855000 1658353400 2831478650 4277 1972 3250372664 4985992550 3475 1972 (by decide)

theorem ratio_15_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 15) :=
  r.compare_pair h m 15 1 137403859320 315220618440 21014707896 24247739880 4097868039720 1616515992 273191202648 277861137736 11795121464 10003000958496 424624372704 1887415650 44462404350 22900643220 1257290216 804600720 360 221 45262447776 9230964624 46 221 (by decide)

theorem ratio_16_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 16) :=
  r.compare_pair h m 16 1 5890047501888 93406771003392 4062101725440 81730924627968 106750595432448 1624840690176 10155254313600 90200226986496 6142459723224 360800907945984 24569838892896 96154579466 1412001915264 2945023750944 5392170432 5231750568 18415 16728 7189560576 1796960352 13673 50184 (by decide)

theorem ratio_17_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 17) :=
  r.compare_pair h m 17 1 1314766778747760 19256276513351808 647164994720400 11003586579058176 33698483898365664 170306577558000 2459226979937520 18381477126966192 1697190704071200 73525908507864768 6788762816284800 23510239010700 254628380645762 657383389373880 314412143184 306886573296 65427 58463 419216190912 123747043680 54860 175389 (by decide)

theorem ratio_4_3 :
    profile OrderFree (r.ray 0) (r.ray 3) ≠ profile OrderFree (r.ray 0) (r.ray 4) :=
  r.compare_pair h m 4 3 184489680480 730466755200 547850066400 633071187840 842846256000 474803390880 632134692000 387182498850 199759579614 688324442400 355128141536 49448254496 95842706400 138367260360 175592970 80271072 7312 2205 936495840 258651232 1373 735 (by decide)

theorem ratio_5_4 :
    profile OrderFree (r.ray 0) (r.ray 4) ≠ profile OrderFree (r.ray 0) (r.ray 5) :=
  r.compare_pair h m 5 4 112710000 527482800 173400000 365180400 761919600 34680000 867000000 267267200 13281250 2405404800 119531250 5281250 106278016 37570000 115600 33150 8463 2312 5895600 956250 125 408 (by decide)

theorem ratio_3_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 3) :=
  r.compare_pair h m 3 1 19713315600 52182306000 4035431664 31309383600 86970510000 417458448 39009172752 47868568704 897841296 430817118336 8080571664 902041250 48092490000 6571105200 92768544 62924400 775 516 278305632 35597232 227 1548 (by decide)

theorem ratio_6_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 6) :=
  r.compare_pair h m 6 1 1700187198489000 3923508919590000 1323530342208360 784701783918000 19617544597950000 632992772360520 2767381624617480 3203812017180000 698815747854050 21657769236136800 4723994455493378 133468801813750 611905144500000 653918153265000 773867637000 537034232150 7267 4140 5231345226120 2144346098726 2203 4140 (by decide)


theorem single (p q N t u w i j n b v k : ℕ)
    (ok : 0 < N ∧ 0 < t ∧ 0 < u ∧ 0 < w ∧ u ≠ w ∧ u+w=N*p+N*p ∧ w*u=t*t ∧
       0 < i ∧ 0 < j ∧ 0 < n ∧ 0 < b ∧ 0 < v ∧ 0 < k ∧ N*q/2+N*q/2=N*q ∧
       N*q+t=i*n ∧ N*q+j*b=t ∧ i*b+v=j*n ∧ v*(i*b)=k*k ∧ i*b/2+i*b/2=i*b) :
    profile OrderFree (r.ray 0) (r.ray q) ≠ profile OrderFree (r.ray 0) (r.ray p) := by
  obtain ⟨pn,pt,pu,pw,d,sq,prod,pi,pj,ph,pb,pv,pk,ec,aa,bb,cc,dd,ee⟩ := ok
  obtain ⟨z,a⟩ := r.refine_at N pn h
  have e0 : z.ray 0 = r.ray 0 :=
    Subtype.ext (congrArg (s H _) (show z.u 0 = r.u 0 by simpa using a 0))
  have e (b) : z.ray (N*b) = r.ray b := Subtype.ext (congrArg (s H _) (a b))
  intro eq
  have f : profile OrderFree (z.ray 0) (z.ray (N*q)) =
      profile OrderFree (z.ray 0) (z.ray (N*p)) := by rw [e0,e,e,eq]
  have u' := z.either_yes h m _ _ _ _ pt pu pw d sq prod
  rw [← f] at u'
  exact z.exclusion h m _ _ _ _ _ _ _ _ pt pi pj ph pb pv pk ec aa bb cc dd ee u'

theorem ratio_11_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 11) :=
  r.single h m 11 1 1102 8778 3762 20482 76 404 130 19 51076 8588 (by decide)

theorem ratio_13_1 :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray 13) :=
  r.single h m 13 1 170 1950 1170 3250 20 356 106 5 37636 1940 (by decide)

theorem ratio_3_2 :
    profile OrderFree (r.ray 0) (r.ray 2) ≠ profile OrderFree (r.ray 0) (r.ray 3) :=
  r.single h m 3 2 58 126 54 294 22 10 11 1 88 44 (by decide)

theorem first_seventeen (n : ℕ) (lo : 2 ≤ n) (hi : n ≤ 17) :
    profile OrderFree (r.ray 0) (r.ray 1) ≠ profile OrderFree (r.ray 0) (r.ray n) := by
  have g : n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 ∨ n = 11 ∨ n = 12 ∨ n = 13 ∨ n = 14 ∨ n = 15 ∨ n = 16 ∨ n = 17 := by omega
  rcases g with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact r.ratio_2_1 h m
  · exact r.ratio_3_1 h m
  · exact r.ratio_4_1 h m
  · exact r.ratio_5_1 h m
  · exact r.ratio_6_1 h m
  · exact r.ratio_7_1 h m
  · exact r.ratio_8_1 h m
  · exact r.ratio_9_1 h m
  · exact r.ratio_10_1 h m
  · exact r.ratio_11_1 h m
  · exact r.ratio_12_1 h m
  · exact r.ratio_13_1 h m
  · exact r.ratio_14_1 h m
  · exact r.ratio_15_1 h m
  · exact r.ratio_16_1 h m
  · exact r.ratio_17_1 h m
end
end PortGap.Rail
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.Rail.compare_pair
#print axioms PortGap.Rail.ratio_2_1
#print axioms PortGap.Rail.ratio_4_1
#print axioms PortGap.Rail.ratio_5_1
#print axioms PortGap.Rail.ratio_7_1
#print axioms PortGap.Rail.ratio_8_1
#print axioms PortGap.Rail.ratio_9_1
#print axioms PortGap.Rail.ratio_10_1
#print axioms PortGap.Rail.ratio_12_1
#print axioms PortGap.Rail.ratio_14_1
#print axioms PortGap.Rail.ratio_15_1
#print axioms PortGap.Rail.ratio_16_1
#print axioms PortGap.Rail.ratio_17_1
#print axioms PortGap.Rail.ratio_4_3
#print axioms PortGap.Rail.ratio_5_4
#print axioms PortGap.Rail.ratio_3_1
#print axioms PortGap.Rail.ratio_6_1
#print axioms PortGap.Rail.single
#print axioms PortGap.Rail.ratio_11_1
#print axioms PortGap.Rail.ratio_13_1
#print axioms PortGap.Rail.ratio_3_2
#print axioms PortGap.Rail.first_seventeen
