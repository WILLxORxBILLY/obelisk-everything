import json,sys,glob
for path in sys.argv[1:]:
    print("=====",path)
    for i,l in enumerate(open(path),1):
        try: r=json.loads(l)
        except Exception: continue
        if r.get('type')!='user': continue
        m=r.get('message',{})
        c=m.get('content')
        if isinstance(c,list):
            if any(x.get('type')=='tool_result' for x in c if isinstance(x,dict)): continue
            txt=' '.join(x.get('text','') for x in c if isinstance(x,dict) and x.get('type')=='text')
        else: txt=c or ''
        if r.get('isMeta') or txt.startswith('<system-reminder>') or 'Caveat:' in txt[:30]: continue
        if not txt.strip(): continue
        print(i, r.get('timestamp'), '|', txt[:int(sys.argv[0] and 700)].replace('\n',' / '))
        print()
