"""Check mathematical model, actual display interactions, print bounds and no network."""
from pathlib import Path
import argparse,json,re,shutil,sys,xml.etree.ElementTree as ET
sys.dont_write_bytecode=True
from build import HERE,build

TEST=r"""()=>{
 test(eq(oneTrial,[0,0,0,0]),'single comparison');
 for(const k of [0,1,2,3]){
  const q=queries(k);
  test(!collision(outcomes(k,q))&&!!collision(outcomes(k,q.slice(1))),'comparison count '+k);
 }
 test(eq(frontier.map(a=>[a.first,a.allTrees]),[[0,0],[6,768],[6,6912]]),'Adaptive tree count');
 for(const m of all)for(const f of ['E','U']){
   const a=minimal(f,m);
   test(a.work.length===(pop[m]===1?1:3),'Effective minimum');
 }
 $('minStep').value='1';$('minStep').onchange();
 test($('minOutcome').textContent.includes('identical'),'First branch');
 $('minStep').value='2';$('minStep').onchange();
 test($('minOutcome').textContent.includes('one launch'),'Reuse');
 let count=0;
 for(const frame of ['E','U'])for(const m of all)for(const route of routes){
   const result=active(frame,m,route);
   test(result.ok===(route==='live'||route==='restored'||route==='split'),'Guard '+m+' '+route);
   if(result.ok)test(result.u===+(frame==='U'),'Frame');
   count++;
 }
 for(let i=0;i<256;i++) test(partial('E',255,i)===partial('U',255,i),'Frame at '+i);
 const codes=new Set();
 for(let a=1;a<64;a++)for(let y=1;y<16;y++){
    test(trace(gf(a,gf(y,y)))<2,'Trace');
    codes.add(gf(a,y)*16+y);
 }
 test(codes.size===945,'Distinct codes');
 let samples=0;
 for(const m of masks(2))for(const frame of ['E','U'])for(const p of ['I','II'])for(const b of [0,1])for(const route of routes){
  const a=process(p,frame,b,m,route,true),c=process(p,frame,b,m,route,false);
  test(eq(a.windows.slice(0,3),c.windows)&&a.go===c.go,'prefix');
  if(a.auth.ok){
    const go=+(p==='I')^+(frame==='U')^b;
    test(a.go===go&&a.phase===(go?4:1)&&c.phase===1,'Activation');
    const v=p==='I'?[0,12,48,0,36,36,228,648,120,780]:[0,0,36,0,36,0,120,540,120,780];
    test(a.windows.every((w,i)=>w.result===(go||i<3?v[i]:null)),'Fold');
  }else test(!a.phase&&!a.go&&a.windows.every(w=>w.result===null),'refusal');
  samples++;
 }
 $('sites').children[1].click();test(S===3&&$('minOutcome').textContent.includes('extra turn'),'New set');
 $('known').value='no';$('known').onchange();test(val('reads')==='3','Unknown subset size');
 $('reads').value='2';$('reads').onchange();test($('overlap').textContent.includes('Ambiguity'),'Two rows');
 $('reset').click();$('hard').click();test($('trace').textContent.includes('Refuse'),'Clone');
 $('advance').click();test(stage===4,'Undo');$('back').click();test(stage===3,'Back');
 $('swap').click();test(val('issue')==='run','Suffix');
 $('schedule').querySelector('[data-window="9"]').click();test(cursor===9,'Window 10');
 $('schedule').querySelector('[data-window="3"]').click();
 $('reset').click();panel('twins');
 const scored=sum(Object.keys(fixtures).map(k=>replay(k).scored));
 return scored+' native fixture bits, 28 minimum runs, '+count+' aperture cases, '+samples+' prefix/suffix pairs and '+codes.size+' observer codes passed';
}"""
# Eighth arm skips the first slot entirely. Its observed trace equals the zero launch.
RACE=r"""()=>['E','U'].map(f=>[...routes,'omit'].flatMap(r=>{
  const a=active(f,3,r);
  return [+a.ok,a.u,...a.bits.split('').map(Number),...a.trials.flatMap(t=>t.lanes.map(l=>l.hit)),...a.trials.flatMap(t=>banks[f].map(v=>B(v,t.value))),...seq(32,()=>0)];
}))"""
def races(page):
    for i,expected in enumerate(page.evaluate(RACE)):
        source=(HERE.parent/'native'/f'Race{i}.obl').read_text()
        values=json.loads(re.search(r'other\(observed,(\[[0-9,]+\])\)',source)[1])
        assert expected==values, (i,[(j,x,y) for j,(x,y) in enumerate(zip(expected,values)) if x!=y][:8])
    print('Two native race fixtures matched, eight routes in each')

BOUNDS=r"""()=>{
 const errors=[];
 if(document.documentElement.scrollWidth>innerWidth)errors.push('page overflow '+innerWidth);
 for(const svg of document.querySelectorAll('svg')){
   if(!svg.getClientRects().length)continue;
   const rect=svg.viewBox.baseVal,texts=[...svg.querySelectorAll('text')];
   for(const [i,t] of texts.entries()){
     const a=t.getBBox();
     if(a.x<rect.x||a.y<rect.y||a.x+a.width>rect.x+rect.width||a.y+a.height>rect.y+rect.height)errors.push('outside '+t.textContent);
     for(const u of texts.slice(i+1)){
       const b=u.getBBox();
       if(a.x<b.x+b.width&&b.x<a.x+a.width&&a.y<b.y+b.height&&b.y<a.y+a.height)
         errors.push(t.textContent+' overlaps '+u.textContent);
     }
   }
 }
 return errors
}"""
def browser(html,dest):
    from playwright.sync_api import sync_playwright
    errors=[]
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        q=b.new_page(viewport={'width':1180,'height':960},offline=True)
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.on('request',lambda r:errors.append(r.url))
        q.set_content(html)
        assert not errors,errors
        print(q.evaluate(TEST))
        races(q)
        if dest:
            dest.mkdir(parents=True,exist_ok=True)
            for n in ['twins','aperture','capture','feedback']:
                q.evaluate('panel',n)
                q.locator('#'+n).screenshot(path=str(dest/(n+'.png')))
        for width in [320,360,390,580,750,840,1024,1280]:
            q.set_viewport_size({'width':width,'height':950})
            for n in ['aperture','capture','feedback','twins']:
                q.evaluate('panel',n)
                errors.extend(q.evaluate(BOUNDS))
            if dest and width==390:q.screenshot(path=str(dest/'phone.png'))
        q.emulate_media(media="print")
        errors.extend(q.evaluate(BOUNDS))
        pdf=q.pdf(prefer_css_page_size=True,print_background=True)
        assert len(re.findall(rb"/Type\s*/Page\b",pdf))==4,'Expected four pages'
        if dest:(dest/'plates.pdf').write_bytes(pdf)
        b.close()
    assert not errors,errors[:12]
    print('Offline simulation, controls, eight widths and four print pages passed')

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--browser',action='store_true')
    parser.add_argument('--snapshots',type=Path)
    args=parser.parse_args()
    files=build(False)
    for name,s in files.items():
        assert (HERE/name).read_bytes()==s.encode(),name
        if name.endswith('.svg'):
            ET.fromstring(s)
            assert files['index.html'].count(s)==1
    print('Standalone HTML and four vector plates reproduced')
    if args.browser or args.snapshots:browser(files['index.html'],args.snapshots)
