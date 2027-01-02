# tracker #103: applies the research-contract refresh for TC-026 (tracker #101) and TC-027 (tracker #102), applied
# together, to .github/scripts/research_contract.current-edition.json, in the form of tracker #83's
# records/runs/20261027-contract-refresh-tc025/apply_tc025_refresh.py. Appends one bindsTheoryText block,
# tc026tc027Refresh, after tc025Refresh (the checker reads the newest block in key order), and re-pins checkedDocuments
# in place with one pin-history entry naming both trackers. Values: compute_theory_values.mjs (outputs/16) and
# records/runs/20261027-contract-refresh-2/compute_pin.py at 15cfd07 (outputs/17). Refuses to run twice or on a contract
# whose values differ from the ones it expects to replace. Serialisation reproduces the committed file byte for byte.
import json, sys
path = sys.argv[1]
text = open(path, encoding='utf-8').read()
d = json.loads(text)
assert json.dumps(d, indent=2, ensure_ascii=False) + '\n' == text, 'round trip is not byte-identical'
assert 'tc026tc027Refresh' not in d and list(d)[-1] == 'tc025Refresh'
S1, S3, S5 = '1. What the model represents', '3. Content, expression, state, and observation', '5. Activation: L2'
OLD = {S1: '683c70479ec788ab74688eae4877b48d783371df3a978fa6a8ab28909ce7dbcf',
       S3: '889b82ecc3f5779806038db97ebc43b375d54e6e6b9eb12e742485b768d5f562',
       S5: '630bdc53217ad015980dddbd6679de8f59ebfc6a1eef5ce4d9a2e5e18bb25c24'}
NEW = {S1: '6f8405e1f26ef10c6ae41f2605b9b0ff3adf6b640efadcbedd5da32ca1488010',
       S3: '8a500df2be9e7cc44b7204b75f7421b6a3909e80739f6d56697987b9bf7a1e5c',
       S5: '8d5bfac89d6a760ab52969501b47c9bff604ee30996a4fa724cc91826d89b182'}
assert d['tc020CarrierRefresh']['sections'][S1] == OLD[S1]
assert d['tc023Refresh']['sections'][S3] == OLD[S3]
assert d['tc020CarrierRefresh']['sections'][S5] == OLD[S5]
for k in (S1, S3, S5):
    assert all(k not in (d[b].get('sections') or {}) for b in ('tc022CarrierRefresh', 'tc025Refresh')), k
assert S3 not in d['tc022CarrierRefresh'].get('sections', {})
assert d['tc025Refresh']['theorySha256']['successor'] == '4ae95d90ec6fbe54fdd61deb17bd53d5092fe02d378923f7b41ab3244cf744c4'
math = d['tc025Refresh']['theoryMath']['successor']
assert math == {'count': 164, 'sha256': '4476eb858cd22c73948cbc1a8b62721916567772406842c7cc1d75807f3ac03e'}
c = d['checkedDocuments']
assert (c['count'], c['sha256'], c['byTopFolder']['theory']) == (112, 'b6d1f40886558a16501e2a06462661b046720963f4afc7857a8c9e727696d1c9', 89)

c['atCommit'] = '15cfd07bc6efac5ff569a27b1d5a7ca52a90d9e6'
c['count'] = 114
c['sha256'] = '59151b417683026cd0bddd95753c92ab03d9996eeb58a77cf4cccb13b9b5f92a'
c['byTopFolder']['theory'] = 91
old_head = 'At atCommit the checker also renders and link-checks 285 run-folder Markdown files (397 checked in all);'
new_head = 'At atCommit the checker also renders and link-checks 390 run-folder Markdown files (504 checked in all);'
old_tail = 'so the theory values are in tc025Refresh. Each added path'
new_tail = ('so the theory values are in tc025Refresh; 114 at 15cfd07 (tracker #103, for TC-026 / #101 and TC-027 / #102, '
            'applied together), adding theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md (710f0c0) and '
            'theory/changes/TC-027-l2-stays-given-from-outside.md (0d322ec); THEORY.md changed with their application, so '
            'the theory values are in tc026tc027Refresh. Each added path')
assert c['note'].count(old_head) == 1 and c['note'].count(old_tail) == 1
c['note'] = c['note'].replace(old_head, new_head).replace(old_tail, new_tail)

d['tc026tc027Refresh'] = {
  'bindsTheoryText': True,
  'authority': ("head session, tracker #103 (applying TC-026, tracker #101, Will's W-054 \"3\", and TC-027, tracker #102, "
                "Will's W-055 \"Keep it given from outside\", in one step; the head's judgement), 2026-10-29: refresh "
                "after the dated notes on THEORY.md lines 20, 59, 148 and 164; no theory text changed by this block, and "
                "it adopts nothing"),
  'record': 'records/runs/20261029-apply-tc026-027/RESULTS.md',
  'change': ('theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md; '
             'theory/changes/TC-027-l2-stays-given-from-outside.md'),
  'sourceCommit': '15cfd07bc6efac5ff569a27b1d5a7ca52a90d9e6',
  'theorySha256': {
    'predecessor': '4ae95d90ec6fbe54fdd61deb17bd53d5092fe02d378923f7b41ab3244cf744c4',
    'successor': 'e81a2db34eb87881606cc27a7f34c8e71b5a05b4347417f4e717e21d03946b41',
  },
  'predecessorSections': dict(OLD),
  'sections': dict(NEW),
  'theoryMath': {'predecessor': dict(math), 'successor': dict(math)},
  'scope': ("Hashes only. Three section digests, keyed by the frozen research_contract.json headings (current headings "
            "'1. What the model represents', '3. Cells, state, and observation' via tc020CarrierRefresh.headings, and "
            "'5. Activation: L2'), and the whole-file sha256: TC-026 appended dated notes to THEORY.md lines 20 (§1), 59 "
            "(§3) and 164 (§5), and TC-027 to lines 20 (§1) and 148 (§5). No formula was written, so the theory math is "
            "unchanged (164 tokens, the same list in the same order; theoryMath repeats tc025Refresh's value and moves "
            "nothing). No heading, required phrase, bibliography or other section changes. sourceCommit is the commit "
            "the edits were applied on; the edits themselves are in the head's commit that carries this block. "
            "check_research.mjs reads it as the newest block (last in this file's key order) for these three digests and "
            "the whole-file hash; theorySha256.successor is enforced and the predecessor fields are documentary."),
}
open(path, 'w', encoding='utf-8').write(json.dumps(d, indent=2, ensure_ascii=False) + '\n')
print('written', path)
