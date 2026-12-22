const {chromium}=require('playwright'),assert=require('node:assert/strict');
(async()=>{const b=await chromium.launch({channel:'chrome',headless:true});try{
for(const width of [1360,375]){
let p=await b.newPage({viewport:{width,height:1050}}),errors=[];
p.on('pageerror',e=>errors.push(e.message));await p.goto('file://'+__dirname+'/Index.html');
if(width===1360){
 await p.screenshot({path:'/tmp/memory-arrow.png'});
 for(const id of ['vector','png']){
 const wait=p.waitForEvent('download',{timeout:60000});await p.click('#'+id);const d=await wait;await d.saveAs(__dirname+'/'+d.suggestedFilename())}
}
for(const k of ['cycle','raw','blank','keep']){
 await p.selectOption('#policy',k);
 for(const t of [15,16,17,33]){
 await p.click('[data-t="'+t+'"]');const n=k==='cycle'?({15:31,16:33,17:32,33:1})[t]:k==='keep'?Math.min(33,2*t+1):k==='raw'?3:1;
 assert.equal(await p.innerText('#count'),n+' / 33 states');
 }}
assert.ok(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));assert.deepEqual(errors,[]);console.log(width,'passed');await p.close()
}}finally{await b.close()}})()
