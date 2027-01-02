import subprocess,numpy as np,sys
P=[float(x) for x in sys.argv[1].split(',')]; S=float(sys.argv[2]); mus=np.r_[0,np.geomspace(.1,30,14)]; nus=np.r_[0,np.linspace(.2,1.4,7)]
for h in [float(x) for x in sys.argv[3].split(',')]:
    print('h',h)
    for tau in (1,.97,.9,.7,.3,-.3,-1):
        out=[]
        for a,b in ((0,.3),(.3,.36),(.36,.42),(.42,.46),(.46,.5)):
            best=(-9,)
            L=[P+[S,h,tau,mp,mm,a,b,0,n,km] for mp in mus for mm in (0,.2,.6) for n in nus for km in (0,1)]
            o=np.array(subprocess.run(['./bulk','k.txt','P'],input='\n'.join(' '.join('%.17g'%x for x in v) for v in L),capture_output=True,text=True).stdout.split(),float); em=(o>700).all(); o=np.where(o>700,-9,o); k=int(o.argmax()); out.append('   empty' if em else '%8.4f'%o[k])
        print('  tau %5.2f |'%tau,' '.join(out))
