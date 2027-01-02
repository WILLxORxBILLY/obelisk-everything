"""Generate a prospective physical instruction manifest. No backend or job submission."""
import hashlib,json,sys
from pathlib import Path
plan=Path('../hz256/plan.json')
p=json.loads(plan.read_text())
link={
 'status':'unexecuted logical compilation, requires a physical device binding and an independent evidence channel',
 'source_plan_sha256':hashlib.sha256(plan.read_bytes()).hexdigest(),
 'device':None,
 'link_state':'two independent heralded Phi+ pairs on (a,b) and (aa,bb), prepared before each shot',
 'rotation':'R(P,angle) = exp(-i angle P/2), angle in radians',
 'data':'A owns q0,q2. B owns q1,q3. q2,q3 are idle measured spectators.',
 'A':['reset q0 q2','R(Y[q0]X[a],pi/4)','measure Z[a] -> u','controlled-Y(aa,q0)','measure X[aa] -> w'],
 'B':['reset q1 q3','controlled-X(b,q1)','measure X[b] -> v','if v == 1 then R(X[q1]X[bb],pi/2) else wait matched duration','measure Z[bb] -> t'],
 'analysis':{'X':['barrier local','Ry(-pi/2) on local active data','barrier local','measure both local data and spectator in Z'],
             'Z':['barrier local','measure both local data and spectator in Z']},
 'record':'unique shot and pair IDs, local clocks, branch uvwt, raw c3c2c1c0. Preserve every record.',
 'decode':'c0 XOR= t XOR (v AND w). In Z only, c1 XOR= u XOR (v AND w).',
 'execution':'physical only, no fallback. One fixed calibrated layout. Abort on missing record or lost trial. No postselection.',
 'batches':[dict(index=e['index'],basis=e['basis'],source_sha256=e['sha256'],shots=p['shots_per_batch']) for e in p['inputs']]
}
assert sum(e['shots'] for e in link['batches'])==2048
Path(sys.argv[1],'dispatch.json').write_text(json.dumps(link,indent=2)+'\n')
