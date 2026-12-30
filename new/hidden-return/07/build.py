from pathlib import Path
import json,re
old=Path('../06/atlas/index.html').read_text()
start,tail=old.split('const DATA=')
doc,js=tail.split(';\nconst $=')
data=json.loads(doc)
def load(name):return json.loads(Path('data',name+'.json').read_text())
data['paths'].update(load('paths'))
for name in ('series','echo','seams','aligned','clocks','ports','stats'):data[name+'7']=load(name)
start=start.replace('Report 06','Report 07').replace('Obelisk 06','Obelisk 07').replace('What can one wait remember?','Can every finite test pass?')
start=start.replace('Choose a first date and move the second read. A single reversible clock can check a computation at every depth.',
    'One recurrent entrance, one wait, two releases. Close a finite window and see exactly where its answers change.')
start=start.replace('</style>','''#topics{margin-top:11px}
#topics button:nth-child(n+6){border-color:#ccd7d8;font-weight:500}
#topics button.on{font-weight:700}#price{font-size:29px}
#summary #bill{background:#123d47}#scene b{font-variant-numeric:tabular-nums}
@media(max-width:560px){#topics button:nth-child(n+6){display:none}#live{width:auto}nav .row{flex-wrap:wrap}#summary>div{padding:14px}}
</style>''')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+5).zfill(2)+' ·',js)
js=js.replace("const menu={","""const menu={
echo:['01 · Recurrent test',{'3':'Close after three','5':'Close after five',open:'Exact open window',five:'Five names · open'}],
seam:['02 · Phase seam',{'1':'One date','3':'Three dates','5':'Five dates'}],
menu7:['03 · Two probes',{tight:'At the limit',loose:'Below the limit',bad:'Ask for too much',negative:'Negative endpoint'}],
clock7:['04 · Flat window',{'20':'2 dates · first word','21':'2 dates · second word','40':'4 dates · first word','41':'4 dates · second word','80':'8 dates · first word','81':'8 dates · second word'}],
ports:['05 · Undo ports',{'1':'One shared return','2':'Two return names','4':'Four distinct returns'}],""")
js=js.replace(" if(mode==='clock')$('kind')"," if(['echo','seam'].includes(mode))$('kind').value='5';\n if(mode==='clock7')$('kind').value='80';\n if(mode==='clock')$('kind')")
js=js.replace("value=mode==='delay'?5:", "value=mode==='echo'?5:mode==='ports'?1:mode==='delay'?5:")
js=js.replace(" if(mode==='clock'){",Path('panels.js').read_text()+" if(mode==='clock'){")
html=start+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
