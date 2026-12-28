const {chromium}=require('playwright'),assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path'),url=require('node:url');
(async()=>{
 const browser=await chromium.launch({channel:'chrome',headless:true});
 try{
 for(const width of [1400,375]){
 const p=await browser.newPage({viewport:{width,height:1010},acceptDownloads:true});
 const errors=[];p.on('pageerror',e=>errors.push(e.message));p.setDefaultTimeout(8500);
 await p.goto(url.pathToFileURL(path.join(__dirname,'Index.html')).href);
 const tab=i=>p.locator('[data-tab="'+i+'"]').click(), opt=i=>p.locator('[data-opt="'+i+'"]').click(),read=id=>p.locator('#'+id).innerText();
 assert.deepEqual(errors,[]);
 assert.deepEqual(await p.evaluate(()=>D),require('./cube.json'));
 assert.equal(await p.evaluate(()=>recordsChecked),48);
 assert.equal(await read('range'),'5 backup bits');
 const snapshot=async i=>{
  assert.ok(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
  if(process.env.SNAP)await p.screenshot({path:path.join(process.env.SNAP,'memory-'+width+'-'+i+'.png'),fullPage:true});
  if(process.env.SAVE&&width===1400){
    const pending=p.waitForEvent('download');await p.locator('#vector').click();const d=await pending;
    await d.saveAs(path.join(process.env.SAVE,d.suggestedFilename()))
  }
 if(process.env.PNG&&width===1400){
 const pending=p.waitForEvent('download',{timeout:65000});await p.click('#png');const d=await pending;const file=path.join(process.env.PNG,d.suggestedFilename());
 await d.saveAs(file);const png=fs.readFileSync(file);assert.equal(png.readUInt32BE(16),15360);assert.equal(png.readUInt32BE(20),11520);console.log(d.suggestedFilename(),png.readUInt32BE(16),png.readUInt32BE(20));
 }
 };
 await snapshot(0);
 for(let j=0;j<8;j++){
   let m=7^j^(j>>1),cur=await p.evaluate(()=>mask);if(cur!==m)await opt([4,2,1].indexOf(cur^m));
   assert.equal(await p.locator('#plot [data-pick]').count(),2**m.toString(2).replaceAll('0','').length);
   assert.equal(await p.evaluate(()=>mask),m)
 }
 await opt(0);assert.equal(await p.evaluate(()=>mask),7);
 await tab(1);await snapshot(1);
 for(let i=0;i<3;i++){
 await opt(i);await p.selectOption('#which','13');assert.match(await read('detail'),/48 \/ 48/);
 assert.equal(await p.locator('#plot [data-pick]').count(),16)
 }
 await tab(2);await snapshot(2);
 for(let i=0;i<4;i++){
  await opt(i);
  assert.deepEqual(await p.evaluate(()=>[coding().centers.length,coding().flows.length]),[[2,6],[4,8],[4,12],[8,0]][i])
 }
 await tab(3);await snapshot(3);
 for(let i=0;i<3;i++){await opt(i);assert.equal(await p.evaluate(()=>pair),i)}
 await tab(4);await snapshot(4);
 const quant=await p.evaluate(()=>{
 const result=[];
 for(let t=0;t<128;t++){
 activeTimes=t; update();
 result.push([document.querySelectorAll('#plot line').length,document.querySelector('.metric').textContent.trim().split(' ')[0]]);
 }
 activeTimes=127;update();return result
 });
 for(let t=0;t<128;t++)assert.deepEqual(quant[t],[t.toString(2).replaceAll('0','').length*4,String(require('./precision.json').menus[t].bits)]);
 
 assert.deepEqual(await p.evaluate(()=>QD),require('./precision.json'));
 for(let i=0;i<7;i++){
 await p.click('[data-round="'+i+'"]');
 assert.equal(await p.locator('#plot line').count(),4*(6-i));
 if(!i)assert.equal(await p.evaluate(()=>QD.menus[activeTimes].labels),4)
 }
 await p.click('[data-round="3"]');assert.equal(await p.evaluate(()=>QD.menus[activeTimes].bits),1);
 await p.selectOption('#which','5');assert.equal(await p.evaluate(()=>vertex),5);
 await tab(5);await snapshot(5);
 for(let i=0;i<3;i++){await opt(i);assert.deepEqual(await p.evaluate(()=>signatures()),[[[0,4,8,4],[0,5,8,3]],[[0,5,9,4],[0,5,9,4]],[[0,9,17,8],[1,10,16,7]]][i]);}
 await tab(0);await p.locator('#plot').press('ArrowLeft');assert.equal(await p.evaluate(()=>yaw),24);await p.click('#home');
 const cases=await p.evaluate(()=>{
 let count=0;
 for(let r=1;r<=18;r++)for(let u=1;u<=256;u++)for(let l=3;l<=32;l++){
 const {lb,ub,n,lo,hi}=bounds(r,u,l),k=Math.floor((l-1)/2),t=Math.ceil(u/k);
 if(lo>hi||n>lo*(u+2*l*r)||(lo-1)*(u+2*l*r)>=n||hi>2**r||2**lb<lo||2**(lb-1)>=lo||2**ub<hi||2**(ub-1)>=hi||(u>=k&&ub-lb>3))throw Error([r,u,l]);
 if(hi*(u+k)<n&&((2**r/hi-1)*t>r||!Number.isInteger(Math.log2(hi))))throw Error('No constructive upper');
 count++
 }return count
 });
 assert.deepEqual(errors,[]);
 console.log(width+'px, '+cases+' bound triples, all cube menus, horizons, multiplicities, pairings, 128 quantized selections, three bin sizes, keyboard, integer data and viewport checks passed.');
 await p.close()
 }
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
