#links{display:grid;grid-template-columns:repeat(3,1fr);gap:5px}#links button.on{background:#aa4219;border-color:#aa4219}
#chart svg{max-height:650px}aside .row{margin:6px 0}.equation{font:15px/1.55 monospace}
@media(max-width:600px){#chart{overflow:auto;justify-content:flex-start}#chart svg{flex:0 0 670px}.read b{font-size:15px}}
@page{size:1350px 991px;margin:20px 27px}
@media print{main{padding:0}header{padding:8px 0}.hero{margin:15px 0}h1{font-size:41px}.read div{padding:10px 14px}aside{font-size:14px}#chart svg{max-height:560px}aside .tip{margin-top:8px}aside label{margin-top:9px}}
</style>
<main><header><strong>OBELISK <span>OBSERVER / 47</span></strong><div class=row><button id=reset>Reset</button><button id=save>Save data</button><button id=vector>SVG</button></div></header>
<div class=hero><div><small id=cap>Supplement / Contact continuity</small><h1>Six seams in a reversible contact word</h1>
<p id=lead>Exchange the roles at any marked boundary. All 64 histories agree on each anonymous local graph and restore the eight values. Half lose the positive cross term at cut 17.</p></div><span class=tag>46 attempts</span></div>
<article><div id=figure><div class=desk>Teal follows the opening orientation / Rust marks exchanges / Gold marks the reading</div>
<div id=chart tabindex="0" aria-label="Contact paths and chronological tape. Scroll horizontally on narrow screens."></div>
<div class=caption>At each seam, compare the previous output to the next recipient. Here a hit means different recipients. A change from the intended hit bit exposes a switch. This test requires joint access to both actual operands at the same cut.</div>
<div class=read aria-live=polite></div></div>
<aside><h2>Exchange the roles</h2><div class=row><button data-bank="E">E bank</button><button data-bank="U">U bank</button></div>
<label>Switch after attempt</label><div id=links></div>
<div class=row><button data-mask="0">Intended</button><button data-mask="4">One switch</button><button data-mask="5">Two</button></div>
<div class=equation id=parity></div>
<label for=cut id=cursor></label><input id=cut type=range min=0 max=46 value=17><div class=row><button data-at="0">Start</button><button data-at="17">Read</button><button data-at="46">Rollback</button></div>
<table><thead><tr><th>Audit</th><th>Plan</th><th>Actual</th></tr></thead><tbody></tbody></table>
<p class=tip id=warning></p></aside></article>
<details><summary>What a joint comparison changes</summary><p>Fix one opening orientation up to common renaming. A simultaneous exchange interchanges A and D, B and C, X and Y. Each remains in force until another exchange. The local observation includes the anonymous comparison graph, available roles and directed attempted contact, including a miss. The tape rows use external audit labels.</p>
<p>The first three switch bits determine the orientation at 17 by exclusive OR. To distinguish all 64 histories requires six bits. No amount of storage of the separate anonymous snapshots resolves an unseen exchange. The link row gives the six additional answers conditional on genuine joint contact with consecutive operands.</p>
<p>A and B use recipients at slot 2. C and D use recipients at slot 3. X goes from 3 to 2 and Y from 2 to 3. The experiment uses the finite replay table. No physical device was tested.</p></details>
<footer><span>Offline witness · Switches numbered in chronological order</span><span>Keys 1–6 toggle switches · Left / right step</span></footer></main>
<script>
'use strict';
const db=__DATA__,seams=[3,4,16,30,42,43],$=x=>document.querySelector(x);
const ink='#122f3b',sea='#00796d',rust='#ab4219',grey='#526976',gold='#bf7d13';
let mask=4,bank='E',cut=17;
$('#links').innerHTML=seams.map((s,i)=>'<button data-bit="'+i+'">'+s+'</button>').join('');
const bit=i=>mask>>i&1,recipient=t=>'ABX'.includes(t)?2:3;
const join=(w,s)=>Number(recipient(w[s-1])!==recipient(w[s]));
const txt=(x,y,str,color=ink,size=14,weight=500,anchor='middle')=>'<text x="'+x+'" y="'+y+'" font-size="'+size+'" font-weight="'+weight+'" fill="'+color+'" text-anchor="'+anchor+'" font-family="Arial">'+str+'</text>';
const line=(x,y,r,s,color,w=1)=>'<path d="M'+x+' '+y+'L'+r+' '+s+'" stroke="'+color+'" stroke-width="'+w+'"/>';
const box=(x,y,w,h,fill,stroke='none')=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="3" fill="'+fill+'" stroke="'+stroke+'"/>';
function render(){
 const plan=db[bank][0],a=db[bank][mask], flags=seams.map((s,i)=>bit(i)),early=flags[0]^flags[1]^flags[2],outcome=a.d?'+1':'0';
 for(let el of document.querySelectorAll('[data-bank],[data-bit],[data-mask],[data-at]')){
   const t=el.dataset,on=t.bank!==undefined?t.bank==bank:t.bit!==undefined?bit(+t.bit):t.mask!==undefined?mask==t.mask:cut==t.at;
   el.classList.toggle('on',!!on);el.setAttribute('aria-pressed',!!on);
   if(t.bit!==undefined)el.textContent=seams[t.bit]+(on?' ×':' =');
 }
 $('#cursor').textContent='Inspect cut '+cut+' / 46';$('#cut').value=cut;
 $('#parity').innerHTML=flags.slice(0,3).join(' ⊕ ')+' = '+early+'<br>Cross term = 1 − '+early+' = '+outcome;
 $('tbody').innerHTML=[['Attempt',cut?plan.word[cut-1]:'—',cut?a.word[cut-1]:'—'],['Grades 2, 3',plan.grades[cut].join(', '),a.grades[cut].join(', ')],['Hits of 28',plan.counts[cut],a.counts[cut]],['At cut 17','+1',outcome]].map(([x,y,z])=>'<tr><th>'+x+'</th><td>'+y+'</td><td style="color:'+(y==z?sea:rust)+'">'+z+'</td></tr>').join('');
 $('#warning').className='tip'+(mask?' warn':'');
 $('#warning').textContent=early?'The reference changes before the reading. Later exchanges leave the past response unchanged.':mask?'The reading agrees. Different histories can give the same response and restore every value.':'All six boundaries follow the plan. A local observation alone cannot certify this.';
 $('.read').innerHTML=[['Switches',flags.join('')],['Cross term at 17',outcome],['Local views','identical'],['At cut 46','restored']].map(([key,v])=>'<div><small>'+key+'</small><b>'+v+'</b></div>').join('');
 let g='<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Two role paths and two tapes" viewBox="0 0 820 506"><desc>Bank '+bank+'. Switches '+flags.join('')+'. Cross term '+outcome+'. Paths cross at a switch. Time runs from left to right along each strip.</desc>'+box(0,0,820,506,'#fffefa');
 const xx=[164,268,372,520,624,728],yy=[85,129];
 g+=txt(19,23,'Role continuity',ink,17,700,'start')+txt(800,22,'Boundary spacing is schematic',grey,12,500,'end');
 g+=txt(18,90,'Opening',sea,14,650,'start')+txt(18,134,'Exchanged',rust,14,650,'start');
 g+=box(433,40,26,106,'#f9e6bd')+txt(446,57,'17',ink,13,700);
 g+=txt(18,177,'Plan link',grey,13,500,'start')+txt(18,200,'Actual link',ink,13,650,'start')+txt(18,223,'Switch bit',ink,13,650,'start');
 for(let i=0;i<6;i++){
   const x=xx[i],s=seams[i];g+='<g data-k="bit" data-i="'+i+'"><title>Toggle boundary '+s+'</title>'+box(x-33,35,66,197,bit(i)?'#faebe4':'#eef4f1');
   g+=txt(x,56,'Cut '+s,bit(i)?rust:sea,13,650)+txt(x,177,join(plan.word,s),grey,14,500)+txt(x,200,join(a.word,s),ink,14,600)+txt(x,223,bit(i),bit(i)?rust:sea,15,700)+'</g>';
 }
 g+='<g pointer-events="none">';
 for(let p=1;p>=0;p--){
   let r=p,start=108;
   for(let i=0;i<=6;i++){
     const x=i<6?xx[i]:824;
     g+=line(start,yy[r],x-25,yy[r],p?'#a6b7b8':r?rust:sea,p?2:4);
     if(i==6)break;
     const next=r^bit(i);
     g+='<path d="M'+(x-25)+' '+yy[r]+' C'+x+' '+yy[r]+' '+x+' '+yy[next]+' '+(x+25)+' '+yy[next]+'" stroke="'+(p?'#a6b7b8':bit(i)?rust:r?rust:sea)+'" stroke-width="'+(p?2:4)+'" fill="none"/>';
     start=x+25;r=next;
   }
 }
 g+='<circle cx="446" cy="'+yy[early]+'" r="8" fill="'+gold+'" stroke="white" stroke-width="2"/></g>';
 for(let row=0;row<2;row++){
   let top=277+row*124;
   g+=txt(18,top-8,row?'24–46    /    Rollback':'01–23    /    Preparation and diagnostic',ink,16,650,'start');
   g+=txt(800,top-9,row?'All eight values restored':'Gold column marks the target',grey,13,500,'end');
   g+=txt(18,top+40,'Plan',grey,14,500,'start')+txt(18,top+68,'Actual',ink,14,600,'start');
   for(let k=0;k<23;k++){
     let i=row*23+k,x=99+31*k,changed=plan.word[i]!=a.word[i];
     g+='<g data-k="at" data-i="'+(i+1)+'"><title>Inspect cut '+(i+1)+'</title>'+box(x-14,top,28,80,i==16?'#f9e6bd':'#f4f5f1',i+1==cut?ink:'none');
     g+=txt(x,top+16,i+1,grey,12)+txt(x,top+40,plan.word[i],grey,16,500);
     g+=box(x-12,top+47,24,29,changed?'#f9ded0':'#dfefea')+txt(x,top+68,a.word[i],changed?rust:sea,17,650)+'</g>';
   }
 }
 $('#chart').innerHTML=g+'</svg>';
}
function save(s,n,m){
 const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([s],{type:m}));a.download='seam-'+bank+'-'+mask+'.'+n;a.click();setTimeout(()=>URL.revokeObjectURL(a.href),1200)
}
document.addEventListener('click',e=>{
 const t=e.target.closest('button,[data-k]');if(!t)return;let d=t.dataset;
 if(d.bank)bank=d.bank;else if(d.bit!==undefined||d.k=='bit')mask^=1<<Number(d.bit??d.i);else if(d.mask!==undefined)mask=+d.mask;else if(d.at!==undefined||d.k=='at')cut=Number(d.at??d.i);
 else if(t.id=='reset'){cut=17;mask=4;bank='E'}else if(t.id=='save')return save(JSON.stringify({bank,mask,cut,seams,...db[bank][mask]}),'json','application/json');else if(t.id=='vector')return save($('svg').outerHTML,'svg','image/svg+xml');
 render();
});
$('#cut').oninput=e=>{cut=+e.target.value;render()};
document.onkeydown=e=>{if(e.altKey||e.ctrlKey||e.metaKey)return;if(/^[1-6]$/.test(e.key))mask^=1<<(+e.key-1);else if(e.key==='ArrowLeft'||e.key==='ArrowRight'){e.preventDefault();cut=Math.min(46,Math.max(0,cut+(e.key==='ArrowRight'?1:-1)))}else return;render()};
render();
</script></html>
