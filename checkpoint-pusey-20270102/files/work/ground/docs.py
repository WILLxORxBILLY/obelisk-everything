import re,sys
B=re.compile(r"\b(witness\w*|facts?|ties?|tied|couples?|hub|helpers?|asker|asks?|asked|asking|questions?|answers?|know\w*|left-?over|menus?|shares?|gaps?|fill\w*|worlds?|held|hold|holds|alone|learn\w*|chance)\b",re.I)
for f in sys.argv[1:]:
    s=open(f+'.lean').read(); print('##',f); h=0
    for m in re.finditer(r"/-[-!](.*?)-/",s,re.S):
        nxt=re.match(r"\s*(?:@\[[^\]]*\]\s*)?(?:open Classical in\s*)?(?:include[^\n]*\n)?(?:noncomputable )?(theorem|def|inductive|structure|abbrev) (\S+)",s[m.end():]); key=nxt.group(2) if (nxt and m.group(0).startswith('/--')) else 'H%d'%h
        if key.startswith('H') and not(nxt and m.group(0).startswith('/--')): h+=1
        if B.search(m.group(1)): print('-',key,':',' '.join(m.group(1).split())[:330])
