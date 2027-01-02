"""Emit pointwise circuits and feed each declaration to the actual Obelisk interpreter."""
from bank import *
import os,subprocess,tempfile,hashlib
sha=lambda a:hashlib.sha256(a).hexdigest()
def save(name,L):
    file=Path('native/'+name+'.obl')
    file.write_text('\n'.join(L)+'\n')
    return file
def execute(raw,bad=False):
    tmp.write_bytes(raw)
    p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
    assert p.returncode==(2 if bad else 0),(p.returncode,p.stderr[:540],p.stdout[:440])
    a=json.loads(p.stdout)['payload']
    assert a['input']['source_sha256']==sha(raw) and a['result']['all_satisfied']==(not bad)
    return a['result']
def verify(file):
    raw=file.read_bytes();lines=raw.splitlines(keepends=True)
    idx=[i for i,x in enumerate(lines) if x.startswith((b'prove ',b'refute '))]
    v=execute(raw)
    assert len(v['judgments'])==len(idx)>0
    for j,k in enumerate(idx):
        x=lines.copy()
        x[k]=(b'refute ' if x[k].startswith(b'prove ')else b'prove ')+x[k].split(b' ',1)[1]
        t=execute(b''.join(x),True)
        assert t['values']==v['values'] and [a['index']for a in t['judgments'] if not a['satisfied']]==[j]
    cert[file.stem]=dict(source=sha(raw),values=sha(json.dumps(v['values'],sort_keys=True).encode()),reversed=len(idx),judgments=v['judgments'])
    return v
def profile(numbers):
 v=[f'a{j}' for j in range(8)if numbers>>j&1]
 return fold(v)
def fold(v):
 s=v[0]
 for t in v[1:]:s=f'other({s},{t})'
 return s
def vec(l):return '['+','.join(l)+']'
def row(names,h=p):return vec([f'compare(a{k.bit_length()-1},{x})'for k,x in zip(h,names)])
def header(name):
 return ['model '+name+' { port '+vec(['a'+str(j)for j in range(8)])+' compare = '+str([[par(x&a)for a in E]for x in R])+' }']
def prove(u,v,n):return f'prove force({[0]*n},0,other({u},{v}),0)'
def minimal():
 L=['model Minimal { port [a,b] compare = [[0,1],[1,0]] }','c = other(a,b)','after = turn(c,b)',
 'read leftcut = [compare(a,b),compare(b,b)]','read rightcut = [compare(a,after),compare(b,after)]',
 'read mixed = [compare(a,b),compare(b,after)]','read stable = [compare(a,c),compare(b,c)]',
 prove('mixed','stable',2),'prove force([0,0],0,mixed,1)',
 'refute force([0,0],0,other(mixed,leftcut),0)','refute force([0,0],0,other(mixed,rightcut),0)']
 verify(save('Minimal',L))
def five():
 L=header('Split')+['initial = '+profile(206),'nextcase = turn(a1,initial)','steady = '+profile(38),
  'back = turn(a1,nextcase)','read hit = [compare(a1,initial),compare(a1,nextcase)]','prove force([0,0],0,hit,1)']
 for name,names in [('first',['initial']*5),('last',['nextcase']*5),('torn',['initial']*2+['nextcase']*3),('fixed',['steady']*5)]:
    L.append('read '+name+' = '+row(names))
 L+=[prove('torn','fixed',5),'refute force([0,0,0,0,0],0,other(torn,first),0)',
     'refute force([0,0,0,0,0],0,other(torn,last),0)',prove(row(['initial']*8,E),row(['back']*8,E),8)]
 for i,k in enumerate(p):
    L.append('read v'+'abcde'[i]+' = '+row(['initial','nextcase','initial'if i<2 else 'nextcase','steady'],[k]*4))
 L+=['read nil = other(va,va)',
        'read g = change(va,vb)',
        'read h = change(vc,other(vb,vd))',
        'read leftarg = other(g,other(va,ve))',
        'read rightarg = other(h,other(other(vb,vc),other(vd,ve)))',
        'read bad = other(change(leftarg,rightarg),other(vb,ve))',
        'read s = other(vb,vd)',
        'read j = change(va,s)',
        'read k = change(vc,vd)',
        'read q = other(other(vb,vc),other(j,k))',
        'read l = other(other(va,s),j)',
        'read r = other(other(vc,vd),k)',
        'read u = other(other(l,r),change(l,r))',
        'read alarm = other(q,change(other(vb,ve),other(q,u)))']
 L+=[prove('bad','[1,1,0,0]',4),prove('alarm','[1,1,0,0]',4)]
 # Identical returned columns across different source histories
 for i,k in enumerate(p):
    L.append('read reply'+str(i)+' = '+row(['steady','initial' if i<2 else 'nextcase'],[k,k]))
 L+=['read realized = [1,0]','refute covers([reply0,reply1,reply2,reply3,reply4],realized)',
     'prove force(other(reply0,reply0),0,realized,"free")']
 out=verify(save('Split',L))
 for k,n in zip(['first','last','torn','fixed'],[20,14,12,12]):
    assert out['values'][k]==[n>>i&1 for i in range(5)]
def stages():
 L=header('Columns')
 for i,x in enumerate(S):
    L+=[f'r{i} = '+profile(beta.index(x)),f'x{i} = turn(a3,r{i})',f'y{i} = turn(a4,x{i})',f'z{i} = turn(a3,y{i})']
 for j in range(8):
    def col(l):return row([l+str(i) for i in range(10)],[1<<j]*10)
    L+=[f'read raw{j} = '+col('z'if beta[8]>>j&1 else 'x'),prove('raw'+str(j),col('r'),10)]
 for l in 'xyz':
    L+=['refute force('+str([0]*8)+',0,other('+row([l+'0']*8,E)+','+row(['r0']*8,E)+'),0)']
 for j,a in enumerate(p):L+=[f'read v{j} = raw{a.bit_length()-1}']
 L+=checks(g4,baseline(g4))
 verify(save('Columns',L))
def checks(g,expected):
 v=lambda i:fold(['v'+str(j)for j in range(5)if i>>j&1])
 return [f'read check{k} = change({v(a)},{v(b)})'for k,(a,b)in enumerate(g)]+[
    ('refute' if bit else 'prove')+f' cancel([check{k}],[0,1,2,3,4,5,6,7,8,9])' for k,bit in enumerate(expected)]
def panel(u,v,a,g,name):
 L=header(name)+['actor = '+profile(a)]
 for i,x in enumerate(S):
    L+=[f'r{i} = '+profile(beta.index(x)),f'y{i} = turn(actor,r{i})']
 for j,k in enumerate(p):
    L+=[f'read v{j} = '+row([('y'if v>>j&1 else 'r')+str(i)for i in range(10)],[k]*10)]
 expected=[m^n for m,n in zip(baseline(g),flag(g,u,v))]
 assert expected!=baseline(g)
 return L+checks(g,expected)
def guards():
 for g,name in [(g4,'Guard'),(g2,'Basis')]:
    Z=[];n=0
    for u in range(1,32):
     for v in range(1,u):
      if u&v:continue
      actor=next((a for a in (A if g==g4 else E)if proj(beta[a])==u^v),None)
      if actor is None:continue
      L=panel(u,v,actor,g,name)
      if n==0:verify(save(name,L))
      z=execute(('\n'.join(L)+'\n').encode())
      Z.append([u,v,actor,[d['mode'] for d in z['judgments']]])
      n+=1
    cert[name]['all']=Z
    print(name,'native splits',len(Z))
def walk():
 data=json.loads(Path('evidence/bank.json').read_text())
 paths=data['lift']['12']['paths'];L=header('Walk')+['root = '+profile(206),'ideal = '+profile(38)]
 for k in range(5):
    w,x=min((w,int(i))for i,w in paths.items()if proj(int(i))==12^(1<<k))
    src='root'
    for j,a in enumerate(w+w[::-1]):
        dst=f's{k}n{j}'
        L.append(f'{dst} = turn(a{a.bit_length()-1},{src})')
        src=dst
        if j+1==len(w):
            sub=[a for m,a in enumerate(p)if m!=k]
            L+=[prove(row([src]*4,sub),row(['ideal']*4,sub),4),
               'refute force([0,0,0,0,0],0,other('+row([src]*5)+','+row(['ideal']*5)+'),0)']
    L+=[prove(row([src]*8,E),row(['root']*8,E),8)]
 verify(save('Walk',L))
def order_cases():
 from orders import H,diamond,cube
 diamond()
 L=header('Diamond')+['r = other(a1,a2)','g = turn(a5,r)','b = turn(a6,r)','s = turn(a6,g)','t = turn(a5,b)',
  'read hits = [compare(a5,r),compare(a6,g),compare(a6,r),compare(a5,b)]','prove force([0,0,0,0],0,hits,1)',
  prove(row(['s']*8,E),row(['t']*8,E),8),'read desired = '+row(['g']*5),'read returned = '+row(['r']*2+['t']*3),
  prove('desired','returned',5)]
 for state in 'rbt':
    L.append('refute force([0,0,0,0,0],0,other(returned,'+row([state]*5)+'),0)')
 L+=['case live = [r,g,b,t]','read complete = [0,1,2,3]',
     'prove reuse(live,complete,[turn(a5),turn(a6)])',
     'prove compile(live,complete,[turn(a5),turn(a6)],4)',
     'read carried = [compare(turn(a5,a2),g),compare(turn(a5,a0),g),compare(turn(a5,a1),g),compare(turn(a5,a5),g),compare(turn(a5,a3),g)]',
     prove('carried',row(['r']*5),5),'refute force([0,0,0,0,0],0,other(carried,desired),0)']
 verify(save('Diamond',L))
 L=header('Orders')+['root = '+profile(79)]
 for a in H:L.append(f'h{a} = '+profile(a))
 records=cube()['records']
 for i,z in enumerate(records):
    u='root';obs=[]
    for j,a in enumerate(z['w']):
        dst=f's{i}v{j}'
        L.append(f'{dst} = turn(h{a},{u})')
        u=dst;obs+=[u]*5
    L.append(f'read seq{i} = '+row(obs,p*4))
 L+=[prove(row(['s0v3']*8,E),row(['s23v3']*8,E),8)]
 out=verify(save('Orders',L))
 for i,z in enumerate(records):
    assert out['values'][f'seq{i}']==[n>>k&1 for n in z['v'][1:] for k in range(5)]
cert={}
with tempfile.TemporaryDirectory()as td:
 tmp=Path(td)/'test.obl'
 minimal();five();stages();guards();walk();order_cases()
dump('native',cert)
print('Native models',len(cert),'judgments and reversals',sum(x['reversed']for x in cert.values()))
