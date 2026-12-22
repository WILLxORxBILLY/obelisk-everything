// Node 22. KaTeX produces MathML at build time. The reader needs no network.
const fs=require('node:fs'),path=require('node:path'),katex=require('katex'),{marked}=require('marked');
process.chdir(__dirname);
const read=f=>fs.readFileSync(f,'utf8');
const parts=['README','switches','rounding','exclude','uniform','small','prior'];
let total=0;
function chapter(name){
 let formulas=[];
 let input=read(name+'.md').replace(/\\\[([\s\S]*?)\\\]|\\\(([\s\S]*?)\\\)/g,(_,display,inline)=>{
    const eq=(display||inline).trim();
    const tex=katex.renderToString(eq,{output:'mathml',displayMode:!!display,throwOnError:true,strict:'ignore'});
    total++;
    formulas.push(display?'<span class="equation">'+tex+'</span>':tex);
    return 'PFEQUATION'+(formulas.length-1)+'END';
 });
 if(name==='README')input=input.replace(/\[Open the complete paper.*2026/,'<!--exhibit-->').replace('## Verification','<section id="verification"></section>\n\n## Verification');
 const body=marked.parse(input).replace(/PFEQUATION(\d+)END/g,(_,i)=>formulas[Number(i)])
 .replace(/href="(README|switches|rounding|exclude|uniform|small|prior)\.md"/g,'href="#$1"')
 .replace(/<table>/g,'<div class="scroll"><table>').replace(/<\/table>/g,'</table></div>')
 .replace(/href="https:/g,'target="_blank" rel="noopener noreferrer" href="https:');
 return '<article id="'+name+'"><div class="kicker">'+['RESULTS','01 / THE MAIN THEOREMS','02 / INTEGER EFFECTS','03 / EXCLUSION','04 / CORRECTIONS','05 / SMALL ALPHABETS','06 / PRIOR WORK'][parts.indexOf(name)]+'</div>'+body+'</article>';
}
const plot='<figure><div class="panel"><label>Side length <select id="N" aria-label="Square side length"></select></label><span id="chg"></span></div><p>Select a label count to see the exact maximum in difference coordinates. A bar marks the last switching index.</p><div id="strip"></div><div class="legend"><span>All even</span><span>All odd</span><span>Two mixed records</span></div><div id="idx"></div><div id="out" aria-live="polite"><strong id="weights"></strong><b id="count"></b><small>distinct tables per winning record</small></div></figure>';
const source=parts.map(chapter).join('\n');
const end=source.indexOf('</table></div>')+14;
const rendered=source.slice(0,end)+plot+source.slice(end);
const frame=read('reader.html');
const result=frame.replace('<!--paper-->',()=>rendered).replace('/*data*/',()=>JSON.stringify(JSON.parse(read('results.json')).filter(t=>t.winners)));
if(!result.includes('id="strip"')||result.includes('PFEQUATION'))throw Error('reader incomplete');
fs.writeFileSync('Switches.html',result);
console.log(total+' math expressions compiled');

