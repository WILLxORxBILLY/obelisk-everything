import shutil
R='/home/user/obelisk-everything/algorithm-20261223/'
shutil.copy('/tmp/claude-0/s/756915953289/scratchpad/nr/native_radical.py', R+'joint-closure/native_radical.py')
p=R+'joint-closure/LEDGER.md'; t=open(p,encoding='utf-8').read()
def rep(old,new):
    global t
    assert t.count(old)==1, old[:60]; t=t.replace(old,new)
i=t.index("| M16 |"); j=t.index("\n",i)
add='''
| M17 | **An odd silent charge is a native imaginary unit.** On a degenerate chart, q is linear on the radical, the grades silent to every grade. A radical grade r with q(r) = 1 has a lift that squares to −1 and commutes with every lift. So it acts as ±i on each sector, and no antiunitary fixes the lifts. At rank 4 plus a one-grade radical, all 64 (chart, structure) cases are computed exactly. An odd radical grade gives an infinite group and commutant 1, so the closure is SU(8) with no supplied phase. An even one gives commutant 2, the quotient's SO(8) or USp(8) by its Arf invariant. By the window argument, at every rank, an odd radical grade gives SU(2^{m+1}) on each sector, and an even radical gives the quotient's type. | derived (exact base, window argument) | `native_radical.py` A–C |
| M18 | **Inside the actual chart.** In J8, for every signed structure and every odd grade h (there are 120 or 136 per structure), the grades silent to h form a sub-chart with radical {h}. There g_h is a native i, and coherent contacts are strictly universal on each of g_h's two sectors, which Θ swaps (direct check: SU(16)). The actual square's plane (receipts 7, 39, 103, 71) has radical {96}, which is Report 20's silent h. Since q(96) = q(32) + q(64), h is odd exactly when the square's actors have opposite parity: 128 structures, none of them among REALTURNS' 64 with both real turns. Under the declared charge h is even, but the actor 32 is odd, so it is a native i for every charge silent to it (direct check: SU(16)). | derived; checked | `native_radical.py` D |'''
t=t[:j]+add+t[j:]
rep("- **Connection to other lanes.**",
    "- **Native imaginary unit (M17, M18).** REALTURNS found that the silent pair's route needs the phase i. That phase is native wherever a charge is odd and silent to the words in play: its lift squares to −1 and commutes with them. The square's real turns (both actors odd) make its own silent charge h even, so the square cannot have both. But every structure has odd charges, and each is a native i for the charges silent to it. So complex quantum computation on a sector of an odd silent charge needs no supplied phase. On the whole register, Θ still pairs that sector with its mirror.\n- **Connection to other lanes.**")
rep("M14 to M16 from `native_charts.py` (log `native_charts.log`).","M14 to M16 from `native_charts.py` (log `native_charts.log`), and M17 and M18 from `native_radical.py` (log `native_radical.log`).")
open(p,'w',encoding='utf-8').write(t)
p=R+'ALGORITHM.md'; t=open(p,encoding='utf-8').read()
old="A degenerate chart is not covered; its radical commutes with every gate."
assert t.count(old)==1
t=t.replace(old,"Degenerate charts are covered in section 1.26.")
sec='''## 1.26 The native imaginary unit (Jan 2, 2027, mine)

REALTURNS found that the silent pair's route to the square's receipts needs the phase i. This section finds where the Obelisk primitives supply it themselves. The check is `joint-closure/native_radical.py`, and the ledger's rows are M17 and M18.

1. **An odd silent charge is an i.** A grade silent to every grade in play commutes with all their lifts. If it is odd, its lift squares to $-1$, so on each sector it acts as $\\pm i$, and no antiunitary fixes the lifts. At rank 4 plus one such grade, all 64 (chart, structure) cases are computed exactly. With an odd silent grade the closure is SU(8), with no supplied phase; with an even one it is the real or quaternionic type of section 1.25. The window argument extends both to every rank.
2. **Every signed structure of J8 has such units.** Each odd grade $h$ (120 or 136 of them) is silent to the 127 nonzero grades of $h^\\perp$, and is the radical of that sub-chart. Coherent contacts there are universal for SU(16) on each sector of $g_h$ (checked directly). On the whole register, $\\Theta$ swaps the two sectors.
3. **The actual square.** Its plane (receipts 7, 39, 103, 71) has radical exactly $\\{96\\}$, Report 20's silent $h$. Since $q(96) = q(32) + q(64)$, $h$ is odd, and so a native i, exactly when the square's actors have opposite parity (128 of 256 structures). That never happens in REALTURNS' 64 structures where both actors' turns are real. So the square cannot have both real turns and its own i. Under Blueprint 16's declared charge, $h$ is even, but the actor 32 is odd, so it is an i for every charge silent to it.

So the primitives do not need a supplied non-real phase for complex quantum computation. What they need is an odd silent charge and a choice of its sector. The declared charge provides one, and REALTURNS' real turns for the square rule out the square's own.

'''
t=t.replace("# Part 2. How it is invoked", sec+"# Part 2. How it is invoked")
open(p,'w',encoding='utf-8').write(t)
p=R+'joint-closure/README.md'; s=open(p,encoding='utf-8').read()
i=s.index("| [native_charts.py]"); j=s.index("\\n",i)+1 if False else s.index("\n",i)+1
s=s[:j]+"| [native_radical.py](native_radical.py) · [log](native_radical.log) | The native imaginary unit: an odd silent charge acts as ±i, so coherent contacts reach SU with no supplied phase (rank-4 base, all 64 cases; every rank by windows); in J8 every odd grade is one for the grades silent to it; the square's silent h = 96 is odd exactly when its actors differ in parity; the declared charge's actor 32 is one (ledger M17, M18) |\n"+s[j:]
open(p,'w',encoding='utf-8').write(s)
p=R+'joint-closure/replay.sh'; s=open(p).read(); s=s.replace("compile_cost native_charts peer_checks","compile_cost native_charts native_radical peer_checks"); open(p,'w').write(s)
p=R+'checks/run_all.py'; s=open(p).read(); old="        ('../joint-closure/native_charts.py','../joint-closure/native_charts.log',[]),"
assert s.count(old)==1
s=s.replace(old,old+"\n        ('../joint-closure/native_radical.py','../joint-closure/native_radical.log',[]),"); open(p,'w').write(s)
p=R+'NEXT.md'; s=open(p,encoding='utf-8').read()
old="Open: degenerate charts, and which structure the actual receipts carry (REALTURNS leaves the bit free)."
assert s.count(old)==1
s=s.replace(old,"Degenerate charts too (ledger M17 and M18, section 1.26): an odd silent charge is a native i, and coherent contacts on its sector reach SU with no supplied phase. The declared charge's actor 32 is one. Open: which structure the actual receipts carry (REALTURNS leaves the bit free), and whether any native dynamics selects a sector of an odd silent charge.")
open(p,'w',encoding='utf-8').write(s)
p=R+'joint-closure/plates.py'; s=open(p).read()
old="With one supplied non-real phase, every structure gives SU(32).'"
assert s.count(old)==1
s=s.replace(old,"With one supplied non-real phase, every structure gives SU(32); and every odd charge h is a native i for the charges silent to it (native_radical.py; ledger M17, M18).'")
open(p,'w').write(s)
print('integrated')
