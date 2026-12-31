'use strict';
const $=id=>document.getElementById(id), put=(id,s)=>$(id).innerHTML=s, val=id=>$(id).value;
const seq=(n,f=i=>i)=>Array.from({length:n},(_,i)=>f(i)),sum=a=>a.reduce((x,y)=>x+y,0),xor=a=>a.reduce((x,y)=>x^y,0);
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b), test=(condition,msg)=>{if(!condition)throw Error(msg)};
const table=(heads,rows,chosen=-1)=>'<div class="scroll"><table><thead><tr>'+heads.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+rows.map((row,i)=>'<tr'+(i===chosen?' class="current"':'')+'>'+row.map(x=>'<td>'+x+'</td>').join('')+'</tr>').join('')+'</tbody></table></div>';
const metrics=items=>'<div class="metrics">'+items.map(([k,v,hl])=>'<div class="metric'+(hl?' hl':'')+'">'+k+'<strong>'+v+'</strong></div>').join('')+'</div>';
const note=(id,msg,cls='')=>{$(id).className='note '+cls;put(id,msg)};
const bit=(x,i)=>x>>i&1,pop=seq(256,x=>x.toString(2).split('1').length-1),binary=(x,n=4)=>x.toString(2).padStart(n,'0');
const banks={E:[1,2,4,8,16,32,64,128],U:[14,13,11,7,16,32,64,128]},pins=banks.E.slice(4);
const rows=seq(8,i=>(1<<(i^1))|(1<<(i^2))|(1<<(i^4)));
const applyB=seq(256,x=>xor(rows.map((r,i)=>bit(x,i)*r)));
const B=(a,b)=>pop[applyB[a]&b]&1;
const moves=(frame,x)=>banks[frame].map(v=>B(v,x)*v);
const partial=(frame,s,x)=>xor(moves(frame,x).filter((v,i)=>bit(s,i)));
const read=(f,s,x,y)=>B(y,partial(f,s,x));
const ids=s=>seq(4).filter(j=>bit(s,j)).map(j=>j+1);
const setName=s=>s?'{'+ids(s).join(', ')+'}':'∅';
const all=seq(14,i=>i+1).sort((a,b)=>pop[a]-pop[b]||a-b);
const masks=k=>all.filter(s=>!k||pop[s]===k);
function queries(k){
 if(!k)return [[16,32],[16,64],[32,64]];
 if(k===2)return [[16,32],[16,64]];
 return [[16,32],[64,128]];
}
const returned=(f,s,q)=>q.map(([x,y])=>read(f,s,x,y)).join('');
const outcomes=(k,q)=>masks(k).map(m=>[m,returned('E',m,q),returned('U',m,q)]);
const collision=rows=>{for(const a of rows)for(const b of rows)if(a[1]===b[2])return [a[0],b[0],a[1]];return null};
const oneTrial=seq(4,k=>sum(seq(256,j=>+!collision(outcomes(k,[[j&240,(j&15)<<4]])))));
function graph(f,s,x){
 const V=banks[f], delta=moves(f,x),order=[0,1,3,2],cx=i=>57+127*order[i%4],cy=i=>i<4?79:221;
 let edges='',nodes='',count=0;
 for(let i=0;i<8;i++){
  const a=cx(i),b=cy(i),hot=bit(s,i);
  for(let j=i+1;j<8;j++)if(B(V[i],V[j])){
   count++;
   const c=cx(j),d=cy(j),path=b===d&&Math.abs(a-c)>260?'C '+a+' '+(b===79?2:298)+' '+c+' '+(b===79?2:298)+' '+c+' '+d:'L '+c+' '+d;
   edges+='<path d="M '+a+' '+b+' '+path+'" stroke="'+(b===d?'#507085':'#79a99f')+'" stroke-width="'+(b===d?'2.7':'2')+'" fill="none"/>';
  }
  const fill=delta[i]?'#006858':'#f6fafb',text=delta[i]?'white':'#193d51';
  if(hot)nodes+='<circle cx="'+a+'" cy="'+b+'" r="29" fill="white" stroke="#bd561c" stroke-width="3"/>';
  nodes+='<circle cx="'+a+'" cy="'+b+'" r="23" stroke="#47687a" stroke-width="1.5" fill="'+fill+'"/><text x="'+a+'" y="'+(b+6)+'" fill="'+text+'" text-anchor="middle" font-size="17" font-weight="650">'+V[i]+'</text>';
  if(i<4)nodes+='<text x="'+a+'" y="15" text-anchor="middle" font-size="15" fill="#566b77">Site '+(i+1)+'</text>';
 }
 const fig='<svg viewBox="0 -10 495 304" role="img" aria-label="'+f+' contact graph on eight factor values">'+edges+nodes+'</svg>';
 return '<article class="panel"><div class="flex spread"><h3>Frame '+f+'</h3><span class="pill">'+count+' edges</span></div>'+fig+'<p>Green circles contribute. Copper outlines indicate the selected sites.</p>'+metrics([['Full XOR',xor(delta)],['Aperture XOR',partial(f,s,x),true]])+'</article>';
}
let S=1;
function drawGraphs(){
 const x=+val('input'),e=moves('E',x),u=moves('U',x);
 put('int',x);put('launchBits','x = '+binary(x,8));
 put('graphs',graph('E',S,x)+graph('U',S,x));
 put('contrib',table(['Position','E factor','E change','U factor','U change'],seq(8,i=>[bit(S,i)?'<b class="signal">Site '+(i+1)+' · in</b>':(i<4?'Site '+(i+1):'Pin '+banks.E[i]),banks.E[i],e[i],banks.U[i],u[i]])));
 note('why','The change of basis on the first face is O = I ⊕ 𝟙𝟙ᵀ in U. Its orthogonality gives OOᵀ = I. The complete sum FFᵀBx therefore agrees for every x. An aperture changes FFᵀ to F diag(m) Fᵀ, which need not agree.','good');
 for(const el of $('pins').children)el.setAttribute('aria-pressed',String(+el.textContent===x));
}

function showQueries(keepAll=false){
 const k=val('known')==='yes'?pop[S]:0,q=queries(k);
 const n=+val('reads');
 put('reads',q.map((p,i)=>'<option value="'+(i+1)+'">'+(i+1)+' of '+q.length+'</option>').join(''));
 $('reads').value=String(keepAll||!n?q.length:Math.min(n,q.length));
 const r=q.slice(0,+val('reads')),rows=outcomes(k,r),tie=collision(rows);
 put('queries',['E','U'].map(f=>{
  const result=returned(f,S,r);
  return '<article class="panel"><h3>Frame '+f+'</h3>'+table(['Launch x','Reader y','Sum','B(y, sum)'],q.map(([x,y],j)=>[x,y,partial(f,S,x),j<r.length?'<b class="hit">'+read(f,S,x,y)+'</b>':'held out']))+metrics([['Reader bits',result,true],['Possible subsets',rows.filter(a=>a[1+(f==='U')]===result).length]])+'</article>';
 }).join(''));
 note('overlap',tie?'Ambiguity survives. E with '+setName(tie[0])+' and U with '+setName(tie[1])+' both give '+tie[2]+'.':'Every E word is distinct from every U word. The reader can identify the frame. Several subsets may still produce the same word.',tie?'amber':'good');
 put('possibles',table(['Subset','Size','E bits','U bits','Hidden from reader'],rows.map(([s,a,b])=>[setName(s),pop[s],a,b,'<button data-pick="'+s+'">Inspect</button>']),rows.findIndex(a=>a[0]===S)));
 put('one',metrics([['Allowed subsets',rows.length],['Test pairs',256],['One-test solutions',oneTrial[k]],['Minimum tests',q.length,true]]));
 const trick=q.map(([x,y])=>masks(k).find(m=>!read('U',m,x,y)));
 note('drift','Fixed membership is essential. A changing U aperture can use '+trick.map(setName).join(' then ')+' to return '+q.map(()=>0).join('')+' and mimic E.','amber');
}
function gf(a,b){
 let p=0;
 for(;b;b>>=1){if(b&1)p^=a;a=(a<<1)^((a&32)?67:0)}
 return p;
}
function trace(a){let t=0;for(let i=0;i<6;i++){t^=a;a=gf(a,a)}return t}
function tag(){
 const i=+val('address'),y=+val('high'),z=gf(i,y),c=trace(gf(z,y));
 put('tag',metrics([['Site i',i],['y · iy',y+' · '+z],['Trace bits',c+' · '+c],['Receipt',16*z+y,true]]));
}
