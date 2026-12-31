"""Separate native storage and loading. Wire the ordinal through unchanged."""
import json,hashlib,subprocess as sp
def cross(engine,work,src,pins,load,label):
    name='Load' if load else 'Store'
    fields=[('key',19)] if load else [('row',42),('shift',6)]
    outputs=[('row',42),('shift',6)] if load else [('key',19)]
    raw=(src/(name+'.obl')).read_bytes()
    header,body=raw.split(b'read w',1)
    assert b'[' not in body
    count=len(pins)
    assert all(set(x)=={'j'}|{k for k,_ in fields} and 0<=x['j']<1<<44 for x in pins)
    columns={'zero':[0]*count,'unit':[1]*count}
    for k,n in fields:
        assert all(0<=z[k]<1<<n for z in pins)
        for b in range(n):
            columns[k+str(b)]=[z[k]>>b&1 for z in pins]
    assert list(columns)==[s.split()[1] for s in header.decode().splitlines()[1:]]
    data=['model Scan { case ['+','.join('z'+str(i) for i in range(count))+'] }']
    for k,col in columns.items():data.append('read '+k+' = ['+','.join(map(str,col))+']')
    blob=('\n'.join(data)+'\n').encode()+b'read w'+body
    file=work/f'{label}-{name}.obl'
    file.write_bytes(blob)
    receipt=json.loads(sp.check_output([engine,'run',file]))
    sha=hashlib.sha256(blob).hexdigest()
    assert receipt['payload']['input']['source_sha256']==sha
    vals=receipt['payload']['result']['values']
    assert vals['valid0']==[1]*count
    rows=[dict(j=x['j']) for x in pins]
    for k,n in outputs:
        for i,x in enumerate(rows):
            x[k]=sum(vals['out'+k+str(b)][i]<<b for b in range(n))
    with (work/(label[:3]+'.port')).open('a') as f:
        print(json.dumps(dict(stage=label,operation=name,values=rows,source=sha,receipt=receipt['sha256']),separators=(',',':')),file=f)
    return rows
