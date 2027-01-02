"""Check local access, a change in timing, and an observationally identical circuit."""
import sys,json
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'closure'))
from audit import a,p,past,pick,qs,moves,trial,start,public,name,advance
assert __debug__
def sw(x):return (x&~6)|((x&2)<<1)|((x&4)>>1)
def trace(i,j,mode):
    x,y=start(i,j)
    out=[]
    for n in range(30):
        assert (past[x],past[y])==(i,j)
        ny,r=advance(y,p[x])
        incoming=p[ny] if mode=='order' and n==7 else p[y]
        if mode=='extra' and past[y]:
            l=pick(sw(x),incoming).translate(str.maketrans('BC','CB'))
            nx=x^qs[l]
            assert (l,nx) in moves[x]
        else:nx,l=advance(x,incoming)
        out.append((x,y,l,r,incoming,p[x]))
        x,y=nx,ny
    return out
def bstr(x):return format(x,'06b')
def local(path,k):
    return ''.join(bstr(row[k])+str(row[k+4])+bstr(qs[row[k+2]]) for row in path)
def wires(path):return ''.join(public(*r[:2]) for r in path)
def bit(r,k):return r[k+2]
def report():
    tests={}
    modes={mode:{z:trace(*z,mode) for z in a} for mode in ['normal','order','extra']}
    norm,order,extra=modes.values()
    def verify(label,recs,answer,verdict):
        tests[label]=trial(label,[(recs[i,j],int(answer(i,j))) for i,j in a],verdict)
    eq=lambda i,j:i==j
    for k in (0,1):
        obs={z:local(log[:10],k) for z,log in norm.items()}
        verify('own'+str(k),obs,lambda i,j:(i,j)[k],'recovers')
        verify('agreement'+str(k),obs,eq,'collision')
        assert all((obs[x]==obs[y])==(x[k]==y[k]) for x in a for y in a)
    assert all(wires(norm[z])==wires(extra[z])==wires(norm[0,0]) for z in a)
    for z in a:
        assert norm[z][:10]==norm[z][10:20]==norm[z][20:]
        assert extra[z][:10]==extra[z][10:20]==extra[z][20:]
        assert order[z][:7]==norm[z][:7]
        assert order[z][14:24]==norm[z][(4 if z[0] else 6):][:10]
        assert all(set(row[k+2] for row in order[z][14:24])==set(qs) for k in (0,1))
        assert (order[z][18][3]=='C')==eq(*z)
        assert (order[z][19][1]&1)==(z[0]^z[1])
        assert (extra[z][0][2]=='B')==eq(*z)
        print('Old',z,'normal initial turns',norm[z][0][2:4],'private left',extra[z][0][2],
              'order round 18',*[name(x) for x in order[z][18][:2]],order[z][18][3])
    verify('pooled_first',{z:''.join(bstr(qs[x]) for x in norm[z][0][2:4]) for z in a},eq,'recovers')
    verify('order_action',{z:bstr(qs[order[z][18][3]]) for z in a},eq,'recovers')
    verify('extra_action',{z:bstr(qs[extra[z][0][2]]) for z in a},eq,'recovers')
    rows=[(wires(modes[m][z][:10]),int(m=='extra')) for m in ('normal','extra') for z in a]
    tests['which_device']=trial('which_device',rows,'collision')
    verify("order_public",{z:wires(order[z][:24]) for z in a},eq,"collision")
    assert wires(order[1,0])==wires(order[1,1])
    # Check how much information a public observer can read after shifting.
    for n in (8,11,12):
        print('Order through index',n, 'records',len({wires(t[:n+1]) for t in order.values()}))
    print('Changed order, the 10-round tail has',len({wires(t[14:24]) for t in order.values()}),'distinct public records.')
    (here/'recovery.json').write_text(json.dumps(tests,indent=2)+'\n')
    data={m:{str(i)+str(j):[[name(x),name(y),l,r,g,h,p[x],p[y]] for x,y,l,r,g,h in log] for (i,j),log in cases.items()} for m,cases in modes.items()}
    (here/'runs.js').write_text('const runs='+json.dumps(data,separators=(',',':'))+';\n')
if __name__=='__main__':report()
