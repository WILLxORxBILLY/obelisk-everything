from base64 import b64encode
from pathlib import Path
import json,sys,os,shutil
def read(name):return Path(name).read_text()
def obj(name,**k):return json.loads(read(name+'.json'),**k)
f=obj('inputs/fixture')
D=dict(F=f['words'],U=f['groups'],I=f['index'],fixed=f['fixed'],plans=obj('data/trace')['plans'],
       cycles=obj('data/cycles'),front=obj('data/front'),scale=obj('data/sizes',parse_int=str))
html=read('web/page.in')
for k,v in dict(CSS=read('web/style.css'),HERO=b64encode(Path('web/studio.jpg').read_bytes()).decode(),
  THREE=read('vendor/three.min.js'),DATA=json.dumps(D,separators=(',',':')),MESH=read('model/mesh.json'),
  CAD=read('web/cad.js'),APP=read('web/app.js')).items():
    assert html.count('@'+k+'@')==1
    html=html.replace('@'+k+'@',v)
p=Path('index.html')
if '--write'in sys.argv:p.write_text(html)
assert p.read_text()==html
print('Independent offline atlas',p.stat().st_size)
if '--render'not in sys.argv:sys.exit()
from playwright.sync_api import sync_playwright
from PIL import Image
out=Path(os.environ.get('PLATES','figures'));out.mkdir(exist_ok=True,parents=True)
with sync_playwright()as pl:
    opt=dict(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),headless=True)
    errors=[];files=[]
    for mode in ('gl','cpu'):
        args=['--no-sandbox','--disable-dev-shm-usage']+(['--enable-unsafe-swiftshader','--use-gl=angle','--use-angle=swiftshader']if mode=='gl'else['--disable-webgl'])
        b=pl.chromium.launch(args=args,**opt)
        w=1390 if mode=='gl'else 375
        a=b.new_page(viewport={'width':w,'height':1000},device_scale_factor=1.6 if mode=='gl'else 1,offline=True)
        a.on('pageerror',lambda e:errors.append(str(e)))
        a.set_content(html);a.wait_for_timeout(180)
        js=a.evaluate
        assert not errors,errors
        def shot(i,key):
            path=out/(i+'.png')
            a.locator('#'+key).screenshot(path=path,timeout=10000);files.append(path)
        if mode=='gl':shot('01-bench','bench')
        a.click('#live');js("document.getElementById('explode').value=68;orbit()")
        assert not errors,errors
        print('CAD mode',mode,js("$('viewtype').textContent"),flush=True)
        assert ('CPU'in js("$('viewtype').textContent"))==(mode=='cpu')
        if mode=='gl':shot('02-assembly','bench')
        a.click('#modules button:nth-child(4)');a.click('#home');a.click('#live')
        a.select_option('#policy','25');a.click('#longest')
        assert js('film.length')==38
        if mode=='gl':shot('03-path','trace')
        a.check('#ready');js('seek(film.length-1)')
        assert js('frame.code')==1960 and js('film.length')==39
        a.uncheck('#ready')
        a.click('#points button:nth-child(2)');a.click('#load')
        assert js('film.length')==40
        a.click('#denied');assert js('frame.trit')==0
        a.click('#twin');assert js('word')=='AABC'
        a.click('#none');a.click('#floor')
        a.click('#full');a.click('#collision')
        if mode=='gl':
            js('bounds(22)')
            for n,k in enumerate(['bounds','fibres','bill','access'],4):shot('0'+str(n)+'-'+k,k)
            assert js("""()=>{for(let p in pol){$('policy').value=p;for(let w of [0,44,235,808,819]){
            $('word').value=w;scene();if(frame.mode!='VIEW')return false;
            seek(film.length-1);if(frame.code!==2780)return false}}
            for(let k=0;k<21;k++){$('B').value=k;bill()}return true}""")
        else:
            for t in [375,320,640,980]:
                a.set_viewport_size(dict(width=t,height=880));a.wait_for_timeout(250)
                assert js('document.body.scrollWidth')<=t,(t,js('document.body.scrollWidth'))
        assert not errors,errors
        b.close()
    sheets=[Image.open(x).convert('RGB')for x in files]
    sheets[0].save(out/'Plates.pdf',save_all=True,append_images=sheets[1:],resolution=144,quality=94)
    print('PASS offline controls, mobile and desktop, seven plates')
