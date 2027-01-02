"""Straight-line .obl executions. All local lanes use the same program, with no profile-to-port cast."""
from guards import *
from native_mark import ports,store,emit,combine,vec,read,extract,diff
import subprocess,tempfile,os

def run(n):
    J,E,U=bank(n);roles=lambda c:[c+str(i)for i in range(n)]
    labels=['left','aux','blind']
    z=ports(J,labels+roles('e')+roles('u')+['v'+str(i)for i in E],(7,3,1)+E+U+E)
    z+=['zero = other(left,left)']
    put=lambda e:emit(z,e)
    def d(a,x):return put(diff(a,x))
    def plus(*args):return put(combine(args))
    def L(F,x):return plus(*[d(v,x)for v in F])
    def turn(a,x):return put(f'turn({a},{x})')
    tracks=[];expected=[];votes=[];voteExpected=[];back=[];stages=[]
    def step(F,x,y,refs):
        a=plus(x,y)
        control=[plus(t,d(x,d(a,t)))for t in refs]
        if n==6:
            w=L(F,L(F,L(F,a)))
            control=[w]
        lines=[]
        for v in F:
            h=d(d(v,x),y)
            for j in control:h=d(h,j)
            lines.append(h)
        return plus(y,*lines),lines
    for name,F in [('e',E),('u',U)]:
        rows=roles(name)
        # Preparation uses the installed position itself. No role name passes to the subsequent guard.
        assert F[5]==32 and F[4]==16
        live=turn(rows[5],'left')
        if n==8:
            held=turn(rows[5],'aux')
            quietstart=turn(rows[4],'blind')
        for refs in ([[held],['aux',held],[held,'aux']] if n==8 else [[]]):
            x,y='left',live
            X,Y=7,39
            for a in ([64,32,64,32]if n==8 else [16,32,16,32]):
                z1,lines=step(rows,x,y,refs)
                votes.extend(lines);voteExpected.extend(v if v==a else 0 for v in F)
                tracks.append(z1);expected.append(Y^a)
                # Invert from the two output registers alone by interchanging the roles.
                prev,_=step(rows,z1,y,refs)
                back.append(plus(x,prev))
                X,Y=Y,Y^a;x,y=y,z1
        if n==8:
            x='blind';y=quietstart
            a=L(rows,x)
            wanted=plus(*[d(d(v,y),a)for v in rows])
            reference=L(rows,wanted)
            pole=[d(d(v,reference),y)for v in rows]
            votes.extend(pole);voteExpected.extend(v if v==(1 if F==E else 7) else 0 for v in F)
            tracks.append(plus(y,*pole));expected.append(16 if F==E else 22)
            # Same authorized cut, followed either by an actual commit or by no commit.
            result,lines=step(rows,'left',live,['aux',held])
            stages.extend([result,live,turn(plus(result,live),result)])
    # Only here do data axes and population labels enter. No read feeds an internal term.
    read(z,'outputbank',tracks,J);read(z,'contributions',votes,J);read(z,'reversed',back,J)
    z+=['case diffs = '+vec(back),'read failed = compare(left,diffs)',
        'read expectedbit = '+vec([(x>>4)&1 for x in expected]),
        'prove covers(expectedbit,outputbankb4)','prove force(failed,0,failed,0)']
    if n==8:
        read(z,'cuts',stages,J)
        z+=['read pending = [1,1,1,1,1,1]','read done = [1,0,1,1,0,1]',
            'read serviced = [1,0,0,1,0,0]',
            'prove force(pending,1,done,"free")','refute covers(cutsb6,done)',
            'prove covers(cutsb6,serviced)','prove force(cutsb6,0,done,"free")']
    res=store('Actual'+str(n),z)
    assert extract(res,'outputbank',n)==expected and extract(res,'contributions',n)==voteExpected
    assert extract(res,'reversed',n)==[0]*len(back)
    if n==8:assert extract(res,'cuts',n)==[103,39,39]*2
    print(n,'native outputs',expected,'checked',len(votes),'individual proposals and',len(back),'reverse updates')
    # A generated profile is refused wherever a real port is required.
    if n==8:
        bad='\n'.join(z[:6]+['line denied = line(left,t5)'])+'\n'
        save('Denied.obl',bad)
        p=subprocess.run([os.environ['B'],'run','Denied.obl'],text=True,capture_output=True)
        assert p.returncode and 'generated profiles are not boundary ports' in p.stderr,(p.returncode,p.stderr)
        print('refusal',p.returncode,p.stderr.strip())
if __name__=='__main__':
    for n in (6,8):run(n)
