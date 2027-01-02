import sys, os, shutil, tempfile
W=sys.argv[1]; sys.path.insert(0, W+'/tools'); os.chdir(W)
t=open(W+'/tools/selftest.py',encoding='utf8').read(); t=t[:t.index("res = [run(('an undamaged copy'")]
g={'__file__':W+'/tools/selftest.py','__name__':'dry'}; exec(compile(t,'selftest','exec'),g)
bad=0
with tempfile.TemporaryDirectory() as d0:
    b=os.path.join(d0,'a'); shutil.copytree(W,b,ignore=shutil.ignore_patterns('*.webp','*.stl','*.step','*.glb','__pycache__'))
    for n,f,e in g['FAULTS']:
        d=os.path.join(d0,'c'); shutil.copytree(b,d)
        for k in ('models','stills'):
            for q in os.listdir(os.path.join(W,k)):
                p=os.path.join(d,k,q)
                if not os.path.lexists(p): os.symlink(os.path.join(W,k,q),p)
        try: f(d)
        except Exception as x: bad+=1; print('CANNOT',n,type(x).__name__,x)
        shutil.rmtree(d)
print(len(g['FAULTS']),'faults,',bad,'cannot be planted')
