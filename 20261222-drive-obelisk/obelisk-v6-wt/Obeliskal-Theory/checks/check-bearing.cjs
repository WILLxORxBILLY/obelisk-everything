const {chromium}=require('playwright');
const assert=require('node:assert/strict');
const file=require('node:url').pathToFileURL(__dirname+'/../Bearing.html').href;
(async()=>{
const b=await chromium.launch({headless:true,channel:'chrome'});try{
const p=await b.newPage({viewport:{width:1370,height:950}}),errors=[];p.on('pageerror',e=>errors.push(e.message));await p.goto(file);
const txt=id=>p.locator('#'+id).innerText();const input=async(id,value)=>p.locator('#'+id).evaluate((el,val)=>{el.value=val;el.dispatchEvent(new Event('input'))},value);
assert.equal(await txt('fa'),'1.500');assert.equal(await txt('ba'),'0.500');assert.equal(await txt('plus'),'1.866');assert.equal(await txt('minus'),'0.134');assert.equal(await txt('loss'),'0.811');assert.equal(await txt('err'),'86.6%');
await p.click('#front');assert.equal(await txt('plus'),await txt('minus'));await p.click('#restore');assert.equal(await txt('err'),'0.0%');assert.equal(await txt('la'),'1.866');assert.equal(await txt('loss'),'0.811');
await input('bearing',90);assert.equal(await txt('loss'),'1.000');await input('contrast',0);assert.equal(await txt('loss'),'0.000');assert.equal(await txt('decision'),'The profiles coincide.');
await p.click('[data-scene="0,1,90"]');assert.equal(await txt('loss'),'0.000');await p.click('#reset');
const o=p.locator('#orbit');const prev=await o.innerHTML(),r=await o.boundingBox();await p.mouse.move(r.x+230,r.y+150);await p.mouse.down();await p.mouse.move(r.x+340,r.y+230,{steps:5});await p.mouse.up();assert.notEqual(prev,await o.innerHTML());await p.click('#home');assert.equal(prev,await o.innerHTML());await o.press('ArrowLeft');assert.notEqual(prev,await o.innerHTML());
await p.click('#play');await p.waitForTimeout(330);await p.click('#play');assert.equal(await txt('play'),'Play one turn');assert.notEqual(await txt('phase'),'90°');await p.click('#reset');
for(const width of [960,820,768,440,390,320]){
await p.setViewportSize({width,height:850});assert.equal(await p.evaluate(()=>document.body.scrollWidth<=innerWidth),true,'overflow '+width);
}
await p.click('[data-scene="90,1,90"]');await p.click('#restore');assert.equal(await txt('la'),'2.000');assert.equal(await txt('lb'),'0.000');
for(let t of [0,30,60,90,120,150,180])for(let c of [0,.5,1])for(let u of [0,90,135,180,270,360]){
await p.evaluate(v=>scene(...v),[t,c,u]);for(let s of [1,-1]){let got=+(await txt(s===1?'plus':'minus'));let want=1+c*Math.cos((u-s*t)*Math.PI/180);assert.ok(Math.abs(got-want)<.000501);}
}
assert.deepEqual(errors,[]); console.log('PASS 126 scenes, 252 brightness predictions, 6 screen widths, rotation keys + drag, reset, playback, side restoration, entropy and extremes.');
}finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
