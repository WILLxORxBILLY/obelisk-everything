from concurrent.futures import ThreadPoolExecutor
import json
import re
from urllib.request import urlopen
from xml.etree import ElementTree

BASE = 'https://api.github.com/repos/the-omega-institute/'
terms = re.compile(r'resolvab|resolvability|2306.12416|soft.cover|atif|wyner|2609.19250|majidy|self.dual.css|automorphism.gates|noisy.parity|quadric.tower',re.I)
repos = ['trureturing','trureturing-pages','trureturing-research','trureturing-experiments','trureturing-live','mathesis','mathesis-catalog','mathesis-formalization','trureturing-source-theories','trureturing-books']
def read(url):
    with urlopen(url, timeout=14) as stream:
        return stream.read()
def repo(name):
    try:
        data = json.loads(read(BASE+name))
        branch = data['default_branch']
        tree = json.loads(read(BASE+name+'/git/trees/'+branch+'?recursive=1'))
        paths = [x['path'] for x in tree['tree'] if x['type']=='blob']
        hits = [x for x in paths if terms.search(x)]
        index = [x for x in paths if x.endswith(('catalog.json','research-index.json','research_index.json','sitemap.xml'))]
        return name, branch, tree['sha'], data['pushed_at'], len(paths), tree.get('truncated'), hits, index[:12]
    except Exception as error:
        return name,str(error)
with ThreadPoolExecutor(max_workers=5) as pool:
    for result in pool.map(repo,repos):
        print(json.dumps(result),flush=True)
try:
    raw = read('https://the-omega-institute.github.io/trureturing-pages/sitemap.xml')
    root = ElementTree.fromstring(raw)
    urls = [e.text for e in root.iter() if e.tag.endswith('}loc')]
    print('sitemap',len(urls),[u for u in urls if terms.search(u)])
except Exception as error:
    print('sitemap',error)
