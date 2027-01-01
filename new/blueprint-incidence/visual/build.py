from pathlib import Path
import json
import subprocess

ROOT=Path(__file__).resolve().parent

def render():
    data=json.loads((ROOT.parent/'evidence/local.json').read_text())
    html=(ROOT/'page.in').read_text()
    for name, value in [('DATA',json.dumps(data,separators=(',',':'))),
                        ('ENGINE',(ROOT/'engine.js').read_text()), ('UI',(ROOT/'ui.js').read_text())]:
        html=html.replace('__'+name+'__', value)
    code="""const e=require('./engine.js')
    console.log(e.plate(require('../evidence/local.json'),e.fixture('mixed',6),1,0))"""
    svg=subprocess.check_output(['node','-e',code],cwd=ROOT,text=True)
    plot=code.split('console.log')[0]+'''
    let z=e.solve(require('../evidence/local.json'),e.fixture('mixed',6),1)
    console.log(e.scaling(z,64))'''
    scale=subprocess.check_output(['node','-e',plot],cwd=ROOT,text=True)
    return {'index.html':html,'incidence.svg':svg,'scaling.svg':scale}

if __name__=='__main__':
    for path, data in render().items():
        (ROOT/path).write_text(data)

