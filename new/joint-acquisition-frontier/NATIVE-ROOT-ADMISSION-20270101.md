# Actual E/U root admission: the hidden quadratic wall
2027-01-01 UTC. Parallel native-port lane, independently replayed by coordinating agent.

Sources: [Correspondences 10 contacts](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a110dfc4c5d18bf054fffa6299f500f5c461d03a/new/correspondences/10/Contacts.md); [Ground checkpoint 13 square](https://github.com/WILLxORxBILLY/obelisk-everything/blob/468dae888d29851fe535d6260d106aad5ba5ef1b/new/paper-frontier/13/Square.md). Native [checker](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/checker.rs#L714-L817) and [engine](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L525-L567), graph operations 1341–1377, compare 1110–1128, anonymous port index 514, serialized adjacency 3433–3439.

In the actual coordinate forms B6=(36,20,11,4,2,1), B8=(22,41,73,134,97,146,148,104), take E the standard basis, U replacing first four by (14,13,11,7). Define
 q(x)=Σ x_i + Σ_{i<j} B_ij x_i x_j mod 2.
Then q(x+y)=q(x)+q(y)+B(x,y). On both actual banks all original residents have q=1. Every hit production or live F18 grade turn on any two q=1 residents stays q=1. This includes arbitrary dynamic changes of the original residents and retention of intermediate grades. Both five-axis menus H6=(10,26,61,29,48) and H8=(36,67,96,99,100) have q=0. Thus no scheduling, repeated production, or signed lift of such grade turns can access any H via these rosters alone.

Exact closure replay: both E6,U6 generate all 36 nonsingular q=1 points, and both E8,U8 all 120. Nonzero singular q=0 counts 27 and 135 respectively (Arf type one in six, zero in eight, from the counts including zero). In addition, the complete q=1 positive presentation on the actual rank-six roster closure has 36 generators, 120 distinct positive triangle relations of rank 30, quotient dimension six; rank eight has 120 generators, 1120 positive triangle relations of rank 112, quotient dimension eight. This exact elimination shows that the whole root table already determines its linear dependence structure. Yet the actual reachable production grades are still only the nonsingular ones. Linear reconstruction of the missing grades and lawful authority for a live actor are different operations.

## The precise constructive escape
One separately admitted nonzero singular mobile resident suffices for sequential access to every nonzero singular q=0 grade using the original fixed E or U bank of genuine actors. For the full available q=1 closure, two different singular p,t with B(p,t)=1 have q(p+t)=1, so turn by p+t sends p to t in one move. When B(p,t)=0, independence makes the constraints B(p,u)=B(t,u)=1 solvable; adding p flips q(u) and preserves both hits, so choose u singular. Then two such moves suffice, and one cannot when p,t are silent. This uses an actual mobile resident and legal turns, not just free new ports.

For fixed original actors only, exhaustive BFS for all singular starts gives:
| Roster | Positive root closure | Singular points | Exact diameter | Worst distance to any H member |
|---|---:|---:|---:|---:|
| E6 | 36 | 27 | 16 | 8 |
| U6 | 36 | 27 | 10 | 5 |
| E8 | 120 | 135 | 8 | 5 |
| U8 | 120 | 135 | 8 | 6 |
Thus no generated profiles need be promoted to actor ports. The conditional escape is one live admitted singular mobile token. One mobile token is not five simultaneous independent addresses; fixed immutable original bank with all five H addresses required simultaneously needs five extra resident tokens simply by role count, which is not a lower bound if modifying the bank is allowed.

## Native version-control negative control
In source-inspected native three-argument turn(actor,recipient,graph), the result is a modified Graph value with predeclared Port labels; ordinary compare/produce refer to immutable model Space/compare table. Anonymous port constructor starts beyond model size and is not a promotion into original comparison D. Thus a serialized graph can verify numerical reconfiguration without the ordinary comparison being bound to that updated graph.

Concrete source-inspected (not executed in native binary for this report) fixture:
```
model RootEscape { port [e1,e2,e4,e8,e16,e32,e64,e128,mobile] compare = [[0,1,1,0,1,0,0,0,0],[1,0,0,1,0,1,0,0,0],[1,0,0,1,0,0,1,0,0],[0,1,1,0,0,0,0,1,0],[1,0,0,0,0,1,1,0,1],[0,1,0,0,1,0,0,1,0],[0,0,1,0,1,0,0,1,0],[0,0,0,1,0,1,1,0,1],[0,0,0,0,1,0,0,1,0]] }
old = compare(e1,mobile)
g1 = turn(e128,mobile,compare)
g2 = turn(e8,mobile,g1)
g3 = turn(e2,mobile,g2)
g4 = turn(e64,mobile,g3)
g5 = turn(e128,mobile,g4)
staticAfter = compare(e1,mobile)
g6 = turn(e128,mobile,g5)
g7 = turn(e64,mobile,g6)
g8 = turn(e2,mobile,g7)
g9 = turn(e8,mobile,g8)
g10 = turn(e128,mobile,g9)
```
The mobile grade route is 9→137→129→131→195→67, reaching true H in five calls. Initial adjacency masks [22,41,73,134,353,146,148,360,144]; g1 [22,41,73,390,353,402,404,360,248]; g2 [22,297,329,390,353,402,404,104,126]; g3 [278,297,329,134,353,146,404,104,87]; g4 [278,297,73,134,97,146,404,360,195]; g5 [278,297,73,390,97,402,148,360,171]. Reverse calls restore initial adjacency. Initial static read 0; expected staticAfter also 0 by inspected immutable table, whereas g5 mobile row bit zero is 1. Run native fixture and test actual protection before asserting binding. Sharp U8 route 156→145→159→143→132→164→36 using actors [13,14,16,11,32,128]. These are mathematical grade transitions, not hardware enactment. A new physically admitted q0 actor, legal updating and a trusted live source interface are still premises.

Replay: native-root-admission-replay.js/json. Exact BFS and positive closure over all four actual numeric banks; independent rerun reproduces counts, plus positive-presentation ranks. No new native binary or Lean claimed.
