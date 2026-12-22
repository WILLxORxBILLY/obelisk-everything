const {chromium}=require(process.env.PW_PATH || '/Users/will/Developer/obelisk/package/viewer/node_modules/playwright');
const {pathToFileURL}=require('url'),path=require('path'),assert=require('assert');
(async()=>{
 const browser=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM||'/Users/will/Library/Caches/ms-playwright/chromium_headless_shell-1243/chrome-headless-shell-mac-arm64/chrome-headless-shell'});
 try{
 const page=await browser.newPage({viewport:{width:1440,height:1024},acceptDownloads:true});
 const errors=[];page.on('pageerror',e=>errors.push(String(e)));
 await page.goto(pathToFileURL(path.resolve(__dirname,'explorer.html')).href);
 const val=async()=>await page.locator('#cost').textContent();
 console.log('initial',await val(),errors);
 assert.equal(await val(),'3 qubits');
 const snap=async(mode)=>{
  if(process.env.SNAP)await page.locator("#stage").screenshot({path:"/tmp/stage"+mode+".png"});
 };
 await snap(0);
 for(let i=0;i<3;i++){
  await page.locator('[data-view="'+i+'"]').click();
  if(i)await snap(i);
  if(process.env.EXPORT){
   for(let btn of ['svg','png']){
    let [download]=await Promise.all([page.waitForEvent('download'),page.click('#'+btn)]);
    await download.saveAs('plates/'+['Petersen','FourBits','Lift'][i]+'.'+btn);
   }
  }
 }
 await page.click('[data-view="0"]');
 const ds=JSON.parse(require('fs').readFileSync('menus.json','utf8'))
 const table=await page.evaluate(()=>{
  let t=Array.from({length:16},()=>[0,0,0]);
  for(let m=0;m<32768;m++)t[bits(m)][cost(m)-2]++;
  return t;
 });
 assert.deepStrictEqual(table,ds.counts);
 assert.deepStrictEqual(await page.evaluate(()=>data),ds);
 for(const m of ds.pets){
  await page.selectOption('#core',String(m));
  assert.equal(await val(),'3 qubits');
  assert(await page.evaluate(()=>new Set(map()).size===10&&map().every(i=>core>>i&1)));
  for(let i=0;i<15;i++){
   await page.locator('#cards button').nth(i).click();
   assert.equal(await val(),(m>>i&1?'2':'4')+' qubits');
   await page.click('#undo');assert.equal(await val(),'3 qubits');
  }
 }
 console.log("All 32768 costs and 90 neighboring selections verified.");
 await page.click('#grid');assert.equal(await val(),'4 qubits');
 await page.click('#clear');assert.equal(await val(),'2 qubits');
 await page.click('#less');assert.equal(await val(),'2 qubits');
 await page.click('#pet');assert.equal(await val(),'3 qubits');
 await page.click('#more');assert.equal(await val(),'4 qubits');
 await page.click('#every');assert.equal(await val(),'4 qubits');
 await page.click('#pet');
 const node=page.locator('#stage [data-line]').first();await node.click();
 assert.notEqual(await val(),'3 qubits');
 await page.click('#undo');assert.equal(await val(),'3 qubits');
 for(const width of [1440,1024,768,375,320]){
   await page.setViewportSize({width,height:920});
   for(let i=0;i<3;i++){
    await page.locator('[data-view="'+i+'"]').click();
    assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
    const box=await page.locator('#stage').boundingBox();
    const original=await page.locator('#stage').innerHTML();
    const mx=box.x+box.width/2,my=box.y+box.height/2;
    await page.mouse.move(mx,my);await page.mouse.down();await page.mouse.move(mx+60,my+70);await page.mouse.up();
    assert.notEqual(await page.locator('#stage').innerHTML(),original);
    await page.click('#reset');assert.equal(await page.locator('#stage').innerHTML(),original);
   }
   console.log('Responsive controls and rotation passed at',width,'px');
 }
 assert.deepEqual(errors,[]);
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
