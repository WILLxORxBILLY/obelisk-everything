const $=id=>document.getElementById(id), html=(id,v)=>$(id).innerHTML=v;
const val=id=>$(id).value, selected=(yes)=>' aria-pressed="'+!!yes+'" ';
const options=(xs)=>xs.map(([k,v])=>`<option value="${k}">${v}</option>`).join('');
const table=(heads,rows)=>'<div class="scroll"><table><thead><tr>'+heads.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+rows.map(row=>'<tr>'+row.map(x=>'<td>'+x+'</td>').join('')+'</tr>').join('')+'</tbody></table></div>';
const stats=(data)=>data.map(([a,b,t])=>`<div class="stat ${t?'active':''}">${a}<strong>${b}</strong></div>`).join('');
const format=n=>n.toLocaleString('en-US');
function grid(ys,xs,draw,top=''){
 return '<div class="grid" style="grid-template-columns:repeat('+(xs.length+1)+',1fr)">'+[top,...xs].map(x=>'<span class="axis">'+x+'</span>').join('')+ys.map((y,i)=>'<span class="axis">'+y+'</span>'+xs.map((x,j)=>draw(i,j)).join('')).join('')+'</div>'
}
function shade(v,high=false){return v==null?'ghost':v<0?'neg':v===0?'cell':high?'deep':'pos'}
const cell=(v,c)=>`<span class="${c}">${v}</span>`;
const bins=seq(6),cuts=seq(5,i=>i+1),ij=pairs.map(x=>x.join('')),tk=schedule.map(x=>x.join('·'));
function triangle(T,active=0){
 const peak=Math.max(...T);
 return grid(bins,bins,(i,j)=>{
   const x=T[slot(i,j)];
   return i>j?cell('',''):cell(digits(x),shade(x,x>peak*.56)+(j<active?' selected':''))
 },'i / j');
}
let state,now=1,cut=2,coord=4,masked=new Set(),loss=0;
function choose(key){
 $('fixture').value=key;
 const [label,T,R]=gallery[key];
 state={...experiment(T,R),label};now=1;cut=2;coord=key==='corner'?3:key==='far'?9:key==='odd'?0:4;
 masked.clear();$('keep').value='4';$('view').value='trajectory';update();
}
function panel(id){
 document.querySelectorAll('main>section').forEach(s=>s.hidden=s.id!==id);
 document.querySelectorAll('#tabs button').forEach(b=>b.setAttribute('aria-pressed',String(b.dataset.panel===id)));
}
function setTick(t,k=cut){
 now=t;cut=k;renderWalk();
}
function renderWalk(){
 const {trajectory:X,reference:R,d,raw,zero}=state,t=now,k=cut,D=denominator(t);
 const T=X[t],Z=R[t],H=lifted(delta(T,Z)),a=schedule.findIndex(p=>p[0]===t&&p[1]===k);
 const view=val('view'),shown=view==='change'?delta(T,Z):state[view][t];
 html('headline',state.label+' · '+(t?'tick '+t:'input'));
 html('contrast',eq(state.R,second)?(eq(state.T,second)?'Compare I':'Compare II'):'Compare base');
 $('back').disabled=t===0;$('step').disabled=t===4;
 html('ticks',seq(5,n=>`<button data-n="${n}" ${selected(t===n)}>${n?'Tick '+n:'Input'}<small>${[0,3,5,8,10][n]} retained</small></button>`).join(''));
 html('den',`Divide entries by ${format(D)}. The outline marks max(i,j) &lt; ${k}.`);
 html('mass',triangle(shown,k));
 html('details',`Row totals　${margins(shown)[0].map(digits).join(' · ')}<br>Column totals　${margins(shown)[1].map(digits).join(' · ')}`);
 html('denH',`${format(2*D)} H at tick ${t}, relative to ${eq(state.R,second)?'pairing II':'the dense base'}.`);
 html('H',grid(cuts,cuts,(i,j)=>cell(signed(H[i][j]),shade(H[i][j])+(i===j?i===k-1?' selected':' diag':'')),'a / b'));
 html('explainH',`At cut ${k}, half the diagonal entry gives ${signed(H[k-1][k-1]/2)} in numerator units. The receiver cannot inspect this grid.`);
 let content='<span>Tap</span>'+seq(4,q=>'<span>Tick '+(q+1)+'</span>').join('');
 for(let i=1;i<=3;i++){
   content+='<span>'+i+'</span>';
   for(let n=1;n<=4;n++){
     const l=schedule.findIndex(([u,h])=>u===n&&h===i);
     content+=l<0?'<span class="skip">Off</span>':`<button data-n="${n}" data-k="${i}" ${selected(n===t&&i===k)} class="${n<=t&&d[l]?'shade':''}">${n<=t?raw[l]:'·'}<small>${n<=t?'Δ '+signed(d[l]):'Later'}</small></button>`
   }
 }
 html('samples',content);
 html('tapNote',a<0?'This position has no scheduled acquisition. Choose an active tile to inspect its measurement.':`Tick ${t}, cut ${k}　 /　 ${raw[a]} − ${zero[a]} = <b>${digits(d[a])}</b>. The exact mass difference is ${frac(d[a],D)}.`);
 const q=+val('square'),[i,j]=pairs[q];
 $('minus').disabled=modified(-1).some(x=>x<0);$('plus').disabled=modified(1).some(x=>x<0);
 html('squareNote',`Positive move adds to (${i-1},${j-1}) and (${i},${j}), subtracts from (${i-1},${j}) and (${i},${j-1}).`);
}
function modified(v){return plus(state.T,square(unit(+val('square'),v)))}
function move(v){
 state={...experiment(modified(v),state.R),label:'Edited pairing'};
 now=0;cut=1;$('view').value='trajectory';coord=+val('square');$('fixture').value='custom';update();
}
function renderHistory(){
 const {d,raw,zero}=state,u=+val('keep');
 const hist=d.map((v,i)=>masked.has(i)||(u<0?schedule[i][0]!==4:schedule[i][0]>u)?null:v);
 const sol=recover(hist),known=hist.map(v=>v!=null),r=known.filter(Boolean).length;
 const bitCount=sum(schedule.map(([t],i)=>known[i]?5+2*t:0));
 html('recoveryStats',stats([['Equation rank',r+' / 10'],['Exact value bits',bitCount],['Fixed coordinates',sol.filter(v=>v!=null).length+' / 10',true],['Free directions',10-r]]));
 html('record',table(['Use','Tick · cut','Value','Base','Δ'],tk.map((t,i)=>[`<input type="checkbox" aria-label="Retain ${t}" data-index="${i}" ${known[i]?'checked':''}>`,t,raw[i],zero[i],signed(hist[i])])));
 html('equation','Select a cell to see its decoder. Each integer U is 48 times the initial H. The symmetric half repeats the same ten values.');
 html('coordinates',grid(cuts,cuts,(i,j)=>{
   if(i===j)return cell(0,'cell diag');
   const p=ij.indexOf(''+(Math.min(i,j)+1)+(Math.max(i,j)+1));
   return `<button data-p="${p}" aria-label="U ${ij[p]}" class="${shade(sol[p])}" ${selected(coord===p)}>${signed(sol[p])}</button>`
 },'a / b'));
 const row=inverse12[coord],nz=seq(10).filter(j=>row[j]);
 const missing=nz.filter(j=>!known[j]);
 const formula=nz.map(j=>signed(row[j])+' × Δ'+(j+1)).join(' ');
 html('inverse',`<b>12 U<sub>${ij[coord]}</sub></b> = ${formula.replace(/^\+/,'')}<br>`+(missing.length?'Missing measurement '+missing.map(j=>j+1).join(', '):'Recovered U = '+digits(sol[coord])+'　 /　H = '+frac(sol[coord],48))+'. Rows Δ1…Δ10 follow time order.');
 const inv=val('matrix')==='inverse',A=inv?inverse12:M;
 html('matrixBox',grid(inv?ij:tk,inv?tk:ij,(i,j)=>cell(A[i][j]?digits(A[i][j]):'·',(!known[inv?j:i])?'ghost':shade(A[i][j])+((inv?i:j)===coord?' selected':'')),inv?'U':'t · k'));
 html('matrixNote',(inv?'Each row reconstructs one U coordinate after division by 12. Columns are indexed by tick and cut.':'Each row forms one difference. Columns are indexed by the two interior cuts.')+' Grey bands mark discarded measurements. The acquisition determinant is −12. Retained rows stay independent.');
}
function record(X,b,mode){
 const flags=[0,0,b,1];
 const windows=schedule.map(([t,k],i)=>{
   const m=i===1?mode:'live',a=m==='substitute'?1:k;
   const scalar=m==='omit'||m==='duplicate'?0:tap(X.trajectory[t],a);
   const count=['omit','bypass'].includes(m)?0:m==='duplicate'?2:1;
   const id=count===1?1+16*a:0;
   return {t,k,a,scalar,id,count,bit:count===1?flags[a]:0,valid:id===1+16*k&&count===1};
 });
 const ok=windows.every(w=>w.valid);
 const K=ok?1+((X.decoded[4]!==0)^b):0;
 return {windows,ok,K,next:K?flags[K]:0};
}
function renderContacts(){
 const mode=val('mode'),b=+val('bit'),{windows,ok,K,next}=record(state,b,mode),w=windows[1];
 html('chain',stats([['Scalar numerator',w.scalar],['Site code',w.id],['Recorded hits',w.count],['Reply rail',w.bit],['Continue',ok?'Tap '+K:'Off',ok]]));
 const why={
 live:'The measured change occurred on the installed recipient.',
 omit:'The window is absent. Its value rail stays blank.',
 bypass:'The scalar is available without an effective turn. The site code remains zero.',
 substitute:'The response comes from tap 1. A live identity of 17 contradicts the requested 33.',
 duplicate:'Two contacts in one window cancel both the value and the XOR receipt. The separate hit counter still shows two.',
 shadow:'The measured change took place on a copy. The recorded fields match the live return, but the real tap was never hit.'};
 html('result','<b>'+(ok?'Accepted':'Refused')+'</b>　'+why[mode]);$('result').className='note '+(ok&&mode!=='shadow'?'good':'warning');
 html('windowList',table(['Tick · cut','Value','ID','Hits','Reply','Check'],windows.map((u,i)=>[i===1?'<b>1 · 2</b>':tk[i],u.scalar,u.id,u.count,u.bit,u.valid?'Match':'Failed'])));
 const r=1+2*(w.a===2?b:0);
 html('event','At tick 1, tap 2 should return 33. '+(w.count?`The ${mode==='shadow'?'copy of ':''}slot at ${w.a} follows ${r} → ${r^17} → ${r}${w.count===2?' twice':''}.`:'There is no measured pulse.'));
 html('code',seq(10,i=>'<span>'+((w.id>>(9-i))&1)+'</span>').join(''));
 html('next',ok?`<p>U<sub>23</sub> = ${state.decoded[4]}. Compare with zero and XOR the response ${b}.</p><h3>Tap ${K}　→　ID ${1+16*K}　→　reply ${next}</h3>`:'<p>The identity and count guard fails. No effective follow-up is requested.</p>');
}
function renderRestore(){
 const a=evolve(collision),b=evolve(otherCollision);
 const {trajectory,reference,rebuilt,T}=state;
 const p=[[T,rebuilt,'Original input','Rebuilt from measurements','The retained ten values and known reference recover all 21 input entries. Reversing a register schedule is a separate operation.'],
 [trajectory[4],reference[4],'Incoming at tick 4','Reference at tick 4','The final column profiles '+(eq(margins(trajectory[4])[1],margins(reference[4])[1])?'agree':'differ')+'. Compare Pairing I with II or try the odd band. The full tables may still differ.'],
 [a[0],b[0],'K+ at input','K− at input','Different margins here place the two inputs outside a common decoder promise. Each table has mass 24 in integer units.'],
 [a[1],b[1],'K+ after one tick','K− after one tick','A full-state collision. The two initial tables now agree cell for cell. Their initial margins differed. Every subsequent tick on these inputs agrees.']][loss];
 html('compare',['Reconstruct','Tick 4','Collision inputs','Collision after tick 1'].map((s,i)=>`<button data-loss="${i}" ${selected(i===loss)}>${s}</button>`).join(''));
 html('leftGrid',triangle(p[0]));html('rightGrid',triangle(p[1]));html('leftTitle',p[2]);html('rightTitle',p[3]);
 html('lossNote',p[4]);html('verdictLoss',`Different cells　 <b>${delta(p[0],p[1]).filter(Boolean).length} / 21</b>　 ·　 Margins ${eq(margins(p[0]),margins(p[1]))?'match':'differ'}`);
}
