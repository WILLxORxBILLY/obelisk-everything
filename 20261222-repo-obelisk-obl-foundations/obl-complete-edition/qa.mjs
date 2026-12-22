import {chromium} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs';
import {mkdtempSync,rmSync} from 'node:fs';
import {resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
assert.equal(process.env.HOME,'/Users/will');
const profile=mkdtempSync('/tmp/obl-review-');
let c;
try{
 c=await chromium.launchPersistentContext(profile,{headless:true,executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--disable-sync','--no-first-run'],viewport:{width:1280,height:800}});
 await c.setOffline(true)
 const p=await c.newPage()
 const errors=[]
 p.on('pageerror',e=>errors.push(String(e)))
 await p.goto(pathToFileURL(resolve('index.html')).href)
 const r=await p.evaluate(()=>{
 const check=(ok,name)=>{if(!ok)throw Error(name)}
 const count={plans:0,transitions:0,readings:0,commands:0,decisions:0}
 check(document.querySelectorAll('.guide h3[id^=concept]').length===29,'concept count')
 check(document.querySelectorAll('.wordindex a').length===32,'word count')
 for(let a of document.querySelectorAll('a[href^="#"]'))check($(a.hash.slice(1)),a.hash)
 for(let b=6;b<=8;b++)for(let x of ['left','right','both','either']){
 $('promise').value=x;$('limit').value=b;renderPlan()
 const n=(x=='either'||x=='left')*(b>=8)+(x=='either'||x=='right')*(b>=7)
 check(document.querySelectorAll('.good').length==n,'wrong plan');count.plans++
 }
 for(let s of ['12','21','tap'])for(let i=0;i<8;i++)for(let j=0;j<4;j++){
 $('which').value=s;$('world').value=i;$('ask').value=j;renderPlan()
 let expected=DATA.successors.filter(r=>r.order==(s=='tap'?'21':s))[i].successors[j]
 check($('walk').textContent.includes('Reply '+expected[0]+' → table '+expected[1]),s+i+j)
 count.transitions++
 }
 for(let x of DATA.decisions){$('rule').value=x.id;decision();check($('ruling').textContent.includes(x.acceptance),'missing test');count.decisions++}
 for(let x of DATA.readings.record){$('case').value=x.id;chain();check($('chain').textContent.includes(x.meaning),'missing row '+x.id);count.readings++}
 for(let [name,pr] of Object.entries(DATA.readings.programs)){
 let entry=DATA.readings.record.find(x=>x.program==name)
 if(!entry)continue
 $('case').value=entry.id;chain()
 for(let [j,row] of pr.commands.entries()){
 $('cmd').value=j;$('cmd').onchange();check($('proof').textContent.includes(row[3]),row[0]);count.commands++
 }}
 for(let [v,n] of [['review',91],['scoped advance',8],['outside backlog',308]]){
 $('scope').value=v;options();check($('case').length==n,'bad count')}
 $('scope').value='';$('find').value='c34';options();check($('case').length==1&&$('proof').innerText.includes('covers'),'c34')
 return count})
 console.log(r);assert.equal(r.commands,3936);assert.deepEqual(errors,[])
 await p.reload()
 for(let width of [1280,390,320]){
 await p.setViewportSize({width,height:820})
 let met=await p.evaluate(()=>[document.documentElement.clientWidth,document.documentElement.scrollWidth,Array.from(document.querySelectorAll('td')).filter(td=>!td.dataset.label).length])
 console.log('viewport and table fields',met)
 assert.equal(met[0],met[1]);assert.equal(met[2],0)
 if(width==390)await p.screenshot({path:'tmp/pdfs/screen.png'})
 }
 await p.emulateMedia({media:'print'})
 await p.evaluate(()=>{
 for(let a of document.querySelectorAll('a:not([href^="#"])')){a.removeAttribute('href');a.style.color='inherit'}
 let h=document.querySelector('header');h.className='printcover'
 h.insertAdjacentHTML('beforeend','<p><b>Start with the foundations.</b> Each concept carries an example or a consequence for the working system.</p><p>Follow a working adder through construction, optimization, proof and information loss. Then see what changes when asking a question changes the device itself.</p><p><a href="#contents">Contents →</a> &nbsp; <a href="#g4">32 words →</a> &nbsp; <a href="#decisions">Decisions →</a></p><p><a href="#g1">Read from the beginning →</a></p><p><a href="#technical">Technical blueprint →</a></p>')
 let nav=$('contents');h.after(nav)
 const technical=document.querySelector('nav #technical')
 technical.insertAdjacentHTML('afterbegin','<a class="back" href="#contents">FOUNDATIONS ↑</a>')
 nav=technical
 document.querySelectorAll('article.guide pre').forEach(pre=>{if(/[╔┌│┬├─]/.test(pre.innerText))pre.classList.add('diagram')})
 
 let a=document.createElement('a')
 a.innerHTML='<b>E</b><span>Handoff simulator · choose a schedule and a record</span>';a.href='#packet';nav.append(a)
 let main=document.querySelector('main')
 function sheet(id,body){
 const v=document.createElement('section');v.id=id;v.className='paperlab'
 v.innerHTML='<a class="back" href="#contents">CONTENTS ↑</a>'+body
 main.append(v)
 }
 const labels=['Order 12 · menu labels','Order 21 · menu labels','Order 21 · raw replies 5 and 7']
 const schedules=[DATA.successors.slice(0,8),DATA.successors.slice(8),DATA.taps]
 const pick=(k,word)=>'<a href="#pick'+k+'">'+word+' →</a>'
 sheet('packet','<div class="flag">APPENDIX E · TASK 85</div><h2>Choose a handoff</h2><p>Assume two public calls. Use worst-case private work before device loss. Tap a schedule, then select a three-bit record. The results are calculated in advance.</p><h3>Six private requests</h3><p>Neither order works. Do not commit.</p><h3>Seven private requests</h3><p>Only 21 works. It keeps the right edge ready. A left guarantee is infeasible.</p><p>'+pick(2,labels[2])+'</p><p>'+pick(1,labels[1])+'</p><h3>Eight private requests</h3><p>Either order works. For a left guarantee use 12. Requiring both edges takes a third public call.</p><p>'+pick(0,labels[0])+'</p>')
 for(let [k,bank] of schedules.entries()){
 let grid=bank.map((e,i)=>'<a href="#row'+k+'r'+i+'"><code>'+bits(e.record)+'</code> &nbsp; World '+e.world+' &nbsp; → &nbsp; '+e.checkpoint+'</a>').join('')
 sheet('pick'+k,'<h2>'+labels[k]+'</h2><p>Select the answer plus two private bits. The columns show the origin and public checkpoint for testing. Neither is a decoder input.</p><div class="rowlist">'+grid+'</div><p><a href="#packet">← Change the contract</a></p>')
 for(let [i,e] of bank.entries()){
 let code=bits(e.record)
 let peers=schedules.map((b,n)=>n==k?'':'<a href="#row'+n+'r'+b.findIndex(x=>bits(x.record)==code)+'">'+labels[n]+' · '+b.find(x=>bits(x.record)==code).checkpoint+' →</a>').join('<br>')
 sheet('row'+k+'r'+i,'<div class="flag">PRIVATE TEST ROW &nbsp; / &nbsp; '+e.world+'</div><h2>'+labels[k]+'</h2><p>Public replies <b>'+bits(e.public)+'</b>. Answer <b>'+e.answer+'</b>.<br>Private requests <b>'+bits(e.diagnostic)+'</b>.<br>Private replies <b>'+bits(e.replies)+'</b>.</p><h3>Record '+code+' restores '+e.checkpoint+'</h3><p>The device ends diagnostics at '+e.spent+'. Use the restored checkpoint for the next request.</p><div class="rowlist">'+e.successors.map(([b,u],j)=>'<div>Request '+j+' &nbsp; / &nbsp; reply '+b+' &nbsp; / &nbsp; next table <b>'+u+'</b></div>').join('')+'</div><p>'+pick(k,'Another record')+' &nbsp; <a href="#packet">Budget →</a></p><b>Same bits under other decoders</b><p>'+peers+'</p>')
 }
 }
 
 document.querySelector('.intro').insertAdjacentHTML('afterbegin','<a class="back" href="#contents">CONTENTS ↑</a><h2>Implementation brief</h2>')
 document.querySelector('.intro').style.breakBefore='page'
 const browse=document.createElement('a');browse.href='#contents';browse.textContent='CONTENTS ↑';browse.className='back'
 for(let [i,x] of [...document.querySelectorAll('.review')].entries())if(i%5===0&&i)x.prepend(browse.cloneNode(true))
 })
 await p.pdf({path:'tmp/pdfs/print.pdf',width:'5.95in',height:'9.1in',margin:{left:'0.40in',right:'0.40in',top:'0.47in',bottom:'0.52in'},printBackground:true,displayHeaderFooter:true,tagged:true,outline:true,headerTemplate:'<div style="width:100%;margin:0 .4in;font:9px Helvetica;letter-spacing:1.6px;color:#305354">OBELISK &nbsp; / &nbsp; CONTENTS ↑ &nbsp;&nbsp; · &nbsp;&nbsp; DECISIONS &nbsp;&nbsp; · &nbsp;&nbsp; HANDOFF</div>',footerTemplate:'<div style="display:flex;justify-content:space-between;width:100%;margin:0 .4in;font:10px Helvetica;color:#305354"><span>PRIVATE &nbsp; · &nbsp; 20 DEC 2026</span><span><span class="pageNumber"></span> &nbsp; / &nbsp; <span class="totalPages"></span></span></div>'})
 console.log('PDF generated. Errors',errors);assert.deepEqual(errors,[])
}finally{await c?.close();rmSync(profile,{recursive:true,force:true})}
