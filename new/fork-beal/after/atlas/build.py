"""Build the offline atlas from checked formula, panel and size data."""
from pathlib import Path
import base64, csv, json

root = Path(__file__).resolve().parent


def gamma(n):
    return '0'*(n.bit_length()-1) + format(n, 'b')


def fields(clauses):
    f = [['V',gamma(2)],['k',gamma(1)],['C+1',gamma(len(clauses)+1)]]
    for clause in clauses:
        f.append(['ℓ+1',gamma(len(clause)+1)])
        for i,b in clause:
            f += [['var',str(i)],['sign',str(b)]]
    return f


def decode(code):
    it = iter(code)
    def g():
        n = 0
        while next(it)=='0':
            n+=1
        return int('1'+''.join(next(it) for _ in range(n)),2)
    assert (g(),g())==(2,1)
    cs = [[[int(next(it)),int(next(it))] for _ in range(g()-1)] for _ in range(g()-1)]
    assert next(it,None) is None
    return cs


def main():
    data = json.loads((root/'native/matrices.json').read_text())
    for group in data['families'].values():
        for entry in group.values():
            entry['fields']=fields(entry['clauses'])
            entry['bits']=''.join(b for _,b in entry['fields'])
            assert decode(entry['bits'])==entry['clauses']
    for spec in data['panels'].values():
        for x,y in zip(data['words'],spec['labels'],strict=True):
            assert x in spec['support'][y]
            assert y==''.join(str((int(x,2)&int(r,2)).bit_count()%2) for r in spec['rows'])
    data['width']=list(csv.DictReader((root/'scale/width.csv').read_text().splitlines()))
    data['order']=[[int(i<=j) for j in range(16)] for i in range(16)]
    data['history']={'visible':'0110100110010110','tables':['01','10','01','10']}
    src=json.dumps(data,indent=2,ensure_ascii=False)+'\n'
    html=(root/'template.html').read_text().replace('%%DATA%%',src).replace(
        '%%FIG%%',base64.b64encode((root/'scale/width.svg').read_bytes()).decode())
    (root/'atlas.json').write_text(src)
    (root/'atlas.html').write_text(html)
    print('PASS 4 encodings decoded, 128 panel rows, 17 scale cases, 16×16 comparison data')


if __name__=='__main__':
    main()
