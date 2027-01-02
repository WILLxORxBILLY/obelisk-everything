# python3 some.py ATLAS word,word   run only the planted faults whose name holds one of the words
import sys, os
W=sys.argv[1]; words=sys.argv[2].split(','); sys.path.insert(0,W+'/tools'); os.chdir(W)
t=open(W+'/tools/selftest.py',encoding='utf8').read(); i=t.index("res = [run(('an undamaged copy'")
g={'__file__':W+'/tools/selftest.py','__name__':'some'}; exec(compile(t[:i],'selftest','exec'),g)
print(g['run'](('an undamaged copy',None,'')))
for f in g['FAULTS']:
    if any(w in f[0] for w in words): print(g['run'](f))
