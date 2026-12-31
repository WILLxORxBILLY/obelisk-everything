"""Rebuild atlas, replay actual registers, test controls and check plate layout."""
from pathlib import Path
import argparse,re,shutil,sys,xml.etree.ElementTree as ET
sys.dont_write_bytecode=True
from build import HERE,build

TEST=r"""()=>{
 requireOK(eq(L.triangle,cells)&&eq(L.schedule,schedule)&&eq(M,L.matrix),'Basis');
 columns(M).forEach((c,i)=>requireOK(eq(recover(c),unit(i)),'Inverse '+i));
 let count=0;
 function test(T,R){
   const X=experiment(T,R);
   let H=lifted(delta(T,R));
   for(let t=1;t<=4;t++){
     H=adjacent(H);
     requireOK(eq(H,lifted(delta(X.trajectory[t],X.reference[t])))&&sum(X.trajectory[t])===denominator(t),'Walk');
   }
   for(const b of [0,1]){
     const K=replay(X,b);count++;
     requireOK(K===1+(!!X.decoded[4]^b),'Command');
   }
 }
 for(const [key,[label,T,R]] of Object.entries(gallery)){
   choose(key);test(T,R);
   $('step').click();$('samples').querySelector('button[data-n="4"]').click();
   requireOK(now===4&&cut===1,'Scheduled selection');
   $('finish').click();requireOK(!$('history').hidden,'Decode panel');
   for(const i of seq(10)){
     $('record').querySelector('[data-index="'+i+'"]').click();
     requireOK(masked.size===1&&masked.has(i)&&$('recoveryStats').textContent.includes('9 / 10'),'Drop row');
     $('all').click();
   }
   if(['odd','far','I'].includes(key))requireOK(eq(margins(state.trajectory[4]),margins(state.reference[4])),'Odd band');
   if(key==='far')requireOK(eq(state.d,unit(7,3)),'Third tap');
   if(key==='corner')requireOK(eq(state.d,plus(unit(8),unit(9,4))),'Late arrival');
 }
 for(const j of seq(10))for(const v of [1,-1])test(plus(base,square(unit(j,v))),base);
 choose('base');$('plus').click();requireOK(eq(state.decoded,unit(0)),'Edit');
 $('minus').click();requireOK(eq(state.T,base),'Reverse edit');
 choose('I');requireOK(record(state,1,'duplicate').windows[1].scalar===0,'XOR duplicate');
 choose('II');
 const expected=[[0,33,1,1,2],[0,0,0,0,0],[0,17,1,0,0],[0,0,0,0,0],[0,0,2,0,0],[0,33,1,1,2]];
 [...$('mode').options].forEach(({value},i)=>{
   $('mode').value=value;$('mode').onchange();
   const {windows,K}=record(state,1,value),{scalar,id,count,bit}=windows[1];
   requireOK(eq([scalar,id,count,bit,K],expected[i]),'Mode '+value);
 });
 $('bit').value='0';$('bit').onchange();
 requireOK(record(state,0,'live').K===1,'Private response');
 $('reset').click();$('run').click();requireOK($('verdict').classList.contains('good'),'Replay button');
 const guarded=['Guarded','Rewire','Decoy'].map(key=>scan(key));
 requireOK(eq(guarded.map(a=>a.rows[1].id),[33,17,0]),'Fixed bank');
 requireOK(guarded.every(a=>eq(a.rows.map(r=>r.value),[0,0,36,0,36,0,120,540,120,780])),'Same values');
 $('guardMode').value='Rewire'; $('guardMode').onchange();
 $('earlier').click(); $('later').click();
 requireOK(+$('scrub').value===2 && $('scanEnd').textContent.includes('Refused'),'Stepping');
 return count+' full loader, register and undo tests passed';
}"""
BOUNDS=r"""()=>{
 const errors=[];
 if(document.documentElement.scrollWidth>innerWidth)errors.push('page overflow '+innerWidth);
 for(const svg of document.querySelectorAll('svg')){
   if(!svg.getClientRects().length)continue;
   const rect=svg.viewBox.baseVal,texts=[...svg.querySelectorAll('text')];
   for(const [i,t] of texts.entries()){
     const a=t.getBBox();
     if(a.x<0||a.y<0||a.x+a.width>rect.width||a.y+a.height>rect.height)errors.push('outside '+t.textContent);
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
        if dest:
            dest.mkdir(parents=True,exist_ok=True)
            q.evaluate('panel','contacts')
            q.locator('#guardCard').screenshot(path=str(dest/'guard.png'))
            for n in ['walk','history','contacts','restore']:
                q.evaluate('panel',n)
                q.locator('#'+n).screenshot(path=str(dest/(n+'.png')))
        for width in [320,360,390,580,750,840,1024,1280]:
            q.set_viewport_size({'width':width,'height':950})
            for n in ['history','contacts','restore','walk']:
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
    print('Offline register replay, controls, eight widths and four print pages passed')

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
    print('Tape, standalone HTML and four vector plates reproduced')
    if args.browser or args.snapshots:browser(files['index.html'],args.snapshots)
