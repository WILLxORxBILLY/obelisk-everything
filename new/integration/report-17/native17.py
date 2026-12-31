"""Emit actual F18 turns and independent native Force tests on all 28 trials."""
from interfaces import *
from native import replay

def src():
    words=json.load(open('certificates/interfaces.json'))['aperture']
    actors=[1,2,4,8,14,13,11,7]
    ports=actors+pins
    name=lambda x:'p'+str(x)
    csv=lambda val:'['+','.join(map(str,val))+']'
    out=['model Pairs {',' port '+csv(map(name,ports)),
         ' compare = '+str([[B(u,v) for v in ports]for u in ports]),'}',
         'nilp = other(p1,p1)']
    def xor(ls):
        if not ls:return 'nilp'
        if len(ls)==1:return ls[0]
        return 'other('+ls[0]+','+xor(ls[1:])+')'
    def target(n,v):out.append('read '+n+' = '+csv(v))
    target('empty',[0]*28);target('allb',[1]*28)
    target('u',[w['frame']for w in words])
    for j in range(4):target('mask'+str(j),[w['mask']>>j&1 for w in words])
    names=[]
    for l,(p,q) in enumerate([(1,1),(2,2),(4,4),(8,8),(3,4),(5,2),(9,2)]):
        h='x'+str(l)
        out.append(h+' = '+xor([name(x)for x in pins if x&(p<<4)]))
        for a in actors:
            u=name(a)
            out.append(h+u+' = other('+h+',turn('+u+','+h+'))')
        key='d'+str(l) if l<4 else 'r'+str(l-4)
        names.append(key)
        out.append('case v'+str(l)+' = '+csv(xor([h+name(dual(1<<j,w['frame'])) for j in range(4) if w['mask']>>j&1]) for w in words))
        out.append('read '+key+' = compare('+name(16*q)+',v'+str(l)+')')
        target('val'+str(l),[w['bits' if l<4 else 'off'][l if l<4 else l-4]for w in words])
        out.append('prove force(empty,0,other('+key+',val'+str(l)+'),0)')
    out.extend(['read first = other(d0,d1)','read second = change(other(allb,first),other(d0,d2))',
      'read third = other(allb,other(first,second))',
      'read chosen = other(change(first,r0),other(change(second,r1),change(third,r2)))',
      'prove force(empty,0,other(chosen,u),0)',
      'refute covers([d0,d1,d2,d3],u)','prove covers([r0,r1,r2],u)',
      'refute covers([r0,r1],u)','refute covers([r0,r2],u)','refute covers([r1,r2],u)'])
    for j in range(4):
        out.append('prove covers([d0,d1,d2,d3,chosen],mask'+str(j)+')')
    out.extend(['case live = [turn(p1,p16),p16]','case back = [turn(p1,turn(p1,p16)),p16]',
          'read actual = [1,0]','read claim = [1,1]',
          'prove covers([compare(p16,live)],actual)','refute covers([compare(p16,back),claim],actual)'])
    return ('\n'.join(out)+'\n').encode()
if __name__=='__main__':
    p=Path('Pairs.obl')
    if '--write' in sys.argv:p.write_bytes(src())
    assert p.read_bytes()==src()
    replay(p)
def merged():
    words=sorted([w for w in json.load(open('certificates/joint.json'))['words']
                  if w['seq'][:2]=='0'+str(w['tag'])],key=lambda w:w['seq'][2:])
    assert len(words)==8
    lines=src().decode().splitlines()[:5]
    def xor(a):
        return a[0] if len(a)==1 else 'other('+a[0]+','+xor(a[1:])+')'
    def put(n,v):lines.append('read '+n+' = ['+','.join(map(str,v))+']')
    put('empty',[0]*8);put('ones',[1]*8)
    for f in ['frame','tag']:put(f,[w[f]for w in words])
    for j in range(4):put('m'+str(j),[(w['mask']>>j)&1 for w in words])
    for b,(p,q) in zip('abcd',[(15,1),(15,4),(11,1),(15,8)]):
        x='launch'+b
        lines.append(x+' = '+xor(['p'+str(i)for i in pins if i&(p<<4)]))
        rows=[]
        for w in words:
            rows.append(xor(['other('+x+',turn(p'+str(dual(1<<j,w['frame']))+','+x+'))'
                 for j in range(4)if w['mask']>>j&1]))
        lines.append('case qs'+b+' = ['+','.join(rows)+']')
        lines.append('read bit'+b+' = compare(p'+str(q*16)+',qs'+b+')')
    lines.extend(['read sel = other(bita,bitb)',
                  'read fast = compare(other(p16,p64),qsa)',
                  'prove force(empty,0,other(fast,tag),0)',
                  'read last = other(change(sel,bitd),change(other(ones,sel),bitc))',
                  'refute covers([empty],tag)','refute covers([bita],tag)','refute covers([bitb],tag)',
                  'prove force(empty,0,other(sel,tag),0)','prove covers([bita,bitb],tag)'])
    for j,key in enumerate(['bita','bitb','last']):
        put('val'+str(j),[w['seq'][j+2]for w in words])
        lines.append('prove force(empty,0,other('+key+',val'+str(j)+'),0)')
    for name in ['frame','m0','m1','m2','m3']:lines.append('prove covers([bita,bitb,last],'+name+')')
    return ('\n'.join(lines)+'\n').encode()
if __name__=='__main__':
    p=Path('Merged.obl')
    if '--write' in sys.argv:p.write_bytes(merged())
    assert p.read_bytes()==merged()
    replay(p)
