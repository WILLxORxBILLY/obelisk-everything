"""Locate two accepted leaves, a root regression and family-7 entry. No C values are proof."""
from pathlib import Path
import tempfile, subprocess, sys, os
from fractions import Fraction as Q
if not __debug__:
    raise RuntimeError("Assertions required")
path = Path(sys.argv[1]).resolve()
with open('source.sha256') as f:
    import hashlib
    for line in f:
        digest,name=line.split()
        assert digest==hashlib.sha256((path/name).read_bytes()).hexdigest()
s=(path/'bulk.c').read_text()
s='static int saved;static long probes; static double args1[8];\n'+s
def rep(a,b):
 global s
 assert s.count(a)==1,a
 s=s.replace(a,b)
rep('if(bb>res){res=bb;',r'''if(bb>res){res=bb;
 if(cn==4&&res>=TOL&&!mode){
  int ki=0;
  for(int j_=1;j_<128;j_++)if(val[j_]-bm*gv[j_]<val[ki]-bm*gv[ki])ki=j_;
  if(gv[ki]<-.011) {
   saved=1;
   args1[0]=ki;args1[1]=fam;args1[2]=kind;args1[3]=s;args1[4]=bm;args1[5]=gv[ki];args1[6]=res;args1[7]=TOL;
  }
 }
''')
rep('int*fpo){ const double*lo=c->lo,', 'int*fpo){probes++;saved=0;const double*lo=c->lo,')
rep('if(!bad)return 1;',r'''if(!bad){
 if(saved){for(int j_=0;j_<8;j_++)printf("%a ",args1[j_]);printf("\n");
 for(int j_=0;j_<7;j_++)printf("%a %a ",lo[j_],hi[j_]);printf("\n%d %ld\n",c->dep,probes);exit(0);}
 return 1;
}''')
rep('else if(kind==7){double p2=',r'''else if(kind==7){
 if(PT&&mup==16&&mum==0&&s==1){printf("family7\n");exit(0);} double p2=''')
rep('sinit();FILE*f=',r'''if(argc==1){printf("%a\n",rootr(31./32,7932984984338431./2305843009213693952.)*(1+1e-9));return 0;}
  sinit();FILE*f=''')
with tempfile.TemporaryDirectory(dir='.') as tmp:
    work=Path(tmp).resolve()
    def run(*cmd,inp=None):
        env=os.environ.copy()
        for key in "VR NEWR MAXC PRD PD0 PD1 PB0 PB1 CVM VERB".split():
            env.pop(key,None)
        return subprocess.run(cmd,input=inp,text=True,capture_output=True,
                              cwd=work,check=True,env=dict(env,OMP_NUM_THREADS="1")).stdout
    (work/'probe.c').write_text(s)
    (work/'zero.idx').write_text('0\n')
    run("gcc","-O3","-fno-fast-math","-ffp-contract=off","-fopenmp","-o","probe","probe.c","-lm")
    r=Q(float.fromhex(run('./probe').strip()))
    Z=Q(7932984984338431,2305843009213693952)
    assert Q(31,128)<r<Q(31,96) and 3*r**4-Q(31,32)*r**3+Z<0
    print("rootr pad fails at",r,"exact residual",3*r**4-Q(31,32)*r**3+Z)
    for tag in ('23_200','3_20'):
        run(sys.executable,'-B',path/'prepbulk.py',path/f'kernel_{tag}.json','k','.02','.02','.65','1.35')
        out=run('./probe','k','@zero.idx','1','20')
        assert out.split()==Path(tag+'.hex').read_text().split(), out
        print(tag,'hit at depth and cell call',out.splitlines()[-1])
        # Degenerate test box controls only entry into the branch. Not the frozen box in the proof.
        command="0.6875 0.1318359375 0 0.6875 0.1318359375 0 1.47265625 0 1 16 0 0 0.08952254641909815 0\n"
        assert run('./probe','k','P',inp=command).strip()=='family7'
        print(tag,'P reached family 7 with mu+ = 16')
