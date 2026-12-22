import sys,os,re,collections
S=sys.argv[1]; c=collections.Counter()
for root,_,fs in os.walk(S+'/x'):
    for f in fs:
        d=open(os.path.join(root,f),'rb').read()
        for m in re.finditer(rb'obelisk-fold-study\.([A-Za-z0-9-]+)\.chatgpt\.site',d): c[m.group(1)]+=1
        for m in re.finditer(rb'([A-Za-z0-9-]+)\.chatgpt\.site',d): c[b'ANY:'+m.group(1)]+=1
open(S+'/handle.txt','wb').write(b'\n'.join(k for k in c if not k.startswith(b'ANY:')))
print({('fold' if not k.startswith(b'ANY:') else 'any', len(k)):v for k,v in c.items()}, len([k for k in c if not k.startswith(b'ANY:')]))
