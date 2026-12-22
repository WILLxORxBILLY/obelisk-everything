// Offline HTML generator. Supply KATEX_ROOT pointing at the KaTeX package and marked on NODE_PATH.
const fs=require('fs'),path=require('path'),root=process.env.KATEX_ROOT;
const k=require(path.join(root,'dist/katex.js')), {marked}=require('marked');
const lic=fs.readFileSync(path.join(root,'LICENSE'),'utf8');
const css=fs.readFileSync(path.join(root,'dist/katex.min.css'),'utf8').replace(/src:url\((fonts\/[^)]+\.woff2)\)[^}]+/g,(_,s)=>'src:url(data:font/woff2;base64,'+fs.readFileSync(path.join(root,'dist',s)).toString('base64')+') format("woff2")');
const rd=f=>fs.readFileSync(f,'utf8');
let records=[],toc=[],cnt=0;
function paper(f) {
 const math=[]; const old=f.startsWith('previous/');
 let raw=rd(f+'.md').replace(/\$\$([\s\S]*?)\$\$|\$([^$\n]+)\$/g,(_,d,i)=>{
 const ix=math.length;
 math.push(k.renderToString((d||i).trim(),{displayMode:!!d,strict:'error',throwOnError:true}));
 return 'MATHSLOT'+ix+'END'
 });
 cnt+=math.length
 let h=marked.parse(raw).replace(/MATHSLOT(\d+)END/g,(_,i)=>math[i]).replaceAll('<table>','<div class="scroll"><table>').replaceAll('</table>','</table></div>');
 h=h.replace(/<h1>(.*?)<\/h1>/g,(_,name)=>{toc.push('<a href="#'+f+'">'+name+'</a>');return '<h1 id="'+f+'">'+name+'</h1>'});
 h=h.replace(/<h2>(.*?)<\/h2>/g,(_,name)=>{let ix=records.length+1;records.push(name);return '<h2 id="t'+ix+'">'+name+'</h2>'});
 h=h.replace(/href="(Span|Tower|Block|Spread|Allocation|Schedule|Bent|Graph|Fibers|Ladder|Clock)\.md"/g,'href="#$1"');return '<article>'+h+'</article>'+'<a class="back" href="#lab">Return to the 3D experiments ↑</a>'
}
const chapters=['Span', 'Tower', 'Block', 'Spread', 'Allocation', 'Schedule', 'Bent', 'Graph', 'Fibers', 'Ladder', 'Clock'];
const content=chapters.map(paper).join('');

if(new Set(records).size!==records.length)throw new Error('Duplicate theorem title');
const index='<details><summary>Index of '+records.length+' named theorems</summary><ol>'+records.map((t,i)=>'<li><a href="#t'+(i+1)+'">'+t+'</a></li>').join('')+'</ol></details>';
const page='<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Obelisk · The cost of keeping every answer</title><style>'+css+rd('Atlas.css')+'</style></head><body>'+rd('Atlas.inc')+'<main id="proof"><nav>'+toc.join('')+index+'</nav>'+content+'<footer>Obelisk · 12 December 2026 · Rendered with KaTeX</footer></main><script>const MENU='+rd('Data.json')+';\n'+rd('Atlas.js')+'</script></body></html><!--'+lic+'-->';
fs.writeFileSync('Strength.html',page);
console.log(cnt,'equations;',records.length,'section names.');console.log(records.join('\n'));
