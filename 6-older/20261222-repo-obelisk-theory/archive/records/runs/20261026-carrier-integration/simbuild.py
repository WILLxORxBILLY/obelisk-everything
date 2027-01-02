# tracker #38. Read-only simulation of `claims_register.py build`: calls build(root, previous)
# and prints what it would change. Writes nothing. Usage: python3 -I simbuild.py <worktree root>
import sys, json
from pathlib import Path
sys.path.insert(0, sys.argv[1] + '/.github/scripts')
import claims_register as cr
root = Path(sys.argv[1]).resolve()
prev = cr.load_register(root)
rows, errs = cr.build(root, prev)
byid = {r['id']: r for r in rows}; pid = {r['id']: r for r in prev}
print('rows built', len(rows), 'on file', len(prev))
diff = [i for i in byid if json.dumps(byid[i], sort_keys=True) != json.dumps(pid.get(i), sort_keys=True)]
print('rows differing', len(diff))
for i in ['CL-012', 'CL-035', 'CL-166', 'exterior-links']:
    b = byid.get(i)
    print(i, b and b['status'], '|', b and b['statement'][-70:], '| revised_from' if b and 'revised_from' in b else '', '| tc_applied' if b and 'tc_applied' in b else '')
for r in rows:
    if r['id'] in pid: continue
    s = r.get('statement', '')
    if 'smallest unit' in s or 'hull, shadow and reach' in s or 'hull and shadow rules remain' in s:
        print('NEW', r['id'], r['status'], r.get('approval', {}).get('key'), '|', s[:110])
tcn = [i for i in pid if 'tc_note' in pid[i]]
lost = [i for i in tcn if i in byid and 'tc_note' not in byid[i]]
print('tc_notes on file', len(tcn), 'lost', len(lost), lost)
