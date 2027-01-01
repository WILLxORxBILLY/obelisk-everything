import json,re,base64,subprocess
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=root/'src'
M='https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/'
B='https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/'
papers=re.findall(r'\[TeX\]\(([^)]+)\)',(root/'papers.md').read_text())
def links(text):
    return re.sub(r'P(\d+)#L',lambda m:papers[int(m[1])-1]+'#L',text.replace('"M/','"'+M).replace('"B/','"'+B))
images=[('data:image/jpeg;base64,'+base64.b64encode(p.read_bytes()).decode() if p.exists() else '') for p in [root/'plates'/f'{i}.jpg' for i in range(8)]]
html=links((src/'layout.html').read_text()).replace('__POLICY__',(root/'evidence/policy.json').read_text()).replace('__LIB__',(src/'three.min.js').read_text()).replace('__DATA__',(root/'evidence/summary.json').read_text()).replace('__PARTS__',(root/'cad/mesh.json').read_text()).replace('__CODE__',links((src/'view.js').read_text())).replace('__STILLS__',json.dumps(images))
report=subprocess.check_output(['pandoc','-f','gfm','-t','html5','--wrap=none',str(root/'README.md')]).decode()
def embedded(m):
    rel=m.group(1)
    if rel=='Atlas.html':return 'href="#deck"'
    if rel.startswith('https:') or rel.endswith('.step'):return m[0]
    f=root/rel
    if not f.is_file():return m[0]
    return 'download="'+f.name+'" href="data:application/octet-stream;base64,'+base64.b64encode(f.read_bytes()).decode()+'"'
report=re.sub('href="([^"]+)"',embedded,report)
(root/'Atlas.html').write_text(html.replace('__REPORT__','<p style="font:14px system-ui">Evidence links download embedded files. The STEP assembly and linked folders are available in the complete archive.</p>'+report))
