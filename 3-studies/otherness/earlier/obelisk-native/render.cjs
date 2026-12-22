// Run in this folder with marked 4.3.0 and KaTeX 0.16.22. KATEX_ROOT may point to the KaTeX package.
const fs=require('fs'), path=require('path'), {marked}=require('marked')
const root=process.env.KATEX_ROOT || path.dirname(require.resolve('katex/package.json'))
const katex=require(path.join(root,'dist/katex.js')),read=f=>fs.readFileSync(f,'utf8')
const css=read(path.join(root,'dist/katex.min.css')).replace(/src:url\((fonts\/[^)]+\.woff2)\)[^}]+/g,(_,s)=>'src:url(data:font/woff2;base64,'+fs.readFileSync(path.join(root,'dist',s)).toString('base64')+') format("woff2")')
const maps={'README.md':'findings','triality/README.md':'triality','solver/README.md':'solver','profiles/README.md':'profiles','index.html':'top','index.html#lab':'lab'}
let count=0
function chapter(filename){
 const slots=[],toc=[],id=maps[filename]
 const source=read(filename).replace(/\\\((.*?)\\\)/g,(_,x)=>'$'+x+'$').replace(/\\\[([\s\S]*?)\\\]/g,(_,x)=>'$$'+x+'$$').replace(/\$\$([\s\S]*?)\$\$|\$([^$\n]+)\$/g,(_,d,i)=>{
  count++
  slots.push(katex.renderToString((d||i).trim(),{displayMode:!!d,strict:'ignore',throwOnError:true,trust:false}))
  return 'FORMULAX'+(slots.length-1)+'XX'
 })
 let html=marked.parse(source,{headerIds:false}).replace(/<a href="([^"]+)"/g,(m,x)=>{
  
  if(maps[x]) return '<a href="#'+maps[x]+'"'
  if(x.startsWith('/Users/'))return '<a href="file://'+x+'"'
  
  if(!x.startsWith('http')&&!x.startsWith('#'))return '<a href="'+path.join(path.dirname(filename),x)+'"'
  return m
 }).replace(/<h2>(.*?)<\/h2>/g,(_,s)=>{const anchor=id+'-'+(toc.length+1);toc.push('<a href="#'+anchor+'">'+s+'</a>');return '<h2 id="'+anchor+'">'+s+'</h2>'})
 html=html.replace(/<table>/g,'<div class="scroll"><table>').replace(/<\/table>/g,'</table></div>')
 if(filename!='README.md')html=html.replace('<h2 ','<details><summary>Sections in this proof</summary><div class="toc">'+toc.join('')+'</div></details><h2 ')
 if(filename==='README.md')html=html.replace('<h3>Every local',()=>read('experiment.html')+'<h3>Every local')
 return '<article id="'+id+'">'+html.replace(/FORMULAX(\d+)XX/g,(_,i)=>slots[i])+'<a class="up" href="#top">↑ Return to the beginning</a></article>'
}
const body=Object.keys(maps).filter(x=>x.endsWith('.md')).map(chapter).join('\n')
const content='<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Obelisk · When the interior becomes unavoidable</title><style>'+css+'\n'+read('reader.css')+'</style></head><body id="top"><header><div>OBELISK &nbsp; / &nbsp; RESEARCH</div><time>11 DEC 2026</time></header><nav><a href="#findings">Findings</a><a href="#lab">Experiment</a><a href="#findings-4">One point</a><a href="#triality">Triality</a><a href="#solver">Solver</a><a href="#profiles">Longer rows</a><a href="#findings-8">Verify</a></nav><main>'+body+'</main></body></html><!--'+read(path.join(root,'LICENSE'))+'-->'
if(content.includes('FORMULAX'))throw Error('unrendered math')
fs.writeFileSync('index.html',content)
console.log('Rendered '+count+' formulas and '+body.match(/<h2 /g).length+' sections')
