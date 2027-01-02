"""Does tools/check.py notice damage? Copies the atlas data, plants one fault at a time, runs the check on the copy and expects a failure
that names the fault. The undamaged copy runs all parts of the check, and writes down which files each part reads. For a planted fault only the parts run that
read a changed file, because the others cannot give another result, and the run ends when the check that must notice the fault has failed. Own code, standard library. Exits 1 if any fault goes unnoticed."""
import json, os, random, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
H = os.path.dirname(os.path.abspath(__file__))


def edit(name, f):
    def g(d):
        p = os.path.join(d, 'data', name)
        t = open(p, encoding='utf8').read()
        i = t.index('=', t.index('window.ATLAS||{};')) + 1
        o = json.loads(t[i:].rstrip().rstrip(';'))
        f(o)
        open(p, 'w', encoding='utf8').write(t[:i] + json.dumps(o, ensure_ascii=False) + ';\n')
    return g


def text(name, a, b):
    def g(d):
        p = os.path.join(d, name)
        t = open(p, encoding='utf8').read()
        assert a in t, a
        open(p, 'w', encoding='utf8').write(t.replace(a, b, 1))
    return g


def picture(name, other):
    def g(d):
        p = os.path.join(d, 'stills', name)
        os.remove(p)
        os.symlink(os.path.join(ATLAS, 'stills', other), p)
    return g


def node(o, i):
    return next(n for n in o['nodes'] if n['id'] == i)


def raise_role(o):
    n = node(o, 'R2-repl')
    n['recheck'], n['recheck_why'] = 'full', 'not true'


def swap(o, a, b):
    B = o['screen']['boxes']
    B[a], B[b] = B[b], B[a]


def misstep(o):
    n = o['exhibits']['cover']['next']
    n[5][0], n[6][0] = n[6][0], n[5][0]


def change_places(o):
    """two quotes of unlike height, both in the sample that tools/check.py counts again"""
    c = o['cells']
    at = {c[k]: k for k in range(3, len(c), 4) if c[k] >= 0}
    some = random.Random(11).sample(range(len(at)), 240)
    a, b = some[0], next(i for i in some if abs(c[at[i] - 1] - c[at[some[0]] - 1]) > 500)
    c[at[a]], c[at[b]] = b, a


FAULTS = [
    ('a claim is missing', edit('claims.js', lambda o: o['nodes'].pop()), 'nodes in dag.json'),
    ('a relation changes its kind', edit('claims.js', lambda o: o['edges'][3].update(kind='rests')), 'edge is kept'),
    ('a supplied premise is shown as derived', edit('claims.js', lambda o: node(o, 'S-lift').update(status='derived')), 'per obligation and role'),
    ('a reported claim is shown as rechecked', edit('claims.js', raise_role), 'rechecked only where'),
    ('a partial recheck is shown as full', edit('claims.js', lambda o: node(o, 'P1-read').update(recheck='full')), 'calls partial'),
    ('an old wording is dropped from the history', edit('claims.js', lambda o: o['history']['nodes']['D-indep'].pop(0)), 'every change to a claim is shown'),
    ('a removed relation is hidden', edit('claims.js', lambda o: o['history']['edges'].pop('S-prog>O1-happen')), 'redrawn or removed is shown'),
    ('a quote is altered', edit('records.js', lambda o: o[700].update(claim=o[700]['claim'] + ' indeed')), 'every record is kept'),
    ('a record is dropped', edit('records.js', lambda o: o.pop(5)), 'records per reader'),
    ('a cited quote is altered', edit('claims.js', lambda o: o['records']['R18-01'].update(claim='Something else.')), 'same text as in the reader files'),
    ('the atlas is older than its source', edit('meta.js', lambda o: o['sources'][0].update(sha256='0' * 64)), 'checksums the atlas was built from'),
    ('a card covers another card', edit('claims-layout.js', lambda o: o['screen']['boxes'].update({'S-lift': o['screen']['boxes']['S-acc']})), 'no two cards overlap'),
    ('a wire ends at the wrong claim', edit('claims-layout.js', lambda o: o['screen']['paths'][0].__setitem__(-1, [0, 0])), 'every wire starts'),
    ('a claim stands in the wrong column', edit('claims-layout.js', lambda o: swap(o, 'R5-any', 'O1-happen')), 'stands in the column'),
    ('a claim stands above its support level', edit('claims-layout.js', lambda o: swap(o, 'P1-read', 'R3-force')), 'higher means a higher storey'),
    ('two claims in a box change places', edit('claims-layout.js', lambda o: swap(o, 'S-lift', 'S-acc')), 'reading order is role'),
    ('a decorative colour slips into the style sheet', text('assets/atlas.css', '.chip { display', '.chip { background: #ffe8d0; display'), 'no colour in any style'),
    ('a named colour slips into a page', text('index.html', '.hero { padding', '.hero { color: teal; padding'), 'no colour in any style'),
    ('a role loses its computed colour', text('assets/atlas.css', '--price: #542954', '--price: #2e5a90'), 'holds exactly the colours'),
    ('the key tells another story than the contract', edit('encodings.js', lambda o: o['ties']['kinds']['agrees'].update(quarters=4)), 'contract, word for word'),
    ('a face of the cover changes its sign', edit('algebra.js', lambda o: o['exhibits']['cover']['faces'][3].update(sign=1)), 'once round each'),
    ('one contact of the cover leads to the wrong act', edit('algebra.js', misstep), 'contact steps that agree'),
    ('a hidden sign is claimed at rank two', edit('algebra.js', lambda o: o['exhibits']['cross']['rows'][9].update(first=[8, 'UV', 'VU'])), 'hidden sign exactly at rank one'),
    ('one sign chart gets the wrong group', edit('algebra.js', lambda o: o['exhibits']['charts'].update(cells=o['exhibits']['charts']['cells'][:7812] + 'd' + o['exhibits']['charts']['cells'][7813:])), 'rule of the source gives another answer'),
    ('one way to hold the acts of the real lap gets a sign that it does not have', edit('algebra.js', lambda o: o['exhibits']['lap']['held'][1].update(sign=-1, word=0)), 'what it leaves in each of the five cases'),
    ('a bead of the real lap stands at another place', edit('algebra.js', lambda o: o['exhibits']['lap']['points'][9]['at'].__setitem__(1, 6.0)), 'in the middle of its parents'),
    ('a square of the cube of contacts costs nothing', edit('algebra.js', lambda o: o['exhibits']['apart']['squares'][2][4].update(sign=1)), 'each once, each at -1'),
    ('fewer crossings are claimed than are possible', edit('algebra.js', lambda o: (o['exhibits']['apart']['least'].__setitem__(3, 7), o['exhibits']['apart']['bound'].__setitem__(3, 7))), 'the spectrum allows no fewer'),
    ('a CAD file is older than the geometry', edit('algebra.js', lambda o: o['exhibits']['ring']['groups'][0]['data'][0].__setitem__(0, 1.5)), 'made from the present geometry'),
    ('a condition is dropped from an exhibit', edit('algebra.js', lambda o: o['notes']['ring'].update(conditions=[])), 'names its conditions'),
    ('a record card forgets a place', edit('claims.js', lambda o: o['records']['R44-21']['seen'].pop()), 'cards whose places differ'),
    ('a trial that does not fit is shown as one that does', edit('join.js', lambda o: next(c for c in o['cases'] if c['id'] == 'refusal').update(out='fits')), 'are those of tools/join_notes.json'),
    ('a trial stands at other obligations without a reason', edit('join.js', lambda o: next(c for c in o['cases'] if c['id'] == 'twobits').update(sets=['O1', 'O4'])), 'stands at the obligations that its record names'),
    ('the lower bound of an open problem is given too high', edit('problems.js', lambda o: next(p for p in o if p['id'] == 'upper')['range'].update(low=.2661)), 'the bounds are those of the note'),
    ('a claim without support says nothing about it', edit('claims.js', lambda o: next(n for n in o['nodes'] if n['id'] == 'D-oddring').update(terms=None)), 'names what it assumes in the words of its label'),
    ('a dark colour puts what is not shown in front', edit('encodings.js', lambda o: o['hex']['dark'].update(open='#a8f4ff')), 'a mark that stands out more has more shown'),
    ('a small world is left out', edit('worlds.js', lambda o: o['worlds'].pop(60)), 'by the formula of Burnside'),
    ('a thing of a small world is put at another place', edit('worlds.js', lambda o: o['worlds'][100][3].__setitem__(0, o['worlds'][100][3][0] ^ 1)), 'have the comparisons of the table'),
    ('a world whose shares swing is said to even out', edit('worlds.js', lambda o: o['worlds'][0].__setitem__(4, 'all/equal')), 'from the exact numbers of rounds nine and thirteen'),
    ('a world is said to even out if all pairs act in every round, and it swings', edit('worlds.js', lambda o: next(w for w in o['worlds'] if w[7] == 'all/swing').__setitem__(7, 'all/equal')), 'if all pairs act in every round, from the same rounds'),
    ('a world is missing on the poster', text('plates/worlds.svg', 'data-world="5-', 'data-gone="5-'), 'worlds.svg: every world once'),
    ('a choice of signs takes the minus from a face with four sides', edit('algebra.js', lambda o: o['exhibits']['cover']['signs'][2]['minus'].pop(0)), 'the faces that cost -1'),
    ('one crossing fewer is said to be possible', edit('algebra.js', lambda o: o['exhibits']['cover']['signs'][0].update(least=6)), 'the fewest crossings for each choice'),
    ('two contacts without a common mark are said to lose the half twist', edit('algebra.js', lambda o: o['exhibits']['band']['bands'][2]['flip'][0].__setitem__(1, 1)), 'for all four choices of the signs of the two lifts'),
    ('a result that was computed for a list of cases is shown as proved for all', edit('ledger.js', lambda o: next(r for r in o['results'] if r['id'] == 'only')['range'].__setitem__(0, 'all')), 'a cut through the ball'),
    ('the picture of the verdict hides that the record names no support', edit('verdict.js', lambda o: o['solid'].update(groups=[g for g in o['solid']['groups'] if g['name'] != 'no support is drawn'])), 'a break line under exactly the claims'),
    ('a name on the picture of the verdict stands at another ball', edit('meta.js', lambda o: o['eye'].update({'R5-any': o['eye']['R6-hist'], 'R6-hist': o['eye']['R5-any']})), 'one camera saw all the claims'),
    ('a premise is taken from under a result', edit('ledger.js', lambda o: next(r for r in o['results'] if r['id'] == 'step')['needs'].remove('P2')), 'name other premises than the tower has'),
    ('a premise is given other words than the ledger has', edit('ledger.js', lambda o: o['premises'][3].update(text='No pair has priority')), 'as the two tables of PREMISE-LEDGER.md have them'),
    ('a premise that is withdrawn is shown as one that is only not needed', edit('ledger.js', lambda o: next(p for p in o['premises'] if p['id'] == 'S10').update(state='idle')), 'used, not needed here, or withdrawn'),
    ('a cage is missing on the print sheet of the ledger', text('plates/ledger.svg', 'data-cage="never/S4"', 'data-gone="never/S4"'), 'ledger.svg: cages in the towers'),
    ('a sentence of the deep pass is changed in the join', edit('join.js', lambda o: o['cases'][5].update(words=o['cases'][5]['words'] + ' always')), 'does not stand word for word'),
    ('the face of a twin world tells something else', edit('twins.js', lambda o: o['pairs']['O2']['face']['rows'][2].__setitem__(1, 'a')), 'they are the face on the page'),
    ('an addition is shown as derived', edit('twins.js', lambda o: o['notes']['O4']['adds'][1].update(role='derived')), 'never forced'),
    ('a pile is taller than its share', edit('twins.js', lambda o: next(g for g in o['pairs']['O4']['worlds'][0]['groups'] if g['kind'] == 'slab')['data'][3].__setitem__(4, 40.0)), 'height of each pile'),
    ('the audit is misquoted', edit('twins.js', lambda o: o['pairs']['O1']['sharp'].update(text='O1 is settled.')), 'quoted word for word'),
    ('a run ends at other shares', edit('shares.js', lambda o: o['rounds'][5]['path'].__setitem__(-1, [.25, .25, .25, .25, 100.0])), 'the page holds the computed shares'),
    ('a rule looks better than it is', edit('shares.js', lambda o: o['look']['rows'][2]['part'].__setitem__(5, .1)), '34 of the 36 heights'),
    ('a walk takes acts that are not free', edit('shares.js', lambda o: o['levels']['knot'][6]['path'].__setitem__(4, [.97, .01, .01, .01, 30.0])), 'uses only the free acts'),
    ('an order is shown with a stronger role', edit('shares.js', lambda o: o['notes']['levels'].update(role='derived')), 'role of each order'),
    ('a lane\'s past is cut short', edit('lanes.js', lambda o: o['lanes'][28]['pins'][-1]['known'].__setitem__(40, 12)), 'the past of every pinned commit'),
    ('a reading is dropped from the table', text('data/lanes-reading.tsv', 'af428fa80610\t5d8bbb725099\tfile', '# af428fa80610\t5d8bbb725099\tfile'), 'the past of every pinned commit'),
    ('an agreement is shown as independent', edit('lanes.js', lambda o: o['agree'][3].update(verdict='none')), 'more independent than'),
    ('one comparison hides that a lane had the other', edit('lanes.js', lambda o: o['agree'][0]['tests'][0].update(say='shared')), 'says what the sets say'),
    ('a named file counts although nobody read the place', text('data/lanes-reading.tsv', '59e05119b45d\te8958e292c0d\tfile', '59e05119b45d\t811120fbead3\tfile'), 'was read by hand'),
    ('a badge says more than the verdict of the audit', edit('claims.js', lambda o: o['evidence']['O4'].update(state='full')), 'the badge of each question'),
    ('the verdict is turned round', edit('claims.js', lambda o: o.update(verdict=o['verdict'].replace('none of the four is forced', 'all four are forced'))), 'the verdict is the line of AUDIT.md'),
    ('a label says the opposite of its claim', edit('claims.js', lambda o: node(o, 'R5-any').update(short='Single acts force equal shares')), 'no short label, full claim or role has changed'),
    ('a primitive is misquoted', edit('meta.js', lambda o: o['primitives'][1].update(text='Everything is other to itself')), 'quoted word for word, each from the line'),
    ('another picture stands on the home page', picture('shares-light.webp', 'twins-light.webp'), 'each file is the one that the render script wrote'),
    ('a proof is taken out of RESULTS.md', text('RESULTS.md', '**Proof.** Let $w,w', '**Remark.** Let $w,w'), 'every statement has a proof on the page'),
    ('a work is cited that nobody looked up', text('RESULTS.md', '[LAM77, AS85]', '[LAM77, ABC99]'), 'works cited in the text'),
    ('a Lean file is changed after the log was written', text('lean/Obelisk/Ratio.lean', 'theorem lemma_two', 'theorem  lemma_two'), 'the log was written for the present files'),
    ('a Lean proof has a gap', text('lean/Obelisk/Ratio.lean', '  nlinarith\n\nend Obelisk', '  sorry\n\nend Obelisk'), 'no gap, no axiom of its own'),
    ('a simulated run is changed', text('data/lots.tsv', '\n7\t2 2 1 0 ', '\n7\t2 1 2 0 '), 'by lot'),
    ('a home path slips in', text('index.html', '</body>', '<!-- /' + 'Users/someone/x --></body>'), 'no e-mail address'),
    ('a proof is taken out of GAUSSIAN.md', text('GAUSSIAN.md', '**Proof.** Let $\\mathcal D$ consist', '**Remark.** *Notation.*'), 'every theorem has a proof on the page'),
    ('the second paper hides that no human expert has read it', text('GAUSSIAN.md', 'No human expert has reviewed it.', 'It was reviewed.'), 'the note says who wrote it'),
    ('the second paper hides what is open', text('GAUSSIAN.md', '**More exact upper bounds.**', 'More exact upper bounds.'), 'the note says who wrote it'),
    ('a state of Figure 1 gets other weights', edit('gaussian.js', lambda o: o['picture'][1].__setitem__('p', [[1, 2], [1, 4], [1, 8], [1, 8]])), 'Figure 1: the three states come out the same again'),
    ('a coefficient of the upper bound turns negative', edit('gaussian.js', lambda o: o['chart'][0].__setitem__(4, -1)), 'as many terms as the text says, all positive'),
    ('Lean is said to cover a theorem that it does not', edit('gaussian.js', lambda o: o['lean'].update({'theorem-1': dict(names=['gap_identity'], not_='', files=['Gaussian'])})), 'the note names what is not in Lean'),
    ('a bar of Figure 4 gets another value', text('plates/figure-4.svg', 'data-share="5" data-v="0.6452', 'data-share="5" data-v="0.7452'), 'Figure 4: one bar for each number of parties'),
    ('a claim whose proof is a sketch is shown as proved', edit('papers.js', lambda o: next(c for c in o['claims'] if c['holds'] == 'sketch').update(holds='proved')), 'the page holds the verdicts of the notes'),
    ('a known result is shown as new', edit('papers.js', lambda o: next(c for c in o['claims'] if c['known'] == 'superseded').update(known='new')), 'the page holds the verdicts of the notes'),
    ('the words behind a verdict are altered', edit('papers.js', lambda o: o['claims'][0]['quotes'][0].__setitem__(2, 'This is new in every respect.')), 'every verdict quotes its source word for word'),
    ('two quotes of the landscape change places', edit('islands.js', change_places), 'the height of a column is the likeness'),
    ('the ground between two groups is raised', edit('islands.js', lambda o: [o['cells'].__setitem__(k - 1, 6000) for k in [k for k in range(3, len(o['cells']), 4) if o['cells'][k] < 0][:4000]]), 'at each of 89 levels the land falls into the same groups'),
    ('one lane is said to have had another one that it never read', edit('islands.js', lambda o: o['past'].__setitem__(0, '2' * len(o['past'][0]))), 'who had whom agrees with the order of reading'),
    ('one word in an old passage is changed', edit('corrections.js', lambda o: o['words'].__setitem__(3, o['words'][3] + ' never')), 'every edition of every document is exactly what crosses its layer'),
    ('a passage seems to live one edition longer', edit('corrections.js', lambda o: next(l for D in o['docs'] for l in D['lines'] if l[1] < len(D['editions']) - 1).__setitem__(1, next(l for D in o['docs'] for l in D['lines'] if l[1] < len(D['editions']) - 1)[1] + 1)), 'every edition of every document is exactly what crosses its layer'),
    ('a serious finding is shown as a small one', edit('corrections.js', lambda o: next(f for f in o['findings'] if f['grade'] == 'high').update(grade='low')), 'findings by audit and grade'),
    ('a finding that no text names is shown as named', edit('corrections.js', lambda o: next(f for f in o['findings'] if not f['cites']).update(cites=[[0, 0]])), 'a finding counts as named exactly if a passage holds its number'),
    ('the share of a place in the insulator is changed', edit('insulator.js', lambda o: o['maps']['star|1']['gm'].__setitem__(400, 90000)), 'whose numbers do not fit together'),
    ('a place of the insulator is given to another party', edit('insulator.js', lambda o: o['cut'].update(T='0' + o['cut']['T'][1:])), 'the party of each place'),
    ('the least value of the search is made smaller', edit('insulator.js', lambda o: o['least'].update(value=.0743)), 'the least value at one meeting point comes out the same'),
    ('the insulator obeys the bound that was expected', edit('insulator.js', lambda o: o['curve']['T'][1].__setitem__(o['curve']['m'].index(1.65), .0867)), 'falls below one eighth of log 2 at four numbers'),
    ('a state in the chart of prices pays less than it must', edit('papers.js', lambda o: next(r for r in o['price']['states'] if r[4] < .1).__setitem__(5, .03)), 'the chart of prices: every state of three single modes'),
    ('both backs of a pair of twin boxes say the same', edit('twins.js', lambda o: o['notes']['O2']['worlds'][1].__setitem__(0, o['notes']['O2']['worlds'][0][0])), 'the backs name the fact that differs'),
    ('a probability in a Bell table is changed', edit('papers.js', lambda o: o['bell']['laws']['same']['values'].__setitem__(3, [1, 9])), 'come out the same again, in exact fractions'),
    ('a claim vanishes from the print plate', text('plates/claims.svg', 'data-n="R5-any"', 'data-x="R5-any"'), 'claims.svg: claims drawn'),
]


def files(d):
    return {os.path.relpath(os.path.join(a, f), d) for a, _, fs in os.walk(d) if '__pycache__' not in a for f in fs}


def changed(d):
    """the files of the damaged copy that differ from the atlas. None: a file is new or gone"""
    if files(d) != files(ATLAS):
        return None
    same = lambda a, b: os.path.realpath(a) == os.path.realpath(b) or (os.path.getsize(a) == os.path.getsize(b) and open(a, 'rb').read() == open(b, 'rb').read())
    return {f for f in files(d) if not same(os.path.join(d, f), os.path.join(ATLAS, f))}


READS = {}


def run(f):
    name, damage, expect = f
    with tempfile.TemporaryDirectory() as t:
        d = os.path.join(t, 'visual-atlas')
        shutil.copytree(ATLAS, d, ignore=shutil.ignore_patterns('*.webp', '*.stl', '*.step', '*.glb', '*.usdz', '__pycache__'))
        for f in os.listdir(os.path.join(ATLAS, 'models')):      # the large files are only read, so the copy points at them
            if not f.endswith('.json'):
                os.symlink(os.path.join(ATLAS, 'models', f), os.path.join(d, 'models', f))
        for f in os.listdir(os.path.join(ATLAS, 'stills')):
            if f.endswith('.webp'):
                os.symlink(os.path.join(ATLAS, 'stills', f), os.path.join(d, 'stills', f))
        env = {k: v for k, v in {**os.environ, 'ATLAS_DIR': d}.items() if k != 'ATLAS_LANES_GIT'}
        if damage:
            try:
                damage(d)
            except Exception as e:                                  # the place where the fault was planted is gone: the list of faults needs care
                return False, name, 'it could not be planted (%s: %s)' % (type(e).__name__, e)
            env['ATLAS_EXPECT'] = expect                            # the run may end as soon as the check that must notice this fault has failed
            diff = changed(d)
            if diff is not None:
                env['ATLAS_ONLY'] = ','.join(p for p, r in READS.items() if diff & set(r))
        else:
            env['ATLAS_READS'] = os.path.join(t, 'reads.json')
        r = subprocess.run([sys.executable, '-I', os.path.join(H, 'check.py'), '--no-pages', '--quick'], capture_output=True, text=True, env=env)
        if not damage and r.returncode == 0:
            READS.update(jload(os.path.join(t, 'reads.json')))
        fails = [l for l in r.stdout.splitlines() if l.startswith('  FAIL')]
        good = (r.returncode == 1 and any(expect in l for l in fails)) if damage else (r.returncode == 0)
        return good, name, (fails or ['no failure reported'])[0].strip()[:110] if damage else 'passes'


res = [run(('an undamaged copy', None, ''))]
with ThreadPoolExecutor(4) as ex:
    res += ex.map(run, FAULTS)
bad = [r for r in res if not r[0]]
for g, n, why in res:
    print('  %s %s: %s' % ('caught' if g and n != 'an undamaged copy' else 'pass' if g else 'MISSED', n, why))
line = '%s self-test: %d planted faults, %d caught' % ('FAIL' if bad else 'PASS', len(FAULTS), sum(1 for r in res[1:] if r[0]))
print(line)
sys.exit(1 if bad else 0)
