import json,sys,pathlib
r=json.load(open('work/local.json'))
for arg in sys.argv[1:]:
 k,_,extra=arg.partition(':');x=r[k];p=pathlib.Path(x['source']);s=p.read_text(errors='replace').splitlines()
 print(k,x['title'],len(s),p)
 if not extra:print(x['statement'],x['scope']);continue
 l,_,n=extra.partition(',');a=int(l or x['line'])-1
 print('\n'.join(s[a:a+int(n or 22)]))
