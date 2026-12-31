"""A cold consumer on a new bank. Input is one charged receipt byte."""
from issuer import *
import subprocess as sp
def cold(receipt,private):
    rows=[header(private)]
    def put(x,v):
        rows.append(x+' = '+v+'\n')
        return x
    def add(*xs):
        if len(xs)==1:return xs[0]
        return 'other('+xs[0]+','+add(*xs[1:])+')'
    def tr(a,x):return 'turn('+a+','+x+')'
    e=put('reE',add(*['t'+str(i) for i in range(1,8)]))
    ef=put('reEF',add(e,'p1'))
    # Literal binding of eight independent incoming H rails.
    wire=[put('reIn'+str(i),add(ef if v else 'p1','other(p1,p1)')) for i,v in enumerate(bits(receipt,8))]
    def receive(t):return tr(ef,add(tr('p1',t),t))
    axes=[put('reA'+str(i),add(t,receive(t))) for i in range(6) for t in ['t'+str(1<<i)]]
    terms=[]
    for i,w in enumerate(wire):
        mask=put('reM'+str(i),add(w,'p1'))
        if i<6:v=add(tr(add(axes[i],'p1'),mask),mask,tr(ef,mask))
        elif i==6:v=mask
        else:v=tr(ef,mask)
        terms.append(put('reV'+str(i),v))
    saved=put('reSaved',add(*terms))
    lane=put('reLane',add(tr(e,saved),saved))
    tag=put('reOrig',add(saved,tr(ef,lane)))
    old=put('reOld',receive(tag))
    put('handle',add(tag,old))
    rows.append(consumer.body())
    put('reDiff',add('cbReply',old))
    put('reRound',add('handle',old,tr(ef,lane)))
    rows.append('case reChecks = [reSaved,reLane,reOrig,reOld,handle,cbReply,cbNext,reDiff,reRound]\n')
    j=receipt&63
    assert j or receipt==0
    was=receipt&64;now=(private>>(j-1)&1)*64 if j else 0
    want=[receipt,(receipt&128)>>1,j+was,was,j,now,j^axis(j),was^now,receipt]
    expected={}
    for k,a in enumerate(['p1',e,*axes]):
        rows.append(f'read reRead{k} = compare({a},reChecks)\n')
        expected['reRead'+str(k)]=[hit([128,64,1,2,4,8,16,32][k],v) for v in want]
    expected['cbLive']=[int(i==j) for i in range(1,64)]
    for k in range(1,64):
        expected[f'cbAt{k}']=[int(i==j and k in (i,i^axis(i))) for i in range(1,64)]
    return ''.join(rows).encode(),expected
def main(exe,record):
    for op,receipt,private in [('Recall',218,1+(1<<25)),('Resample',218,1),('Off',0,1)]:
        raw,expected=cold(receipt,private)
        path=ROOT/'native'/(op+'.obl')
        if record:path.write_bytes(raw)
        assert raw==path.read_bytes()
        if exe!='-':
            out=sp.run([exe,'run',path],capture_output=True)
            assert out.returncode==0,out.stderr[:288]
            result=json.loads(out.stdout)['payload']
            assert result['input']['source_sha256']==sha(raw) and result['result']['all_satisfied']
            for k,v in expected.items():assert result['result']['values'][k]==v
        print(op,receipt,private,len(raw),raw.count(b'turn('),raw.count(b'other('),sum(map(len,expected.values())),sha(raw),sha(raw.split(b'}\n')[1]),sha(json.dumps(expected,sort_keys=True).encode()))
if __name__=='__main__':main(sys.argv[1],'--record' in sys.argv)
