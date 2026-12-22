const {chromium}=require("playwright"),a=require("node:assert/strict"),p=require("path"),fs=require("fs"),url=require("url");
(async()=>{
 process.chdir(p.resolve(__dirname,'..'));
 const browser=await chromium.launch({channel:"chrome",headless:true});
 try{
 const t=await browser.newPage(),errors=[];
 t.on('pageerror',e=>errors.push(e.message));
 t.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())});
 await t.goto(url.pathToFileURL(p.resolve("Library.html")).href);
 const files=await t.evaluate(()=>[...document.querySelectorAll("a,img")].map(x=>x.href||x.src));
 for(let f of files)a.ok(fs.existsSync(url.fileURLToPath(f)),f);
 a.equal(await t.locator("img").evaluate(e=>e.naturalWidth),8192);
 for(let w of [1260,820,600,390,320]){await t.setViewportSize({width:w,height:912});a.equal(await t.evaluate(()=>document.documentElement.scrollWidth),w)}
 a.deepEqual(errors,[]);
 console.log("PASS all",files.length,"library destinations, embedded vector, five widths");
 }finally{await browser.close()}
})()
