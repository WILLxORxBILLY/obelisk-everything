import re
s=open('/home/user/obelisk-everything/framework-20261223/checks/SixWaysScan.py',encoding='utf8').read(); s=s[:s.index("print('1. the crowd')")]
import sys
exec(s)
def weak(R,T,L,rounds,fill):
    global gas
    src=s[s.index('def gas'):s.index('def show')].replace("for a in n: a[heap]=full","for i in range(7): n[i][heap]=n[i][heap]|bits((L,L))[heap]" if fill=='half' else "for a in n: a[heap]=full"); ns=dict(globals()); exec(src,ns)
    X,Y,acc=ns['gas']('all three',(T//2,T),L,rounds,R); r=np.hypot(X,Y); an=np.degrees(np.arctan2(Y,X))%60
    for t,a in acc.items():
        o=[]
        for nm,sel in (('link',(an<10)|(an>50)),('between',np.abs(an-30)<10)):
            pr=np.array([a[sel&(r>=d)&(r<d+3)].mean() for d in np.arange(12,int(t*.9),1)]); i=int(pr.argmax()); o.append('%s %.4f at %.1f'%(nm,pr[i],13.5+i))
        print(R,fill,'beat',t,o,'| speed gives %.1f'%(.6547*t),flush=True)
weak(8,120,300,12,'all'); weak(8,120,300,30,'half'); weak(4,120,300,30,'all'); weak(8,240,560,3,'all')
