"""tracker #235: add a note_2026_11_14 field after the summary of claim-map rows h1 and cylinder-candidate, and the same
note as a dated paragraph in theory/proofs/CLAIM-MAP.md. Every other byte of both files is left alone."""
import json, sys
from pathlib import Path
root = Path(sys.argv[1])
H1 = ("History (2026-11-14, agent-written; alpha-trion for the head session b7231f99, tracker #235): the summary above "
      "is kept as written, and it is not the words this row binds; the row's statement is the approved line “no rule on "
      "whether the gap reaches zero. H1 (hypothesis): \"the surface is an asymptotic limit.\"”, which is untouched. "
      "The hull and the shadow it names are drawing rules Will took out of the theory with W-085 to W-087 (TC-032): "
      "\"no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact\" (W-086). They "
      "are no longer candidates of any kind (CLAIM-MAP.md's \"those candidate rules\" is of its date). The interior in "
      "these equivalences is the one built on the angle test from A, which Will ended: \"the angle test from A has no "
      "meaning. it does not belong in the theory.\" (W-091; ROOTS.json lists Interior as history in part). "
      "H1_SurfaceAsymptoticLimit (Core) is untouched by both. H1_iff_interior_hull, H1_iff_interior_shadow and "
      "H1_interior_of_H1 stay as mathematics.")
CYL = ("History (2026-11-14, agent-written; alpha-trion for the head session b7231f99, tracker #235): the summary above "
       "is kept as written, as TC-037 recorded, and it is not the words this row binds; the row's statement is the "
       "approved line \"any normalization formula, compatibility formula or drawing rule for the state space (§12);\", "
       "which is untouched. Will ended the cylinder: \"No cylinder. No need for it\" (W-092). The cylinder is no longer "
       "part of the model, and \"a bounded candidate\" no longer describes its standing. cylinderNorm, built on it, was "
       "never adopted; ROOTS.json lists cylinder, volume_cylinder, volume_room, cylinderNorm, cylinderNorm_props, "
       "residualVolume_le_room and change_within_room as history kept as mathematics (Residual: \"Its cylinder "
       "normalisation is history\"). The declarations stand as mathematics.")
p = root / 'theory/proofs/claim-map.json'
raw = p.read_text(encoding='utf-8')
before = json.loads(raw)
out, cur = [], None
for ln in raw.split('\n'):
    out.append(ln)
    s = ln.strip()
    if s.startswith('"id": '):
        cur = json.loads('{' + s.rstrip(',') + '}')['id']
    if s.startswith('"summary": ') and cur in ('h1', 'cylinder-candidate'):
        ind = ln[:len(ln) - len(ln.lstrip())]
        out.append(ind + '"note_2026_11_14": ' + json.dumps(H1 if cur == 'h1' else CYL, ensure_ascii=False) + ',')
new = '\n'.join(out)
after = json.loads(new)
for a, b in zip(before['claims'], after['claims']):
    assert all(a[k] == b[k] for k in a), a['id']
    if set(b) - set(a):
        print('added to', a['id'], sorted(set(b) - set(a)))
assert {k: v for k, v in before.items() if k != 'claims'} == {k: v for k, v in after.items() if k != 'claims'}
p.write_text(new, encoding='utf-8')
m = root / 'theory/proofs/CLAIM-MAP.md'
t = m.read_text(encoding='utf-8')
def put(section, note):
    global t
    start = t.index(f"\n## {section}\n")
    decl = t.index("\nDeclarations:", start)
    assert decl < t.index("\n## ", start + 5), section
    md = note.replace("History (2026-11-14, agent-written; alpha-trion for the head session b7231f99, tracker #235):",
                      "*History (2026-11-14, agent-written; alpha-trion for the head session `b7231f99`, tracker #235):*", 1)
    t = t[:decl] + "\n" + md + "\n" + t[decl:]
put("h1", H1)
put("cylinder-candidate", CYL)
m.write_text(t, encoding='utf-8')
print('ok')
