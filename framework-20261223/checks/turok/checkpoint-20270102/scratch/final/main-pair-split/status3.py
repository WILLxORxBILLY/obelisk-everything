import json, glob, os
h=os.path.dirname(os.path.abspath(__file__))
for p in ['d6+d6+d6+d6+e7+e7','d4+d4+d4+d4+d8+d8+d10']:
    cls=lab=0; full=0; pieces=0
    for i in range(400):
        f2=f'{h}/main2/{p}.{i}.done'
        if os.path.exists(f2):
            j=json.load(open(f2[:-5]+'.json')); cls+=j['classes']; lab+=j['labelled_codes']; full+=1; continue
        ok=0
        for t in range(10):
            f3=f'{h}/main3/{p}.{i+400*t}.done'
            if os.path.exists(f3):
                j=json.load(open(f3[:-5]+'.json')); cls+=j['classes']; lab+=j['labelled_codes']; ok+=1
        pieces+=ok; full+=(ok==10)
    print(f'{p}: parts complete {full}/400 (plus {pieces} of the finer pieces); classes so far {cls}; labelled codes so far {lab:.0f}')
