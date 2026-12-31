"""Apply each turn word to Blueprint's pinned calibration and service generator."""
from pathlib import Path
from hashlib import sha256
import sys, subprocess, tempfile, json
if not __debug__:raise RuntimeError('assertions required')

def prepare(root):
    pin='88882ddb0a47443ea5cd85fbff47a9c43714c1f9'
    for dir,name,digest in [
          ('resident','checknative','bc4d8796dfbff8179dc6c435786954d6b23a385a3a40de917e80dd107b1ff97c'),
          ('resident','emit','55aa73fecd0e65f70b0096e926fa91e7c03ae9c2371fff34b6a4aa52170337e2'),
          ('quadratic','rack','2cb84889df9efb18b168fd2d23982c72b934f352c97f742cbf305460a28c9093')]:
        path=f'blueprint-{dir}/{name}.py'
        src=subprocess.check_output(['git','show',pin+':new/'+path])
        assert sha256(src).hexdigest()==digest
        if name=='rack':
            # Consume every retained lifted profile only after all its uses.
            target=b'        checks.extend(self.returns)'
            assert src.count(target)==1
            src=src.replace(target,b'        self.close_lifts()\n'+target)
        dst=root/path
        dst.parent.mkdir(exist_ok=True)
        dst.write_bytes(src)
    sys.path.insert(0,str(root/'blueprint-quadratic'))

def audit(root,exe):
    from rack import Rack,execute,csv
    from emit import B,cols
    class Wired(Rack):
        def __init__(self,n,u,q,mode,bank,split):
            super().__init__(n,u,q,mode)
            self.pending=[]
            self.split=split
            if n==6:
                matrix=B[6]+[128,64,512,256]+([2048,1024,8192,4096] if split else [])
                self.b=lambda a,b:(cols(matrix,a)&b).bit_count()%2
                for i in range(6,len(matrix)):
                    key='p'+str(i)
                    self.axes.append(key)
                    self.v[key]=1<<i
                    self.inputs.append(key)
                    self.width[key]=0
                self.header[1]=' port '+csv(self.inputs)
                self.header[2]=' compare = '+csv(csv(self.b(self.v[a],self.v[b]) for b in self.inputs)for a in self.inputs)
            self.word=[self.const(a)for a in bank]
            if split:self.second=[self.const((a&63)^((a>>6)<<10))for a in bank]
        def Dwire(self,a):
            x=a
            # Second data signal and reuse of Q are the right input of pass3.
            right=(a=='arg' or (self.pending and self.pending[0][0]=='ask' and len(self.pending)==3))
            actors=self.second if self.split and right else self.word
            for v in actors:x=self.turn(v,x,'transport',True)
            assert self.v[x]% (1<<self.n)==self.D(self.v[a])
            self.pending.append((a,x,actors))
            return x
        def close_lifts(self):
            for a,x,actors in reversed(self.pending):
                for v in reversed(actors):x=self.turn(v,x,'untransport',True)
                assert self.v[a]==self.v[x]
                self.returns.append(self.eq(a,x))

    def run(raw,expect):
        z=csv([0]*len(expect))
        goal=(' force('+z+',0,other(packet,'+csv(expect)+'),0)\n').encode()
        for word,code in [(b'prove',0),(b'refute',2)]:
            assert execute(exe,root/'Job.obl',raw+word+goal,code)==expect
    banks=[(6,[512,832,192,73,125,948,3,515,26,164,1,236,97]),(8,[23,142,178,212]),(8,[43,77,113,232])]
    for (n,bank),split in [(b,False)for b in banks]+[(banks[0],True)]:
        trace=sha256()
        count=0
        print(n,'actors',bank,'split',split)
        changed=0
        unit_trials=[(a,(1<<n)-1,z)for a in (1,31,63)for z in (51,1,15,60)]
        for u in [0,1]:
            for kind in ['setup','data','reuse']:
                for mode in (['ok','skip','clone','late','move','both','cross','alias','hole','off','drift'] if kind=='setup' else
                             ['ok','skip','clone','late','move','both','drift'] if kind=='data' else ['ok']):
                    for q in ([(21,4,8),(1,4,3),(B[n][4],B[n][5],B[n][0 if n==6 else 6])]+(unit_trials if kind=='data' else []) if kind!='setup' and mode=='ok' else
                              [((3 if n==6 else 1),1,2)] if mode=='drift' else [(21,4,8)]):
                        obj=Wired(n,u,q,mode,bank,split)
                        raw,meta=obj.source(kind)
                        expect=[obj.v[x]for x in obj.reply]
                        allowed=int(mode in ('ok','move','both','drift'))
                        assert expect[0]==allowed
                        X,Y,Z=q
                        ans=sum(all((x&v).bit_count()%2 for x in q)for v in obj.F)%2
                        if kind!='setup':
                            if mode!='drift':assert expect[1]==ans*allowed
                            elif u:assert expect[1]!=ans
                        if mode=='ok' and q==(21,4,8):
                            print('EU'[u],kind,len(obj.pending),'transports',meta['turns'],'turns',len(raw),'bytes',expect)
                        if mode=='drift' and kind=='data' and u:print('drift U',q,expect,'clean',ans)
                        ref=Rack(n,u,q,mode)
                        ref.close_lifts=lambda:None
                        ref.source(kind)
                        audit=[pair for pair in obj.contacts if pair[0] not in ('transport','untransport')]
                        if q in unit_trials and mode=='ok':
                            middle=lambda contacts: ''.join(str(h)for key,h in contacts if key=='middle')
                            before,after=middle(ref.contacts),middle(audit)
                            assert len(before)==len(after)==n and expect==[1,(X&Z).bit_count()%2]
                            if X==1:assert (before!=after)==(n==6 and not split)
                            print('unit','EU'[u],q,expect[1],'middle',before,after)
                        if audit!=ref.contacts:
                            assert n==6 and not split
                            changed+=1
                        assert [ref.v[x] for x in ref.reply]==expect
                        run(raw,expect)
                        trace.update(raw)
                        trace.update(bytes(expect))
                        count+=1
        print(count,'issued and reversed',changed,'changed hit traces',trace.hexdigest())
with tempfile.TemporaryDirectory() as tmp:
    prepare(Path(tmp))
    audit(Path(tmp),str(Path(sys.argv[1]).resolve()/'target/debug/obelisk-lang'))
