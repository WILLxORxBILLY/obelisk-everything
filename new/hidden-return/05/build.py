"""Use the Report 04 instrument as the renderer for both generations of fixtures."""
from pathlib import Path
import csv,re,json
def get(name,base='data/'):return json.loads(Path(base+name+'.json').read_text())
data={p:get(p,'../04/data/') for p in ('menus','paths','plans','ledgers','clocks')}
data['memory']={r['rho']+'|'+r['t']:r for r in csv.DictReader(Path('../02/data/memory.csv').open()) if r['menu']=='switch'}
data['paths'].update(get('traces'));data['schedules']=get('schedules');data['device']=get('device')
for f in ['actor','odd','counter','tangent','rare']:
    data[f]=list(csv.DictReader(Path('data/'+f+'.csv').open()))
s=Path('../04/atlas.template.html').read_text()
def swap(x,y):
    global s
    assert x in s,x
    s=s.replace(x,y)
swap('Obelisk 04','Obelisk 05');swap('Report 04','Report 05')
swap('When can a controller undo?','How many seeds must survive?')
swap('Choose what the experiment can ask. Follow a released outcome and see how much memory a reversible machine must keep.',
     'One initial draw, fixed reversible actions. Explore why a finite list of legal questions can force unbounded preparation support.')
swap('</style>',Path('skin.css').read_text()+'</style>')
swap('<label>Future-test',"""<label id="probeLabel">Compare palette with<select id="probe"><option value="hidden">Private event · omitted</option><option value="neq">Required unequal edge</option><option value="unit">Pinned unit event</option></select></label>
<label>Future-test""")
swap('<div class="grid">','<section id="focus"><div id="scene"></div><p class="key" id="annotation"></p></section><div class="grid">')
swap('Physical state','State and clock')
swap('What did the last bit reveal?','What does final evidence change?')
swap("if(mode==='delay')$('kind').value='3';","""show('probeLabel',mode==='program');
 if(mode==='delay')$('kind').value='3';
 if(mode==='flag')$('kind').value='4';
 if(mode==='signs')$('kind').value='5';""")
s=re.sub(r"(\w+:\[')0([1-7]) · ",lambda m:m[1]+str(int(m[2])+5).zfill(2)+' · ',s)
swap('const menu={',"""const menu={
flag:['01 · Rare flags',{'2':'p = 1/2','3':'p = 1/3','4':'p = 1/4','6':'p = 1/6','8':'p = 1/8'}],
program:['02 · Counter',{halt:'Halt and reset',forever:'Unbounded run'}],
tangent:['03 · Zero test',{bad4:'False zero · 4',ok4:'Honest · 4',bad2:'False zero · 2',ok2:'Honest · 2',bad3:'False zero · 3',ok3:'Honest · 3',bad6:'False zero · 6',ok6:'Honest · 6'}],
signs:['04 · Joint law',{'3':'3 signs','5':'5 signs','7':'7 signs','9':'9 signs'}],
actor:['05 · Two targets',{held:'One shared actor',fresh:'Independent actors'}],""")
swap(" if(mode==='door'||mode==='bridge'){",Path('panels.js').read_text()+" if(mode==='door'||mode==='bridge'){")
swap("set('loop','');","set('loop','');show('focus',false);")
swap("set('schedule',mode==='pulse'?", """set('schedule', ['tangent','program','flag','signs'].includes(mode)?'The bit is a diagnostic on the illustrated slice. Time and bin together locate a point. The hidden event need not be a legal joint read.':mode==='pulse'?""")
swap("setup();\n</script>", "setup();\n</script>")
Path('atlas/index.html').write_text(s.replace('SOURCE_DATA',json.dumps(data,separators=(',',':'))))
