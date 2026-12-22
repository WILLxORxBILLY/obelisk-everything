# tracker #83: applies the TC-025 (tracker #80) refresh to .github/scripts/research_contract.current-edition.json.
# Appends one bindsTheoryText block, tc025Refresh, after tc023Refresh (the checker reads the newest block in key order),
# and re-pins checkedDocuments in place (the pin is read only from there; see records/runs/20261027-contract-refresh-2/
# RESULTS.md, departure A). The values were computed by compute_tc025_values.mjs (outputs/03) and
# records/runs/20261027-contract-refresh-2/compute_pin.py (outputs/04); this script only writes them, and refuses to run
# twice or on a contract whose values differ from the ones it expects to replace.
# The serialisation (indent 2, ensure_ascii False, trailing newline) reproduces the committed file byte for byte.
import json, sys
path = sys.argv[1]
text = open(path, encoding='utf-8').read()
d = json.loads(text)
assert json.dumps(d, indent=2, ensure_ascii=False) + '\n' == text, 'round trip is not byte-identical'
assert 'tc025Refresh' not in d and list(d)[-1] == 'tc023Refresh'
assert d['tc023Refresh']['theorySha256']['successor'] == '9f8f964ff57026aaf0999012d0b47dd2dcffc3db0dbab38a25a98159b7aa652e'
assert d['tc022CarrierRefresh']['sections']['8. The interior accounted for by expressions'] == \
    '84e693facebd179d4d217168c09c24093f7a7616b40635e27fa3743cdf93c88f'
math = d['tc023Refresh']['theoryMath']['successor']
assert math == {'count': 164, 'sha256': '4476eb858cd22c73948cbc1a8b62721916567772406842c7cc1d75807f3ac03e'}
c = d['checkedDocuments']
assert (c['count'], c['sha256'], c['byTopFolder']['theory']) == (111, '7bb73aee12abc42b97e5a2a5c210bcc92e3bf3a48af8fbae8c833c8fd0781aa7', 88)

AT = '0a7d9fec3e41764685a2ed8d1cfe3d4d9ec2a4d6'
c['atCommit'] = AT
c['count'] = 112
c['sha256'] = 'b6d1f40886558a16501e2a06462661b046720963f4afc7857a8c9e727696d1c9'
c['byTopFolder']['theory'] = 89
old_head = 'At atCommit the checker also renders and link-checks 202 run-folder Markdown files (313 checked in all);'
new_head = 'At atCommit the checker also renders and link-checks 285 run-folder Markdown files (397 checked in all);'
old_tail = 'THEORY.md unchanged, so no theory block. Each added path'
new_tail = ('THEORY.md unchanged, so no theory block; 112 at 0a7d9fe (tracker #83, for TC-025 / #80), adding '
            'theory/changes/TC-025-the-four-drawings-stay-in-play.md (7bd9dfc); THEORY.md changed there too, so the '
            'theory values are in tc025Refresh. Each added path')
assert c['note'].count(old_head) == 1 and c['note'].count(old_tail) == 1
c['note'] = c['note'].replace(old_head, new_head).replace(old_tail, new_tail)

d['tc025Refresh'] = {
  'bindsTheoryText': True,
  'authority': ("head session, tracker #80 (contract refresh recorded under tracker #83), 2026-10-27: refresh after "
                "7bd9dfc (TC-025, Will's W-040 'The four': THEORY.md line 316 dated note on which drawings stay in "
                "play); no theory text changed by this block, and it adopts nothing"),
  'record': 'records/runs/20261027-contract-refresh-tc025/RESULTS.md',
  'change': 'theory/changes/TC-025-the-four-drawings-stay-in-play.md',
  'sourceCommit': '7bd9dfc3375642458defacc2f6909d119d453c32',
  'theorySha256': {
    'predecessor': '9f8f964ff57026aaf0999012d0b47dd2dcffc3db0dbab38a25a98159b7aa652e',
    'successor': '4ae95d90ec6fbe54fdd61deb17bd53d5092fe02d378923f7b41ab3244cf744c4',
  },
  'predecessorSections': {
    '8. The interior accounted for by expressions': '84e693facebd179d4d217168c09c24093f7a7616b40635e27fa3743cdf93c88f',
  },
  'sections': {
    '8. The interior accounted for by expressions': '74509552789dfcae88b59b259a7b1b52879efcf0dbf63d6f89ff092ba1754c67',
  },
  'theoryMath': {
    'predecessor': dict(math),
    'successor': dict(math),
  },
  'scope': ("Hashes only. One section digest, keyed by the frozen research_contract.json heading (looked up under "
            "tc020CarrierRefresh.headings, current heading '8. The interior accounted for by cells'), and the "
            "whole-file sha256: TC-025 appended one dated note to the paragraph on THEORY.md line 316 and wrote no "
            "formula, so the theory math is unchanged (164 tokens, the same list in the same order; theoryMath "
            "repeats tc023Refresh's value and moves nothing). No heading, required phrase, bibliography or other "
            "section changes. check_research.mjs reads it as the newest block (last in this file's key order) for "
            "section 8's digest and the whole-file hash; theorySha256.successor is enforced and the predecessor "
            "fields are documentary."),
}
open(path, 'w', encoding='utf-8').write(json.dumps(d, indent=2, ensure_ascii=False) + '\n')
print('written', path)
