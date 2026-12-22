# tracker #103: writes the register notes that TC-026 (tracker #101) and TC-027 (tracker #102) propose, by hand, in
# theory/CLAIMS.jsonl. Only note fields change (tc_applied; its addendum/addenda); no statement, status, approval, key or
# other field is touched, and claims_register.py build is not run. Only the five edited lines are re-serialised; each of
# them round-trips byte for byte before the edit (json.dumps, ensure_ascii False), every other line is left as bytes.
# Form follows TC-025's precedent (CL-035, CL-203): an `addendum` object inside the existing tc_applied. CL-045 carries
# two addenda, so it gets `addenda: [TC-026's, TC-027's]` (the head's brief). CL-194 had no tc_applied, so it gets one.
# Usage: python3 apply_register_notes.py <worktree root>
import json, sys
from pathlib import Path

path = Path(sys.argv[1]) / 'theory/CLAIMS.jsonl'
lines = path.read_text(encoding='utf-8').split('\n')
DATE = '2026-10-29'


def note(tc, tracker, approval, effect, text):
    return {'date': DATE, 'tc': tc, 'tracker': tracker, 'authority': {'tc': tc, 'approvals': [approval]},
            'effect': effect, 'text': text}


T26 = lambda effect, text: note('TC-026', '#101', 'W-054', effect, text)
T27 = lambda effect, text: note('TC-027', '#102', 'W-055', effect, text)

plan = {
    'CL-012': ('addendum', T26('annotation only: D4 answered; statement unchanged',
        'W-054 (Will, 2026-10-29, "3") answers D4: an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell. The statement is S48\'s words and stays approved. What one agent containing another means, now that an agent is not a set of cells, is not yet said.')),
    'CL-044': ('addendum', T27('annotation only: D5 answered in the supplied sense; statement unchanged and confirmed',
        'TC-024\'s note recorded that CURRENT-POSITION line 120 carried TC-020\'s open question (D5, Will: "Unsure") and that S44 stood until Will ruled. W-055 (Will, 2026-10-29, "Keep it given from outside") rules it: the theory receives L2 as one value per window, or missing, and never computes it, from cells, agents or anything else. Line 120 gains TC-027\'s answered note; line 154 is unchanged. Status and statement unchanged.')),
    'CL-045': ('addenda', [
        T26('annotation only: the agent\'s referent is answered; statement unchanged',
            'CURRENT-POSITION line 122\'s note \'(The agent\'s referent is open after TC-020, D4.)\' gains TC-026\'s answered note; line 247 is unchanged. W-054 ("3") answers D4. The second clause is unchanged and agrees with W-055 ("Keep it given from outside").'),
        T27('annotation only: second clause confirmed; statement unchanged',
            'W-055 ("Keep it given from outside") confirms S48\'s second clause and says an application may measure or break activation down as it declares. No carrier line of this row is edited by TC-027.')]),
    'CL-193': ('addendum', T26('annotation only; statement unchanged',
        'TC-023\'s note left the sentences about agents unread because D4 was open. W-054 ("3") answers it: an agent is not a cell, so it is never part of a configuration, and whether agents persist across moments stays empirical (S47).')),
    'CL-194': ('tc_applied', T26('referent restored; statement unchanged',
        'The TC-020 note \'referent lost; pending D4\' is answered by W-054 (Will, 2026-10-29, "3"): an agent is whatever moves cells toward a target pattern (its reference configuration) and back to it when disturbed; it is not itself a cell, not one cell and not a cluster of cells. The statement keeps W-008\'s and S54\'s words; it reads with cells in place of content and expression as the things worked on. The reading put to Will does not mention the clause \'to some varying degree, that content is expressed\'; whether it has a cell counterpart is not yet said.')),
}

done = set()
for i, line in enumerate(lines):
    if not line:
        continue
    row = json.loads(line)
    rid = row.get('id')
    if rid not in plan:
        continue
    assert json.dumps(row, ensure_ascii=False) == line, f'{rid}: line does not round-trip'
    before = {k: v for k, v in row.items() if k != 'tc_applied'}
    kind, value = plan[rid]
    if kind == 'tc_applied':
        assert 'tc_applied' not in row, rid
        row['tc_applied'] = value
    else:
        ta = row['tc_applied']
        assert 'addendum' not in ta and 'addenda' not in ta, f'{rid}: already has an addendum'
        ta[kind] = value
    assert {k: v for k, v in row.items() if k != 'tc_applied'} == before, rid
    lines[i] = json.dumps(row, ensure_ascii=False)
    done.add(rid)
assert done == set(plan), set(plan) - done
path.write_text('\n'.join(lines), encoding='utf-8')
print('written', path, 'rows', sorted(done))
