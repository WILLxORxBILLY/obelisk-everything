"""The search.  All 16 worlds with attractive gravity, built from four yes/no ingredients.  The rules are results of the runs; nothing else goes in.
matter: ordinary matter.  cancel: 36 Weyl-invariant box^2 fields.  weyl: a Weyl term put in by hand.  reach: fields only, up to any energy.
rule 1  size is hidden by gravity's constraints, so the stretch ghost is absent, unless a Weyl term is present   (two_protections, scalars.py)
rule 2  a Weyl term, or a nonzero total anomaly number c, gives the graviton a ghost or a complex pair at high enough energy (poles.py, modes.py)
rule 3  the box^2 fields with a=2 are made by gravity with negative total probability at every energy   (anomaly.py, rate.py)"""
import itertools
rows=[]
for matter,cancel,weyl,reach in itertools.product((0,1),repeat=4):
    c=(288 if matter else 0)-(288 if cancel else 0)
    bad_graviton=int(weyl or c!=0); safe=int(not cancel and not (bad_graviton and reach)); rows.append((matter,cancel,weyl,reach,int(c==0),bad_graviton,safe))
nm=['w'+''.join(map(str,r[:4])) for r in rows]
o=['# The search: all 16 worlds with attractive gravity.  Agent-written, 2026-12-26.  Eight words only.','# Name wMCWR: matter, cancel, weyl, reach.  Built by search.py from three rules.','model Attract { case ['+', '.join(nm)+'] }']
for i,n in enumerate(('matter','cancels','weyl','reach','czero','badgrav','safe')): o.append('read %-7s = ['%n+','.join(str(r[i]) for r in rows)+']')
o+=['read quiet   = ['+','.join(str(int(not r[1] and not r[3])) for r in rows)+']   # no cancelling fields, limited energy','prove force(quiet,1,safe,1)','prove force(cancels,1,safe,0)','prove force(change(matter,reach),1,safe,0)','prove force(change(weyl,reach),1,safe,0)','prove force(reach,1,safe,"free")','prove force(reach,0,safe,"free")',
'refute covers([cancels,reach], safe)','refute covers([czero,reach], safe)','prove covers([cancels,reach,badgrav], safe)','prove covers([matter,cancels,weyl,reach], safe)','prove force(change(change(matter,czero),reach),1,safe,0)','prove force(change(safe,reach),1,matter,0)','prove force(change(safe,reach),1,badgrav,0)','prove force(change(safe,matter),1,reach,0)']
open('Search.obl','w').write('\n'.join(o)+'\n')
print('safe worlds:',[n for n,r in zip(nm,rows) if r[-1]]); print('safe at every energy:',[n for n,r in zip(nm,rows) if r[-1] and r[3]])
