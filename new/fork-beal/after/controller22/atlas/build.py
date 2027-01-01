"""Rebuild the state matrix and independently check each direct link to Report 21."""
import json, sys, csv, io, hashlib
from pathlib import Path

here = Path(__file__).resolve().parent
base = here.parent
sources = [base/'rows.json', base.parent/'closure21/prefix.json', base.parent/'closure21/transfer/data.json']
sha = lambda b: hashlib.sha256(b).hexdigest()
def save(path, data):
    dst = here/path
    if '--write' in sys.argv:
        dst.write_bytes(data)
    assert dst.read_bytes() == data, path
    print(path, len(data), sha(data))

def derive():
    rows, old, ledger = [json.loads(f.read_bytes()) for f in sources]
    labels = 'ABCDE'
    W = {e['word']:e['sign'] for e in ledger['rows']}
    assert len(W)==len(ledger['rows'])==44
    # Recompute the prefix language and its signed completion sets without assuming the proposed controller.
    P = list(dict.fromkeys(w[:i] for w in W for i in range(len(w)+1)))
    assert P==old['words'] and len(P)==231
    calls = {}
    for w in P:
        tails = tuple(sorted((u[len(w):],s) for u,s in W.items() if u.startswith(w)))
        assert tails
        calls[w] = tails
    classes = list(dict.fromkeys(calls.values()))
    ids = {w:classes.index(calls[w]) for w in P}
    assert list(ids.values())==old['signed'][-1] and len(classes)==85
    S = rows['states']
    assert len(S)==85 and [s['id'] for s in S]==list(range(85))
    assert all(len(s['next'])==5 and len(s['z'])==3 for s in S)
    assert all(0<=z<16 for s in S for z in s['z'])
    assert all(len({(s['grade'],s['z'][k]) for s in S})==85 for k in range(3))
    st = []
    assert rows['words']==P and rows['terms']==W and rows['signed'][-1]==list(ids.values())
    traps=[]
    tests = hits = station = denials = 0
    for i,s in enumerate(S):
        pool = [w for w in P if ids[w]==i]
        assert set(s['words'])==set(pool) and len(pool)==len(s['words'])
        marks = [P.index(w) for w in pool]
        for w,m in zip(pool,marks):
            assert w.count('E')==int(len(w)>=5) and (len(w)<5 or w[4]=='E')
            grade = 128
            for a in w:
                grade ^= [36,96,67,99,0][labels.index(a)]
            assert grade == old['grade'][m] == s['grade']
            assert old['packed'][m]==s['z'][2]
            assert s['done']==int(w in W) and s['sign']==W.get(w,0)
            assert s['e']==int('E' in w)
            for kind,t in [('o',1),('c',2)]:
                assert s[kind]==sum(int(w.count(a)==t)<<j for j,a in enumerate('ABCD'))
            u = w.replace('E','')
            parity = sum(x>y for j,x in enumerate(u) for y in u[j+1:])%2
            assert s['s']==parity and (w not in W or W[w]==parity)
            for k,mask in enumerate(rows['masks']):
                t=s['c'] + 16*s['e'] + 32*s['s']
                assert s['z'][k]==sum(((t&m).bit_count()%2)<<j for j,m in enumerate(mask))
            for j,a in enumerate(labels):
                parity=sum((rows['form'][r]&grade).bit_count() for r in range(8) if rows['axes'][j]>>r&1)%2
                local=(len(w)==4 and not parity) if a=='E' else (len(w)!=4 and w.count(a)<2 and parity)
                if local and w+a not in ids:traps.append(w+a)
                if w+a in ids:assert local
                d = s['next'][j]
                assert d==ids.get(w+a,i)
                assert old['actions'][j][m]==(P.index(w+a) if w+a in ids else None)
                assert (d!=i)==(w+a in ids)
                tests += 1
                hits += int(d!=i)
                denials += int(d==i)
                if d!=i:
                    assert (grade==S[d]['grade'])==(a=='E')
                    station += int(a=='E')
        where=[a for a in labels if pool[0]+a in traps]
        assert all([a for a in labels if w+a in traps]==where for w in pool)
        st.append(dict(s,words=pool,indices=marks,trap=where))
    assert sorted(traps)==sorted(rows['traps']) and len(traps)==18
    assert sum(len(s['trap']) for s in st)==10
    print('Locally allowed dead ends',len(traps),'prefix offers on 10 class offers')
    assert (tests,hits,denials,station)==(1155,230,925,24)
    totals = [sum(s['id']!=s['next'][j] for s in S) for j in range(5)]
    assert totals==[23,26,23,26,18]
    assert sorted(len(s['words']) for s in S if s['done'])==[16,28]
    print('Verified',len(W),'terminal words,',len(P),'prefixes,',len(S),'signed classes')
    print('Class by offer admissions',totals,'sum',sum(totals),'refusals',425-sum(totals))
    print('Prefix by offer tests',tests,'admissions',hits,'including stationary',station,'refusals',denials)
    return dict(states=st,words=P,classes=list(ids.values()),sources=[sha(f.read_bytes()) for f in sources])

def export(data):
    dst=io.StringIO()
    sheet=csv.writer(dst,lineterminator='\n')
    sheet.writerow(['class','offer','accepted','local_dead_end','destination','grade_before','grade_after','prefix_count','raw_indices','prefixes_empty_is_root'])
    S=data['states']
    for s in S:
        for a,d in zip('ABCDE',s['next']):
            sheet.writerow([s['id'],a,int(d!=s['id']),int(a in s['trap']),d,s['grade'],S[d]['grade'],len(s['words']),
                            ' '.join(map(str,s['indices'])),' '.join(w or 'root' for w in s['words'])])
    save('offers.csv',dst.getvalue().encode())
    page=(here/'template.html').read_text()
    assert page.count('@@DATA@@')==1
    payload=json.dumps(data,separators=(',',':'),sort_keys=True).replace('<','\\u003c')
    save('index.html',page.replace('@@DATA@@',payload).encode())

if __name__=='__main__':
    export(derive())
