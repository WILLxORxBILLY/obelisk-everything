"""Build offline interactive and static views from the two signed native panels."""
import subprocess as sp
from pathlib import Path
root=Path(__file__).resolve().parent
def render():
    html=(root/'page.in').read_text().replace('/*ENGINE*/',(root/'engine.js').read_text()).replace('/*DATA*/',(root.parent/'native/evidence/counts.json').read_text().strip())
    svg=sp.check_output(['node','-e',"console.log(require('./engine.js').diagram(5,[3,3,2,2]))"],cwd=root)
    return {'index.html':html.encode(),'count.svg':svg}
if __name__=='__main__':
    for p,v in render().items():(root/p).write_bytes(v)
