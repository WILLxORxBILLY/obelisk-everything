# tracker #103: applies TC-026's and TC-027's proposed notes to theory/formalization/ONTOLOGY.json, TC-026 first on
# shared fields. Checks byte-identical round trip (indent 2, non-ASCII kept, trailing newline), the old text each note
# follows, and refuses to run twice.
# Usage: python3 apply_ontology.py <worktree root>
import json, sys
from pathlib import Path

path = Path(sys.argv[1]) / 'theory/formalization/ONTOLOGY.json'
text = path.read_text(encoding='utf-8')
d = json.loads(text)
assert json.dumps(d, indent=2, ensure_ascii=False) + '\n' == text, 'round trip is not byte-identical'


def find(obj_id):
    hits = []
    def walk(o):
        if isinstance(o, dict):
            if o.get('id') == obj_id:
                hits.append(o)
            for v in o.values():
                walk(v)
        elif isinstance(o, list):
            for v in o:
                walk(v)
    walk(d)
    assert len(hits) == 1, (obj_id, len(hits))
    return hits[0]


def append(obj, field, must_end, note):
    assert obj[field].endswith(must_end), (obj.get('id'), field, obj[field][-80:])
    assert note.strip() not in obj[field], 'already applied'
    obj[field] += note


def add(obj, field, value, after_key='basis'):
    assert field not in obj, (obj.get('id'), field)
    assert list(obj)[-1] == after_key, (obj.get('id'), list(obj))
    obj[field] = value


agent = find('Agent')
append(agent, 'referent_note', 'D15: "i don\'t know these things.").',
       ' TC-026 (2026-10-29, W-054, "3"): answered: an agent is whatever moves cells toward a target pattern and back to it when disturbed; not itself a cell, not one cell, not a cluster of cells.')

scope = d['cell_rulings_2026_10_22']
append(scope, 'scope', 'Open: D2, D4, D5, D6, D8, D11, D12, D13, D14, D15.',
       ' TC-026 (2026-10-29, W-054): D4 and D15 answered.')
append(scope, 'scope', 'D4 and D15 answered.',
       ' TC-027 (2026-10-29, W-055): D5 answered; I24\'s received L2 stands as ruled.')

for obj_id, end in (('mayDisaggregate', 'whether L2 may be computed from cells is open (D5, "Unsure").'),
                    ('I24', 'The agent\'s referent is open (D4).')):
    o = find(obj_id)
    append(o, 'status_note', end,
           ' TC-026 (W-054): the agent\'s referent is answered; L2 is still never computed from agents in the theory.')
    append(o, 'status_note', 'L2 is still never computed from agents in the theory.',
           ' TC-027 (W-055): D5 answered; the theory never computes L2, from cells, agents or anything else; an application may break activation down as it declares.')

add(find('clusterOf'), 'status_note',
    'TC-026 (W-054): an agent is not a cluster of cells. This edge encodes the old unit and does not carry over to cells; whether an agent has a definite set of cells it moves (and so this edge\'s 1..*) waits on Will\'s answer.')
add(find('recognizedBy'), 'status_note',
    'TC-026 (W-054): this edge encodes the old unit (recognition through expressions) and does not carry over to cells; how an agent would be recognized among cells is not decided, and no detector is supplied.')
add(find('nestedIn'), 'status_note',
    'TC-026 (W-054): Will\'s words stand; what containment means for agents that are not sets of cells is not yet said.')

l2 = find('L2')
append(l2, 'status_note', 'received per window stands (D5 open: "Unsure").',
       ' TC-027 (2026-10-29, W-055, "Keep it given from outside"): D5 answered; received per window stands as ruled.')

path.write_text(json.dumps(d, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
print('written', path, '(11 notes: Agent, scope x2, mayDisaggregate x2, I24 x2, clusterOf, recognizedBy, nestedIn, L2)')
