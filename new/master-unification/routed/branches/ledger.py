"""Regenerate the pinned delta ledger. No implicit ref updates."""
from pathlib import Path
import subprocess, sys, json
assert __debug__
def git(*args):
    return subprocess.check_output(['git',*args],text=True).strip()
def snapshot(path):
    return {r.removeprefix('refs/heads/'):s for line in Path(path).read_text().splitlines() for s,r in [line.split('\t')]}
def write(p,x):
    v=json.dumps(x,indent=1,ensure_ascii=False)+'\n'
    if '--check' in sys.argv: assert Path(p).read_text()==v
    else: Path(p).write_text(v)
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
old=snapshot('../../data/refs-3.tsv')
old['research/master-unification-d92abba-7f31']='e56379f83097ec85fa6d1d5e1f064afdadc3e9e1'
new=snapshot('../refs-in.tsv')
assert set(old)==set(new) and len(new)==52
delta=[];pin={}
for name,s in sorted(new.items()):
    prev=old[name]
    if prev==s: continue
    assert git('merge-base',prev,s)==prev
    rows=[]
    for sha in git('rev-list','--reverse',prev+'..'+s).splitlines():
        files=[]
        for line in git('diff-tree','--no-commit-id','-r','--no-abbrev',sha).splitlines():
            detail,path=line.split('\t')
            _,_,before,after,kind=detail.split()
            assert kind in ('A','M')
            assert git('rev-parse',sha+':'+path)==after
            files.append(dict(path=path,blob=after,kind=kind))
        rows.append(dict(sha=sha,subject=git('show','-s','--format=%s',sha),files=files))
        pin[sha[:8]]=sha
    delta.append(dict(branch=name,previous=prev,tip=s,commits=rows))
write('delta.json',delta)
print('Head comparisons',len(new),'changed',len(delta),'commits',len(pin),'changed paths across commits',sum(len(c['files']) for t in delta for c in t['commits']))
nodes=[];edges=[]
def n(key,title,statement,short,path,status):
    if short:
        assert git('rev-parse',pin[short]+':'+path)
        path=base+pin[short]+'/'+path
    nodes.append(dict(id='advance-'+key,title=title,statement=statement,source=path,status=status))
def e(a,b,kind,claim):
    edges.append({'from':'advance-'+a,'to':'advance-'+b,'type':kind,'claim':claim})
disc='new/discovery-free/'
fork='new/fork-beal/after/fives26/native/'
joint='new/joint-acquisition-frontier/'
n('gaussian','Gaussian zero-set qualification','The 600 sampled covariances and 40 weak-correlation rays do not certify a uniform lower bound proportional to the squared zero-set residual. The revised statement limits the observation to the search.','3fc619fe','deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md','Changed text and plotting code read')
n('bank','Two fives on all inputs','A 4,454-product circuit gives 4,488 nonconstant tensor outputs on all 2^40 assignments. Its demand rank including the unit is 4,489.','a59b8c44',fork+'README.md','Native and polynomial replay')
n('alias','Calibration counterexample','Replacing one product passes all 1,148,928 calibration answer bits but fails at y938 on the added legal tuple. The difference (w0+w4)w20 is one on 2^38 assignments.','a59b8c44',fork+'alias.py','Native replay, error count by formula')
n('cost','Controller cost correction','The 184-product program first reached 1,019 XORs, then 998, retaining six guarded restorations.','31a5ae83',disc+'NEXT.md','8192 calls rechecked per circuit')
n('decoder','Local indicator minimum','On the specified sparse five-pin bank, 13 simultaneous point indicators take exactly 15 binary products with free affine operations. No whole-controller minimum follows.','6e0fa961',disc+'MINIMUM.md','One-helper obstruction and two-helper coverage checked, upper controller replayed')
n('controller','181 products and 997 XORs','This further circuit implements all 8,192 specified 64-bit responses.','33f21f1f',disc+'THIRD.md','Exact independent replay')
n('rank','Rank-based scheduling','The 231 active states admit a prefix indexing rule using 4,096 bytes of coefficient tables. The reported host medians are 18.54 and 19.04 ns per dependent call.','96bd5b4e',disc+'RANK.md','Source report only')
n('repair','Open-interface repair','Keeping the state span and untouched guards, and redoing later products, repairing k deleted sites costs k products. The six fixed partners allow 2^22 shared factors in the specified span.','d9fcbd66',disc+'FREEDOM.md','Proof read, 181-product rank and output checks')
n('gram','Pure record action test','A prescribed normalized finite Gram matrix realizes independently extendible reversible updates exactly when it is PSD, respects all prescribed entries and is invariant with the specified phases on each action domain.','2f45d090',joint+'PRIMITIVE-TO-SUBSTRATE-COMPOSITION-20270102.md','Proof read')
n('panel','Uniform saturation','The multiplicities of all nonzero binary linear comparison probes follow by Fourier inversion from the disagreement counts. The saturated rank-eight counts are 128, the charge-restricted counts are 56 and 64.','e48dee36',joint+'COUNTED-GEOMETRY-SATURATION-20270102.md','Proof read, pinned integer replay')
n('frame','Signs hidden by entropy','On the supplied 120-column panel the two signed overlaps ±1/15 have identical binary equal-weight entropy.','0011d380',joint+'CHARGE-ENTROPY-TIGHT-FRAME-20270102.md','Proof read')
n('corner','Nonfree corners','For each profile orbit, only projective stabilizer irreps occurring on the actual fibre contribute. Multiply degrees by orbit length and leave multiplicities unchanged.','f2e13bba',joint+'NONFREE-SIGNED-ORBIT-20270102.md','Proof read')
n('lift','Minimal signed lift','The 32 jointly fixed grades need internal dimension two. The full source minimum is 152 and the exact compressed minimum is 12 under sharp spectral tests.','44182ec6',joint+'MINIMAL-NATIVE-SIGN-LIFT-20270102.md','Native closure, source and independent matrix replays')
n('cover','Nonaligned supports','At zero commutator with every binary hyperplane as a stabilizer and selectable signs, the fixed-profile cost equals the smallest binary difference cover. At rank four this is six.','c1f79b00',joint+'STABILIZER-SIGN-DIFFERENCE-COVER-20270102.md','Proof read and rank-four check')
n('handoff','Master incoming','The supplied grade hit is insufficient to specify a signed implementation. Test the 120-grade bank separately from the six-phase and free compass banks.','29f0a9f1','new/master-unification/incoming/20270102-cross-lane-composition.md','Handoff read')
n('event','Monitored stabilizers','Per grade orbit with stabilizer L, minimize raw basis size by choosing the largest isotropic K inside L avoiding monitored nonradical involutions. Real signs additionally require square +1 on K.',None,'SILENCE.md','Written proof here')
n('minima','Self-recording signed actions','On the same grade bank, permanently recording signed basis changes raises the raw minimum to 216 with complex phases or 280 with real signs, with sharp memory 16. Recording every multiplier is impossible.',None,'SILENCE.md','Written proof and exact controls')
e('bank','alias','counterexample','A complete cross-site calibration leaves the within-class predictor untested.')
e('cost','decoder','construction','Reopen the 18-product subcircuit while fixing its required indicators.')
e('decoder','controller','construction','Replace the local decoder and resynthesize the linear gates.')
e('controller','rank','resource','Partial evaluation uses new tables and machine costs.')
e('controller','repair','construction','Recover the guard kernel on this prefix before rewriting.')
e('gram','event','shared lemma','Orthogonal escaping tags kill a required edge coherence.')
e('panel','frame','implication','Normalize signed row products and evaluate the two counts.')
e('panel','lift','construction','Use the same refinement to select admitted grades.')
e('corner','lift','instantiation','Count the irreps actually present over the eight profiles.')
e('corner','cover','implication','Induce the permitted central characters on each orbit.')
e('handoff','event','construction','Specify exactly which changes become permanent events.')
e('lift','minima','counterexample','The unchanged 152-state representation fails when signed changes are recorded.')
e('event','minima','instantiation','Intersect the two generator exclusions with each of 70 actual stabilizers.')
e('cover','event','unresolved','Character selection alone does not ensure that each chosen branch has an admissible event record.')
e('repair','event','unresolved','A Boolean interface rewrite preserves no spectral contract by itself.')
e('alias','minima','unresolved','Can any strict subset of the native calibration bank certify all orbit tests given the prescribed internal controls?')
e('frame','minima','unresolved','Scalar entropy of the panel cannot supply a protected physical action.')
assert len({row['id'] for row in nodes})==len(nodes)
write('graph.json',dict(nodes=nodes,edges=edges))
print(len(nodes),'nodes and',len(edges),'edges')
