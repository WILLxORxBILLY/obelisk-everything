# Obelisk-Aperture-1 · native exchange

[Transfer proof](../REPORT-44.md) · [Selection and memory](../REPORT-45.md) · [Premises](../APERTURE-LEDGER.md) · [Paired data](joint.json) · [Frame and symmetry data](twins.json)

The basic interface is two eight-dimensional banks, source $p$ and delivery $s$, with the orthogonal sum of the Dynamics cube pairings. Integers are little-endian masks. Index $i$ is bit $2^i$. Both banks are in the original cube verification basis throughout. Frame order in the packet is for comparing runs. No node uses its index to win a tie.

Run with `B` pointing at the pinned native evaluator. From this directory use

```sh
"$B" run Cube.obl
"$B" run Dense.obl
"$B" run Omit.obl
"$B" run Shadow.obl
python3 native.py
```

`native.py` regenerates the three generated source strings and the packet, checks the exact interpreter input digests and compares all native outputs to independent binary arithmetic. It never writes checked-in files unless explicitly given `--write`. The three generated programs are pure expressions with observable reads. The negative control additionally has twelve Force and preservation judgments.

### Dynamics

`matrices[name].full[i]` gives both returned banks for an initial $(2^i,0)$. `omissions[j][i]` is the same test with actual actor pair `actors[j]` absent. The full second projection equals the cube operator on all three circuits. `failed` lists precisely the nonreciprocal omission maps. Read the native values `{cube,dense,split}skip{0..8}{a,d}{0..7}` as bit planes across the eight probes. Index 8 means intact. These are independent experiments. The deletion test relies on changing that gate alone.

`runs[name].launches[x]` is repeated application of one unchanged body to the actual returned pair on $x=23,255,113,0$. The final empty gate set verifies the held state. Each named list stores profiles in the frame, not ordinal positions. In the native `decision` case array the first eight paired values are readiness masks, the next eight are hubs, the next eight are enabled gates, and the last pair is the new plant. `decisiona0` through `decisiona7` and `decisiond0` through `decisiond7` are the corresponding bit planes. `live` is the only mutable input. The interpreter does not invoke itself.

Each site has available $w_i=(v_i,v_i)$ and $z_i=(Lv_i,0)$ with pairing $[i=j]$ across the lists. Define $P(t,u)=T_tu+u$. This returns the actor gated by comparison. The readiness rail is $P(P(w_i,\mathrm{live}),P(z_i,\mathrm{live}))$. A neighbor's rail $m_jw_j$ becomes $m_jz_i$ by two projections through $z_j$ then $z_i$, since neighbors pair to one also on the dual list. A node removes its own rail when a pair of its neighbors are both ready by subtracting the gated rail. The difference between its original and surviving rails gives the hub bit on $w_i$. Adjacent hubs veto nonhubs. The resulting masked turns commute. Wiring uses the installed contacts, two rounds of neighbor information on readiness, access to the shared pair and a stable snapshot during evaluation. Generated profiles are legal operands. Addresses of actual elementary factors remain an installation premise.

### Blueprint

`blueprint.chart` contains the eight images of the verification axes. XOR the columns for the set bits of a profile. The low and high nibbles are the two halves in Blueprint coordinates, with comparison $X\cdot Y'+Y\cdot X'$ and charge $X\cdot Y$. The driver verifies this on all profiles. At each actual single diagonal transfer the delivered difference is $v$. Its upper nibble $Y$ is nonzero because $q(v)=1$. For an independently installed slot $1\le k\le63$ take `blueprint.installedCodes[str(v)][k-1]`. This is $Y+16(kY)$ with the product in the field reduced by $z^6+z+1$. The check covers all 945 nonzero slot and nibble pairs. This table is the Blueprint sparse instrument's translation, without claiming its separately prescribed PairFold phase or actor.

Assign a physical slot only where a fixed monitor is actually installed. The address is a calibration input to that comparison. The selector consumes none of these codes. A batch with several simultaneous changes cannot be decoded by the one-change guarantee. Use a per-leg tap or observe separate windows and charge the additional access. The two-bank test also cannot turn an independently computed PairFold scalar into an authenticated physical sample.

### Negative controls

[Shadow.obl](Shadow.obl) has one source and two separate delivery planes. Compare the real bank, an untrusted presentation and the independent source on five trials. A forged output alone and a redirected delivery alone are each rejected by the joint test on this population. A simulator replacing both sides is outside that positive test. The two ending cases give the same terminal measurement after inverse and inaction. The full reversal script toggles every judgment separately. A refusal to accept the altered program is required for each test.
