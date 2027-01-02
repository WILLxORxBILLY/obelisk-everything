import re,sys
for f in sys.argv[1:]:
    s=open(f,encoding='utf8').read(); print('#####',f)
    for m in re.finditer(r"(/-[-!].*?-/)|^((?:private |noncomputable |@\[[^\]]*\] )*(?:theorem|lemma|def|structure|inductive|abbrev|instance)\b.*?)(?=:= by|:=\n| := |\n\n|\nwhere|\n  \| )",s,re.S|re.M):
        t=' '.join((m.group(1) or m.group(2)).split()); print(('C ' if m.group(1) else 'T ')+t[:520])
