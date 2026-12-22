"""Recover rendered prose blocks from the captured MediaWiki parse HTML (not wikitext offsets)."""
import gzip,json,re
from pathlib import Path
from bs4 import BeautifulSoup
D=Path(__file__).resolve().parent
def read_raw(name): return json.loads(gzip.decompress((D/'raw'/f'{name}.json.gz').read_bytes()))
def blocks(i):
    parsed=read_raw(f'html{i:02}')['parse']; soup=BeautifulSoup(parsed['text'],'html.parser')
    for e in soup.select('sup.reference, .mw-editsection, table, nav, style, script, figure, .reflist, .references, .navbox, .metadata'): e.decompose()
    data=[]
    for e in soup.select('p, li, dd'):
        if e.find(['p','li','dd']) or e.find_parent(['table','nav','figure']): continue
        text=re.sub(r'\s+',' ',e.get_text()).strip()
        if text: data.append(text)
    return data
