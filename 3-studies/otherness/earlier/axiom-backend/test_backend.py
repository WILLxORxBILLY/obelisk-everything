"""Independent finite controls on both input formats, all words and the evidence indexes."""
import itertools as it
import json
import math
import unittest
from backend import axioms, exchanges, polarity, solve, mul, act, words, lookup, load, records, uses


def try_all(n, choices):
    labels = list('abcd'[:n])
    legal = {}
    for order in it.permutations(labels):
        i=order.index
        c=[[0<i(x)<=i(y) for y in labels] for x in labels]
        p=[[min((x,y),key=i) for y in labels] for x in labels]
        legal[tuple(it.chain(*(p if choices else c)))]=(order,p,c)
    domain=labels if choices else [False,True]
    accepted=0
    for a in it.product(domain,repeat=n*n):
        data = [list(a[i:i+n]) for i in range(0,n*n,n)]
        try:
            r=solve({'labels':labels, 'pick' if choices else 'cells':data})
        except ValueError:
            if a in legal:
                raise
            continue
        accepted+=1
        assert (tuple(r['order']),r['pick'],r['cells'])==legal[a]
        assert r['hasStrictCell']==any('strict exterior cell' in row for row in r['fields'])
    assert accepted==math.factorial(n)
    print(f"{n} labels, {accepted}/{len(domain)**(n*n)} {'choice' if choices else 'cell'} tables pass")


class TestBackend(unittest.TestCase):
    def test_scope(self):
        data = axioms()
        self.assertIsNone(data['universalBasis'])
        self.assertEqual(data['status'], 'unverified')
        self.assertEqual({k:len(v) for k,v in data['systems'].items()}, {'P':6,'O':3,'Q':3})
        groups = [*data['systems'].values(), data['additionalInputs'], data['lockedInvariants']]
        self.assertCountEqual([row for group in groups for row in group], load('axioms.json'))
        self.assertEqual(data, load('basis.json'))

    def test_exchanges(self):
        data = exchanges()
        self.assertEqual({tuple(row) for row in data['table'].values()},
                         set(it.product((False,True),repeat=2)))
        previous = load('polarity.json')
        for key in ('names', 'onIs', 'onBoth', 'mate'):
            self.assertEqual(data[key], previous[key])
        self.assertEqual(json.loads(json.dumps(polarity())), previous)

    def test_source_records(self):
        rows = load('axioms.json')
        self.assertEqual(len(rows), 19)
        revision = load('summary.json')['revision']
        for r in rows:
            self.assertEqual(lookup(r['id']), r)
            self.assertEqual(r['revision'], revision)
            self.assertIn('/blob/' + revision + '/' + r['anchor'], r['url'])
            self.assertEqual(len(r['quote'].splitlines()), r['end_line'] - r['line'] + 1)
        self.assertIn('r^2 = x^2 + z^2', lookup('P4')['quote'])
        self.assertIn('IsCell', lookup('invariant.4')['quote'])
        self.assertIn('multiplicity', lookup('O3')['quote'])
        self.assertEqual(lookup('E')['role'], 'cited hypothesis')
        self.assertEqual(lookup('C24')['line'], 564)

    def test_all_cell_tables(self):
        for n in range(1,5):
            try_all(n,False)

    def test_all_choice_tables(self):
        for n in range(1,4):
            try_all(n,True)

    def test_controls(self):
        cycle=[['a','a','c'],['a','b','b'],['c','b','c']]
        with self.assertRaisesRegex(ValueError,'Associates'):
            solve(dict(labels=list('abc'),pick=cycle))
        for obj in [{},dict(labels=[],cells=[]),dict(labels=['x'],cells=[[0]]),
                    dict(labels=['x','x'],cells=[[True,False],[False,False]]),
                    dict(labels=['x','y'],cells=[[False,False],[False,True]],pick=[['x','y'],['y','y']])]:
            with self.assertRaises(ValueError):
                solve(obj)

    def test_flag_action(self):
        d=words()
        flags=d['flags']
        flip=lambda p:(p[0],not p[1])
        under=set()
        for perm in it.permutations(flags):
            f=dict(zip(flags,perm))
            if all(f[flip(a)]==flip(f[a]) for a in flags):
                under.add(perm)
        self.assertEqual(len(under),8)
        self.assertEqual(under,{tuple(act(w,p) for p in flags) for w in d['words']})
        for w,v,p in it.product(d['words'],d['words'],flags):
            self.assertEqual(act(mul(w,v),p),act(w,act(v,p)))
        for p in flags:
            self.assertEqual(act((False,True,False),p),(not p[0],p[1]))
            self.assertEqual(act((False,False,True),p),flip(p) if not p[0] else p)
            self.assertEqual(act((True,False,False),p),flip(p))

    def test_polarity(self):
        d=polarity()
        mate=d['mate']
        a=d['onIs']
        b=d['onBoth']
        names=d['names']
        for n in names:
            self.assertEqual(a[b[n]],b[a[n]])
            self.assertEqual(a[b[n]],mate[n])
        perms=set()
        for perm in it.permutations(names):
            f=dict(zip(names,perm))
            if all(f[mate[n]] == mate[f[n]] for n in names):
                perms.add(perm)
        self.assertEqual(perms,set(map(tuple,d['matchingSymmetries'])))
        self.assertEqual(len(perms),8)
        states=d['records']
        action=d['liftedAction']
        self.assertEqual(len(set(tuple(map(tuple,t)) for t in action)),8)
        for i,w in enumerate(d['words']):
            for j,v in enumerate(d['words']):
                for k,(n,r) in enumerate(states):
                    self.assertEqual(action[i][states.index(action[j][k])],action[d['product'][i][j]][k])
                    s,x,z=w
                    u=b[n] if z else n
                    self.assertEqual(action[i][k][0],a[u] if x else u)
        # Independent enumeration of all involutive lifts on two records per name.
        def lifts(f):
            for bits in it.product([False,True],repeat=4):
                flips=dict(zip(names,bits))
                if all(flips[n]==flips[f[n]] for n in names):
                    yield {(n,t):(f[n],t^flips[n]) for n in names for t in (False,True)}
        counts=[0,0,0]
        for x,z in it.product(lifts(a),lifts(b)):
            mismatch=[x[z[t]]!=z[x[t]] for t in x]
            counts[2 if all(mismatch) else int(any(mismatch))]+=1
        self.assertEqual(counts,[16,32,16])

    def test_inventory(self):
        d=load('summary.json')
        live={x['id']:x for x in records('live')}
        self.assertEqual(len(live),d['live']['theorems']+d['live']['definitions'])
        self.assertEqual(sum(1 for _ in records('archive')),d['archive']['theorems'])
        for name,row in live.items():
            self.assertFalse((set(row['typeDeps'])|set(row['bodyDeps']))-live.keys(),name)
        self.assertEqual(sum(len(r['removed']) for r in load('removals.json')),d['live']['dropped'])
        self.assertEqual(len(uses('Obelisk.IsCell')),d['live']['reaches']['cell']['count'])
        self.assertEqual(len(load('theory.json')),d['theory']['groups'])
        self.assertTrue(all(n in live for g in load('theory.json') for n in g['refs']))
        self.assertIn('ObeliskV6.Cocycles.Cyclic.h_pentagon',lookup('C24')['refs'])
        self.assertEqual(live['Obelisk.Substrate.restrictKer_coe']['replay']['dropped'],[])
        self.assertEqual(live['Obelisk.Projective.crossRatio_swap_left']['replay']['dropped'],[4,5])
        self.assertFalse(live['ObeliskV6.Bridges.CrossedJunction.curvature_preserving']['axioms'])


if __name__=='__main__':
    unittest.main(verbosity=2)
