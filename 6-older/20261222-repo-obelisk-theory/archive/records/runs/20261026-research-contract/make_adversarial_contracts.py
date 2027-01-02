# tracker #37: writes the three adversarial current-edition contracts used as negative controls (review finding 2;
# recheck finding A for the third).
# Usage: python3 -I make_adversarial_contracts.py <repo root>   (reads the working-tree contract; writes next to this file)
import json, pathlib, sys
root = pathlib.Path(sys.argv[1]); here = pathlib.Path(__file__).parent
base = json.loads((root / '.github/scripts/research_contract.current-edition.json').read_text())
frozen = json.loads((root / '.github/scripts/research_contract.json').read_text())
# (a) an empty replacement silences a required phrase (run with that phrase deleted from the companion)
a = json.loads(json.dumps(base)); a['tc020CarrierRefresh']['requiredConcepts']['replacements']['1. **Constraints organize.**'] = ''
(here / 'adversarial-empty-replacement.json').write_text(json.dumps(a, indent=2, ensure_ascii=False) + '\n')
# (b) heading aliasing: section 9 is mapped onto section 2, with section 2's digest
b = json.loads(json.dumps(base)); r = b['tc020CarrierRefresh']
r['headings']['9. Work and governing dynamics'] = '2. The local reference'
r['sections']['9. Work and governing dynamics'] = frozen['theorySections']['2. The local reference']
(here / 'adversarial-heading-alias.json').write_text(json.dumps(b, indent=2, ensure_ascii=False) + '\n')
# (c) unpinned alias: section 9 is mapped onto the existing, unfrozen "Research connections" section, with that
#     section's digest (computed from THEORY.md in the working tree as checkCoverage does); section 9's own text is
#     then free to change (the simulation rewrites one prose sentence of it)
ns = {'__name__': 'adv'}; sys.argv = ['x', str(root)]
exec((here / 'simulate_research_check.py').read_text().split('# ---- inputs')[0], ns)
theory = (root / 'theory/THEORY.md').read_text(encoding='utf-8')
sections = {m.group(1): ns['js_trim'](m.group(0)) for m in ns['jsre'](r'^## (.+)\n[\s\S]*?(?=^## |\Z)', ns['re'].M).finditer(theory)}
c = json.loads(json.dumps(base)); r = c['tc020CarrierRefresh']
r['headings']['9. Work and governing dynamics'] = 'Research connections'
r['sections']['9. Work and governing dynamics'] = ns['h'](sections['Research connections'])
(here / 'adversarial-unpinned-alias.json').write_text(json.dumps(c, indent=2, ensure_ascii=False) + '\n')
print('wrote adversarial-empty-replacement.json, adversarial-heading-alias.json, adversarial-unpinned-alias.json')
