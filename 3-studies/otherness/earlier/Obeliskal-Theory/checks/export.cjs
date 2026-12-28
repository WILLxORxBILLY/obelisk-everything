const {chromium}=require('playwright'),fs=require('fs'),path=require('path'),assert=require('node:assert/strict');
(async()=>{
process.chdir(path.resolve(__dirname,'..'));
fs.mkdirSync('plates/vector',{recursive:true});fs.mkdirSync('plates/8K',{recursive:true});
const br=await chromium.launch({channel:'chrome',headless:true}),p=await br.newPage({viewport:{width:1370,height:910}}),errors=[];
p.on('pageerror',e=>errors.push(e.message));
try{
await p.goto('file://'+process.cwd()+'/Atlas.html');
for(let i=1;i<=17;i++){
 await p.selectOption('#jump',String(i-1));
 const base=String(i).padStart(2,'0');
 const svg=await p.evaluate(()=>blob().text());assert.ok(svg.includes('width="8192"')&&!svg.includes('NaN'));
 fs.writeFileSync('plates/vector/'+base+'.svg',svg);
 let down=p.waitForEvent('download',{timeout:60000});await p.locator('#png').click();let d=await down;
 const f='plates/8K/'+base+'.png';await d.saveAs(f);let hdr=fs.readFileSync(f);assert.equal(hdr.readUInt32BE(16),8192);assert.equal(hdr.readUInt32BE(20),5734);console.log(i,8192,5734,hdr.length);await d.delete();
 if(i%2===0)await p.reload();
}
assert.deepEqual(errors,[]);console.log('PASS')
}finally{await br.close()}
})().catch(e=>{console.error(e);process.exit(1)})
