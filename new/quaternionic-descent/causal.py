"""Endpoint-only regional test. Native corrections, flow, and cut prices."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
import sys
from bank import here, axes, V, B, eta
from occurrence import rpc
from calibration import J, pairs

assert __debug__


def make():
    # Generator addresses in production order from the existing native compiler.
    pre=(here/'native-bank.obl').read_text().split('case bank =')[0]
    script=['case pending = ['+', '.join(f'g{t}' for t in V)+']',
            'read address = '+str(list(V)), 'read passall = '+str([1]+[0]*255)]
    keys=[]
    for i,a in enumerate(axes):
        keys.append(f'hit{a}')
        script.append(f'read hit{a} = compare(g{a}, pending)')
        col='['+', '.join(keys)+']'
        verb='prove' if i==7 else 'refute'
        script +=[f'{verb} covers({col}, address)',f'{verb} covers({col}, passall)']
    # Send the missing correction at the adjacent site. Erasure leaves zero.
    script += ['read empty = other(hit1, hit1)',
               'read on = '+str([1]*256),
               'read granted = branch(on, hit128, empty)',
               'read clamped = branch(empty, hit128, empty)']
    for leaf,verb in [('granted','prove'),('clamped','refute')]:
        script.append(verb+' covers(['+', '.join(keys[:-1]+[leaf])+'], passall)')
    return pre+'\n'.join(script)+'\n'


def graph():
    # S, upper conduit, lower conduit, candidate, T.
    # First three pipes provide a 3+4=7 bypass, candidate adds one.
    edges=[(0,1,3),(0,2,4),(1,2,2),(1,4,3),(2,4,4),(0,3,1),(3,4,1)]
    for candidate in [False,True]:
        e=[(i,j,k) for i,j,k in edges if candidate or 3 not in (i,j)]
        cut=min(sum(k for i,j,k in e if i in side and j not in side)
                for bits in range(8)
                for side in [{0}|{i+1 for i in range(3) if bits>>i&1}])
        flow=sum(k for i,j,k in e if i==0)
        assert cut==flow==7+candidate
        print('candidate',candidate,'bits',cut,'pass',F(2**cut,256))
    # Squared disk condition for source/sink at +/-3, v=1, deadline 10.
    assert (10//2)**2-3**2==4**2


def check(exe):
    # Original all-word application. Use the actual hot pair's two answers
    # as the minimal four-symbol example, and verify its lift against J.
    pi=rpc(exe,here/'native-plane.obl')
    p=pi['values']
    assert len(pi['judgments'])==29
    a,b=(p['pair'][1]['coord'],p['ab']['coord']^p['pair'][1]['coord'])
    assert (a,b)==(1,2)
    assert p['cross']==[B(a,x) for x in range(4)]
    assert p['low']==[B(b,x) for x in range(4)]
    assert len(set(p['cross']))==2 and len(set(zip(p['cross'],p['low'])))==4
    assert p['aa']['sign']==p['bb']['sign']==1
    assert p['prev']['sign']==eta(b,a) and p['next']['sign']==eta(a,b)
    src=here/'causal.obl'
    assert src.read_text()==make()
    out=rpc(exe,src)
    assert len(out['judgments'])==18
    v=out['values']
    assert v['granted']==v['hit128'] and not any(v['clamped'])
    # Exact normalized trace of J_t† J_u, in signed integer columns.
    assert all(sum(s*r for (i,s),(j,r) in zip(J[t],J[u]) if i==j)
               ==16*int(t==u) for t in V for u in V)
    labels=[tuple(v[f'hit{x}'][t] for x in axes) for t in V]
    for c in range(9):
        decode={}
        errors=Counter()
        for t,k in enumerate(labels):
            chosen=decode.setdefault(k[:c],t)
            errors[chosen^t]+=1
        assert len(decode)==errors[0]==2**c
        assert sum(errors.values())==256
    print('29 plane and 18 bank judgments, all 65536 Bell overlaps, cuts 0..8')
    # Single directed cut, direct q wires, l teleported and z measured.
    for q,c,s in product(range(5),range(9),range(5)):
        l=min(s,4-q)
        tele=min(c,2*l)
        z=min(c-tele,4-q-l)
        # Count correctable independent binary Pauli labels. Direct wires
        # carry both bits, teleport consumes labels, dephasing keeps one.
        score=F(2**(2*q+tele+z),256)
        cap=min(1,F(2**(2*q+c),256),F(2**(q+s),16))
        assert score==cap
        probes=[x for pair in pairs[:q] for x in pair]
        probes+= [x for pair in pairs[q:q+l] for x in pair][:tele]
        probes+= [pair[0] for pair in pairs[q+l:q+l+z]]
        assert sum(all(not B(x,t) for x in probes) for t in V)*score==1
    print('225 one-way profiles including entanglement and classical width')
    graph()


if __name__=='__main__':check(sys.argv[1])
