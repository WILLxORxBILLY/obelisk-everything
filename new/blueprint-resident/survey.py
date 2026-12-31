"""Actual resident installation. Each profile used for the repeated call is a native wire."""
from emit import *
from itertools import combinations
class Survey(Machine):
    def invoke(self):
        V,armed=self.mount()
        self.pilot(V,armed)
        def aggregate(x,key):
            ss=[]
            for a in V:
                h=self.turn(a,x,'aggregate')
                ss.append(self.sum(h,x))
                self.vec(self.turn(a,h,'aggregateUndo'),self.v[x])
            self.lx=self.sum(*ss)
            self.vec(self.lx,self.L(self.v[x]))
            self.cut(key+'Law')
        def repeat(x,y,key):
            q=self.echo(V,x,y,key)[-1]
            feedback=self.Dwire(q)
            self.vec(feedback,self.D(self.v[q]))
            self.cut(key+'Inverse')
            h=self.echo(V,x,feedback,key+'Again')[-1]
            self.vec(q,self.expected(self.v[x],self.v[y]))
            self.vec(h,self.v[q])
            return q,h
        stamp=[];columns=[]
        if self.mode=='survey':
            table={};diags=[];passes=[]
            for i,x in enumerate(self.dual):
                aggregate(x,'row'+str(i))
                for j,y in enumerate(self.dual):
                    key='entry'+str(i)+str(j)
                    q,h=repeat(x,y,key)
                    table[i,j]=q
                    passes.append(self.eq(q,h))
                    if i==j:diags.append(self.eq(q,self.lx))
                    self.cut(key+'Checked')
            stamp=[self.conj(*diags),self.conj(*passes)]
            for k in stamp:self.scalar(k,1)
            columns=[self.bit(table[i,j],self.dual[k]) for i,j,k in combinations(range(5),3)]
            for c in columns:self.scalar(c)
            self.code=sum(self.v[c]<<j for j,c in enumerate(columns))
            self.cut('coefficient')
        p=self.axes
        pairs=[(p[1],p[4]),(p[2],p[3]),(p[0],p[5])]
        a,b,c=[self.turn(u,v,'prepare') for u,v in pairs]
        assert [self.v[z] for z in (a,b,c)]==[18,12,33]
        self.cut('prepare')
        defects=[];self.residual=[]
        for i,(x,y,z) in enumerate([(a,b,c),(b,p[5],p[4])]):
            aggregate(x,'scalar'+str(i))
            q,h=repeat(x,y,'scalar'+str(i))
            f=self.bit(z,self.sum(q,h))
            self.scalar(f,0);defects.append(f)
            self.residual.append([self.v[q],self.v[h],self.v[f]])
            self.cut('scalar'+str(i)+'Check')
        for (u,v),w in reversed(list(zip(pairs,[a,b,c]))):
            self.vec(self.turn(u,w,'unprepare'),self.v[v])
        self.cut('restore')
        one=self.bit('p0','p2')
        accept=self.conj(self.allow,*stamp,*(self.op('other',one,d,value=1-self.v[d],w=1) for d in defects))
        self.scalar(accept,1)
        release=[accept]+stamp+defects+[self.conj(accept,c) for c in columns]
        self.set(csv(release),None,len(release),'read packet')
        self.reply=[self.v[d] for d in release]
        self.cut('release')
def main():
    rows=json.loads((root/'adversary/panel.json').read_text())['rows']
    for u in [False,True]:
        for mode in ['short','survey']:
            name=('U' if u else 'E')+mode.capitalize()
            m=Survey(6,u,None,None,None,mode)
            rec=m.build(name,sys.argv[1],'--record' in sys.argv)
            if mode=='survey':
                d=m.code
                r=next(r for r in rows if r['d']==d)
                assert r['valid'] and r['positive']==m.residual
            rec.update(residual=m.residual,code=getattr(m,'code',None))
            print(json.dumps(rec,separators=(',',':')),flush=True)
if __name__=='__main__':main()
