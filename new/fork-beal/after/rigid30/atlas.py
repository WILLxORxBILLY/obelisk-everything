"""Self-contained plates. Derive every display from the replay files."""
import csv, json, shutil,sys
from pathlib import Path
from collections import Counter
import os
from playwright.sync_api import sync_playwright
from hashlib import sha256
def read(f):return json.loads(Path(f).read_text())
blocks=read('records.json');s=read('sections.json')
assert [len(t['words'])for t in blocks]==[154,157,793,150,750]
assert Counter(r[0]for r in s['spectra'])==dict(full=1,half=3,fractional=4032,nonaffine=60)
assert sum(row==[1]for row in s['grid'])==12
p={}
for t in blocks:
    assert sum(f for _,_,f,_ in t['words'])==6**t['sites']
    del t['native']
    assert len(t['shifts'])+1==4**(t['sites']+1)
    if t['sites']==4:p[t['name']]=[]
for r in csv.DictReader(open('peel.csv')):
    p[r['form']].append([int(r[x])for x in ('a','b','directions','plane_tests','passed')])
assert [sum(row[3]for row in pp)for pp in p.values()]==[178093,186249]
assert not any(r[-1]for a in p.values()for r in a)
del s['native']
c=Counter(r['axis']for r in csv.DictReader(open('sub/reject.csv')))
assert sum(c.values())==288
files=['profiles.json','odd.json','odd.log','terminal.log','records.json','sections.json','peel.csv','sub/reject.csv','cap/cases.json','planes/cases.json']
data=dict(blocks=blocks,s=s,p=p,hashes={f:sha256(Path(f).read_bytes()).hexdigest()for f in files})
import re,ast
terms=[]
for line in Path('terminal.log').read_text().splitlines():
    if line.startswith('block'):
        terms.append([])
        assert line.endswith('flat4 0')
    else:
        k,plane,z,w,b=map(int,re.findall('[0-9]+',line))
        assert z+w==6*plane and not b
        terms[-1].append([k,z,w,b])
assert len(terms)==5 and all(len(g)==3 for g in terms)
data['terminal']=terms
data['odd']=read('odd.json')
data['six']={}
for line in Path('odd.log').read_text().splitlines():
    if 'six-flat' in line:
        name,_,z,tail=line.split(' ',3)
        data['six'][name]=[int(z),*ast.literal_eval(tail.split(' weight')[0])]
data['profiles']=read('profiles.json')
assert len(data['profiles'])==125 and sum(x['test']=='unresolved'for x in data['profiles'])==110
assert all(len(x['h'])==1024 and x['attained']==sum(h.bit_count()for h in x['h'])for x in data['profiles'])
d=Path('atlas');d.mkdir(exist_ok=True)
dst=d/'index.html'
write='--write'in sys.argv
html=Path('view.html').read_text().replace('___PAYLOAD___',json.dumps(data,separators=(',',':')))
if write:dst.write_text(html)
assert dst.read_text()==html
with sync_playwright()as api:
    chromium=api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    page=chromium.new_page(viewport=dict(width=1152,height=830),device_scale_factor=1)
    err=[]
    page.on('pageerror',lambda e:err.append(str(e)))
    page.set_content(dst.read_text())
    assert not err,err
    def js(a):return page.evaluate(a)
    def capture(name):
        assert js('document.documentElement.scrollWidth <= innerWidth')
        img=page.screenshot(full_page=True)
        path=d/(name+'.png')
        if write:path.write_bytes(img)
        assert path.read_bytes()==img,name
    capture('sections')
    assert js('document.querySelectorAll("#stage button[data-cell]").length')==256
    page.locator('[data-cell="226"]').click()
    assert 'only 1'in page.locator('#detail').inner_text()
    def tab(i):page.locator('nav button').nth(i).click()
    tab(1);capture('spectrum')
    for a in [0,255,3855,4080,1,4095]:
        page.fill('#which',str(a))
        assert s['spectra'][a][0] in page.locator('#detail').inner_text()
    tab(2);capture('fibres')
    for i,block in enumerate(blocks):
        page.select_option('#name',str(i))
        assert js('document.querySelectorAll("#stage button[data-cell]").length')==len(block['shifts'])+1
        page.fill('#shift',str(len(block['shifts'])))
        assert js('document.querySelectorAll("#witness tbody tr").length')==2
        assert js('auditShift()')
    tab(3);capture('products')
    for i,form in enumerate(p):
        page.select_option('#form',str(i))
        page.fill('#trial',str(len(p[form])-1))
        assert 'rejected'in page.locator('#detail').inner_text()
        assert js('document.querySelectorAll("#stage tbody tr").length')==2
    tab(4);capture('allsize')
    for i,block in enumerate(blocks):
        page.select_option('#orbit',str(i))
        assert js('document.querySelectorAll("#proofGrid button").length')==(256 if block['sites']==3 else 64),(i,err,page.locator('#detail').inner_text()[:100])
        if block['sites']==3:
            page.click('#forward')
            assert page.input_value('#proof')=='1'
        page.locator('#proofGrid button').first.click()
        assert 'undefined' not in page.locator('#detail').inner_text()
    tab(5);capture('frontier')
    for i in (0,34,35,92,93,124):
        page.select_option('#profile',str(i))
        assert js('document.querySelectorAll("#chart button").length')==1024
        page.locator('#chart button').last.click()
        assert 'Word 1023' in page.locator('#status').inner_text()
    page.set_viewport_size(dict(width=350,height=760))
    for i in range(6):
        tab(i)
        assert js('document.documentElement.scrollWidth <= innerWidth'),i
    assert not err,err
    chromium.close()
print('PASS six static plates, offline desktop and 350 px, 256 fibres, 4096 error sets, 2811 shifts, 2978 terminal representatives, 125 profiles')
