const {chromium}=require('playwright'), assert=require('node:assert/strict');
const url=require('node:url').pathToFileURL(__dirname+'/Index.html').href;
(async()=>{
 const b=await chromium.launch({headless:true,channel:'chrome'});
 try{
 for(const width of [1360,375]){
 const page=await b.newPage({viewport:{width,height:900}}),errors=[];
 page.on('pageerror',e=>errors.push(e.message));
 await page.goto(url);
 const read=id=>page.locator('#'+id).innerText();
 assert.equal(await read('worst'),'60–61 bits');
 assert.equal(await read('chain'),'61 bits');
 await page.click('[data-budget="8"]');assert.equal(await read('worst'),'61 bits');
 await page.click('[data-budget="16"]');assert.equal(await read('worst'),'60 bits');
 assert.equal(await page.locator('.miss').count(),8);
 await page.click('#yes');assert.equal(await page.locator('.miss').count(),0);
 await page.click('#no');await page.click('#next');assert.equal(await page.locator('.miss').count(),0);
 await page.click('#next');assert.equal(await page.locator('.miss').count(),8);
 assert.ok(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
 const tests=await page.evaluate(()=>{
  const bit=(p,c)=>{let b=0;while((1n<<BigInt(b))*BigInt(c)<(1n<<BigInt(p)))b++;return b};
  let cases=0;
  for(const p of [4,5,13,64,80])for(let l=4;l<=64;l++){
   document.getElementById('p').value=p;document.getElementById('L').value=l;update();
   for(const [id,c] of [['chain',l+4],['worst',2*l-1]]){
    const vals=document.getElementById(id).textContent.match(/\d+/g).map(Number);
    if(vals[0]!==bit(p,c)||vals.at(-1)!==bit(p,l))throw Error(id+' '+l);
   } cases++;
  }
  return cases;
 });
 assert.deepEqual(errors,[]);
 console.log(width,'px,',tests,'pairs of parameters verified against integer cover bounds. Gate controls, rounds and width passed.');
 await page.close();
 }
 }finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
