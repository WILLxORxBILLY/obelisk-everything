"""Invented role streams only. Execute in a fresh directory; do not load campaign data."""
import argparse
import json
from pathlib import Path
from .compare import run, np, dump, load_stream, packet_order, read_rows


def build(root):
    root.mkdir(parents=True, exist_ok=False)
    t='Pluto is the ninth planet in the solar system.'
    # Two identical prefixes separated by a group reset, despite different previous states.
    # a2 has differing roles but identical no-writes; a3 omits in the reference only.
    specs=[('a1','G1',1,t,'affirm','affirm','affirm'),('a2','G1',2,t,'other','other','unclear'),
           ('a3','G1',3,t,'quote','past','deny'),('a4','G1',4,t,'past','past','qualified'),
           ('b1','G2',1,t,'affirm','affirm','affirm'),('b2','G2',2,'Qyzzy wugflorp.','quote','quote','question'),
           ('b3','G2',3,t,'qualified','qualified','affirm'),('c1','G3',1,t,'question','quote','other'),
           ('c2','G3',2,t,'unclear','unclear','other')]
    def write(name, rows):
        p=root/(name+'.jsonl'); p.write_text(''.join(json.dumps(r)+'\n' for r in rows)); return p
    # Scramble ordinals and stream rows; group display order follows first appearance.
    packet=write('packet',[dict(zip(('id','group','order','text'),s[:4]),context='Invented fixture only.') for s in [specs[i] for i in (1,4,0,3,7,2,5,6,8)]])
    def stream(name,col):return write(name,[{'id':s[0],'role':s[col]} for s in reversed(specs)])
    k1=stream('vote_a',4); k2=stream('vote_b',5); pred=stream('invented',6)
    equiv=write('operation_match',[{'id':s[0],'role':s[4] if s[4]==s[5] else 'unclear'} for s in specs]);return packet,[k1,k2],{'invented':pred,'operation_match':equiv}


def verify(out):
    result=json.loads((out/'result.json').read_text()); assert (result['n_rows'],result['n_groups'],result['n_consensus'])==(9,3,7)
    for name in ('self_repeat','operation_match'):assert result['max_abs'][name]=={'interior':0.,'exterior':0.}
    g=result['groups']['invented']['G1'];assert (g['first_different_consensus_role'],g['first_key_disagreement'],g['first_interior'],g['first_exterior'])==('a2','a3','a3','a3'),g
    g=result['groups']['invented']['G2'];assert g['first_different_consensus_role']=='b2' and g['first_interior'] is g['first_exterior'] is None
    g=result['groups']['no_input']['G3'];assert g['first_interior'] is g['first_exterior'] is None
    frames=json.loads((out/'reference.frames.json').read_bytes()); assert [f['id'] for f in frames]==['a1','a2','a3','a4','b1','b2','b3','c1','c2']
    assert frames[2]['role'] is None and frames[2]['operations'][0]['kind']=='no_write' and frames[5]['operations'][0]['category']=='lexical_abstention'
    with np.load(out/'reference.npz') as r, np.load(out/'no_input.npz') as n:
        for k, width in [('interior',2688),('exterior',8)]:
            assert r[k].shape==(9,width) and np.isfinite(r[k]).all(); assert np.array_equal(r[k][0],r[k][4]);assert np.array_equal(r[k][7:],n[k][7:]);assert not np.array_equal(n[k][0],n[k][1])
    return result['max_abs']


def main():
    p=argparse.ArgumentParser();p.add_argument('directory',type=Path); a=p.parse_args();root=a.directory
    root.mkdir(parents=True,exist_ok=False)
    packet,keys,streams=build(root/'inputs'); rows,_=read_rows(packet)
    for fn in [lambda:packet_order(rows+[rows[0]]),lambda:load_stream(keys[0],{'not_a_packet_id'})]:
        try:fn()
        except ValueError: pass
        else: raise AssertionError('malformed join was accepted')
    run(packet,keys,streams,root/'replay'); maxima=verify(root/'replay');dump(root/'passed.json',{'verified':True,'max_abs':maxima});print('Synthetic controls passed.')

if __name__=='__main__':main()
