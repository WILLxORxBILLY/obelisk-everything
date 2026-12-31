"""Embed algebraic source, decimal display arrays, and the interaction code, fully offline."""
import sys,json
import numpy as np
from sympy import sympify
from pathlib import Path

def build():
    data={p.stem:json.loads(p.read_text()) for p in map(Path,['certificates/seven.json','certificates/breaks.json'])}
    def convert(M):
        return [[float(sympify(x)) for x in row] for row in M]
    K=convert(data['seven']['K'])
    data['values']=dict(K=K,psi=[convert(row['preparations']) for row in data['seven']['labels']])
    m=np.array(K)
    data['spectra']=[]
    for i in range(3):
        if i==1:m[2:,4]=0
        if i==2:m[2:4,2:4]=0;m[4:6,:2]=0
        data['spectra'].append(np.linalg.eigvalsh(m.T@m)[::-1].round(10).tolist())
    s=Path('atlas.in').read_text().replace('__PAYLOAD__',json.dumps(data,separators=(',',':'))).replace('__SCRIPT__',Path('atlas.js').read_text())
    if '--write' in sys.argv:Path('index.html').write_text(s)
    assert Path('index.html').read_text()==s
    print('Offline atlas rebuilt including signed matrices and display spectra')
if __name__=='__main__':build()
