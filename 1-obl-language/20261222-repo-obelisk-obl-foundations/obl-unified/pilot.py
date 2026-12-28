"""Offline simulation only. The caller supplies exactly the private replies heard so far."""
import json, hashlib, sys
from pathlib import Path
def load(name):
    return (Path(__file__).resolve().parent/name).read_bytes()
def pinned(name,digest):
    data=load(name)
    if hashlib.sha256(data).hexdigest()!=digest:
        raise ValueError('Version mismatch in '+name)
    return data
receipt=json.loads(pinned('Resume.json','2d738b91e51300bfe6a845db2002cdfd983d95bb1db7072cf61f828b4b4f914f'))['payload']
pinned('Resume.obl',receipt['input']['source_sha256'])
decoder=json.loads(pinned('decoder.json','d55b9875165711d6cf14f07bfe09f271e600ec0bd61105e6a80a37d3d640e829'))
if not receipt['result']['all_satisfied'] or receipt['input']['source_sha256']!=decoder['source']:
    raise ValueError('Unbound controller')
table=receipt['result']['values']
def next_event(q,heard):
    if type(q)!=int or q not in [0,1] or type(heard)!=str or set(heard)-set('01') or len(heard)>9:
        return ('refused','malformed')
    i=(q<<9)|int(heard.ljust(9,'0'),2)
    def read(k):return table[k][i]
    for j in range(len(heard)):
        if not read('ask'+str(j)):return ('refused','trailing input')
    j=str(len(heard))
    if j!='9' and read('ask'+j):return ('ask',read('lo'+j)+2*read('hi'+j))
    if not read('valid'):return ('infeasible',)
    key=str(q)+str(read('left'))+str(read('right'))
    return ('ready',key,decoder['words'][key])
def test():
    counts={'ready':0,'infeasible':0}
    for i in range(1024):
        q=i>>9
        history=format(i%512,'09b')
        for t in range(10):
            event=next_event(q,history[:t])
            if event[0]!='ask':break
        if t<9:assert next_event(q,history[:t+1])[0]=='refused'
        assert (event[0]=='ready')==bool(table['valid'][i])
        if event[0]=='infeasible':assert len(event)==1
        counts[event[0]]+=1
    assert counts=={'ready':84,'infeasible':940}
    trials=json.loads(load('traces.json'))
    for row in trials:
        q=row['q']
        for j,a in enumerate(row['word']):
            assert next_event(q,row['got'][:j])==('ask',int(a))
        assert next_event(q,row['got'])==('ready',row['key'],row['checkpoint'])
    for q,h in [(0,'?'),(0,'0'*10),(2,''),(False,''),(1,0)]:
        assert next_event(q,h)[0]=='refused'
    print('All padded histories',counts,'and',len(trials),'trials passed')
if __name__=='__main__':
    if len(sys.argv)==1:test()
    else:print(json.dumps(next_event(int(sys.argv[1]),sys.argv[2])))
