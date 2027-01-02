import json, os
h = os.path.dirname(os.path.abspath(__file__))
def js(f): j = json.load(open(f)); return j['classes'], j['labelled_codes']
for p in ['d6+d6+d6+d6+e7+e7', 'd4+d4+d4+d4+d8+d8+d10']:
    cls = lab = 0; parts = 0; pieces = 0; subs = 0
    for i in range(400):
        f2 = f'{h}/main2/{p}.{i}.done'
        if os.path.exists(f2): c, l = js(f2[:-5] + '.json'); cls += c; lab += l; parts += 1; continue
        ok = 0
        for t in range(10):
            j = i + 400 * t; f3 = f'{h}/main3/{p}.{j}.done'
            if os.path.exists(f3): c, l = js(f3[:-5] + '.json'); cls += c; lab += l; ok += 1; continue
            sd = [s for s in range(10) if os.path.exists(f'{h}/main4/{p}.{j}.{s}.done')]
            for s in sd: c, l = js(f'{h}/main4/{p}.{j}.{s}.json'); cls += c; lab += l
            subs += len(sd); ok += (len(sd) == 10)
        pieces += ok; parts += (ok == 10)
    print(f'{p}: parts complete {parts}/400; classes so far {cls}; labelled codes so far {lab:.0f}; (finished sub-pieces at dimension 4: {subs})')
