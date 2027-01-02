const $=k=>document.getElementById(k),set=(k,s)=>$(k).innerHTML=s;
const teal='#087568',rust='#b04725',navy='#344968',fog='#e0e9e9',gold='#de8e15',ink='#153446';
const rect=(x,y,w,h,c,r=2)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'"/>',
 txt=(x,y,s,a='middle',c='')=>'<text x="'+x+'" y="'+y+'" class="'+c+'" text-anchor="'+a+'">'+s+'</text>',
 dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>',
 path=(d,c,w=2)=>'<path d="'+d+'" stroke-width="'+w+'" fill="none" stroke="'+c+'"/>';
const {proof:P,force:F,spectrum:S}=D;
function drawMap(){
 let q=+$('q').value,r=+$('r').value,A=P.grid[r-8],g=A.line[q-16];
 let s='<span>↓</span>'+A.line.map(b=>'<span>'+b.q+'</span>').join('');
 for(let row of P.grid){
  s+='<span>'+row.r+'</span>';
  for(let b of row.line){
   let c=!b.box?'#d3dce0':!b.ext?'#b34a31':!b.six?'#682438':'#73bdb0';
   s+='<button type="button" class="cell '+(q===b.q&&r===b.r?'sel':'')+'" style="background:'+c+'" aria-label="Q '+b.q+', r '+b.r+'" title="Q '+b.q+', r '+b.r+'" data-q="'+b.q+'" data-r="'+b.r+'"></button>'
  }
 }
 set('matrix',s);set('pair','Q = '+q+' &nbsp; · &nbsp; r = '+r);
 let t=g.residue.findIndex(x=>x),ex=g.ext?'All required residues vanish.':t>=0?'First failure at a = '+t+', residue '+g.residue[t]+' modulo 256.':'Too few sent levels.';
 set('status','<p><b>Volume</b> &nbsp; '+q+' × '+r+' = '+g.volume+'. '+(r>q?'Schmidt rank exceeds Q.':g.volume<256?'Below 256.':'Fits the input.')+'</p><p><b>Exterior test</b> &nbsp; '+ex+'</p><p><b>Degree six</b> &nbsp; '+(!g.box?'Volume already fails.':g.six?'A positive moment table exists in this box.':'A rational negative certificate applies.')+'</p><div class=panel>'+(q<A.low?'Excluded':'Passes these tests')+' · first passing Q at this rank is <b>'+A.low+'</b>.</div>')
}
function sel(q,r){$('q').value=q;$('r').value=r;drawMap()}
$('matrix').onclick=e=>{if(e.target.dataset.q)sel(e.target.dataset.q,e.target.dataset.r)};
for(let [k,q,r]of [['corner',19,14],['first',20,13],['five',32,8]])$(k).onclick=()=>sel(q,r);
$('q').oninput=$('r').oninput=drawMap;drawMap();
let mode=1;
function dual(){
 let d=P.dual[mode],i=+$('which').value-1,t=d.terms[i];
 const logs=d.terms.map(u=>Math.log10(Number(u.weight)/Number(d.denominator)));
 const lo=Math.floor(Math.min(0,...logs)),hi=Math.ceil(Math.max(0,...logs)),y=x=>280-233*(x-lo)/(hi-lo);
 let s=txt(46,20,'Weight / log₁₀ scale','start','val');
 for(let a=lo;a<=hi;a+=Math.max(1,Math.ceil((hi-lo)/8)))s+=rect(47,y(a),528,1,'#c9d4d7')+txt(40,y(a)+4,'10^'+a,'end','tiny');
 s+=rect(47,y(0),526,1,ink);
 logs.forEach((a,j)=>{let x=53+24.8*j;s+=rect(x,y(a),17,Math.max(1,280-y(a)),i===j?rust:teal)+txt(x+8,301,j+1,'middle','tiny')});
 s+=txt(313,336,'Term number • '+d.q+' × '+d.r+' certificate');
 set('weights',s);
 set('term','<h2>Term '+(i+1)+' &nbsp; / &nbsp; '+t.kind+'</h2><p>'+ (t.kind[0]==='w'?'One copy conjugated':'Three copies aligned')+' · '+t.n+' coordinates</p><b>Positive weight</b><p><code>'+t.weight+'<br>÷<br>'+d.denominator+'</code></p><b>Integer direction</b><p><code>['+t.form.join(', ')+']</code></p>');
}
$('d19').onclick=()=>{mode=1;dual()};$('d18').onclick=()=>{mode=0;dual()};$('which').oninput=dual;dual();
let rr=0,visible=true;$('start').value=3;
function loops(){
 let row=F.rows[rr],s='',start=+$('start').value;
 row.twin.forEach((id,j)=>{
  const e=F.edges[id],cx=156+j*307,p=[[cx-92,98],[cx,56],[cx+92,98],[cx-92,212],[cx,254],[cx+92,212]];
  s+=txt(cx,20,'Address '+id,'middle','val');
  let trace=[start];for(let u=0;u<3;u++)trace.push(e[u][trace.at(-1)]);
  for(let a=0;a<3;a++){
   for(let i=0;i<6;i++){
    let l=e[a][i];if(l<i)continue;
    const [x,y]=p[i],[xx,yy]=p[l],off=(a-1)*.20;
    let thick=visible&&(trace[a]===i||trace[a]===l);
    s+=path('M'+x+' '+y+' Q'+((x+xx)/2+(y-yy)*off)+' '+((y+yy)/2+(xx-x)*off)+' '+xx+' '+yy,['#136567','#a74026','#75489a'][a],thick?5:1.5);
   }
  }
  p.forEach(([x,y],i)=>{s+=dot(x,y,16,ink)+dot(x,y,14,visible&&start===i?'#ffdc96':'#fafbfc')+txt(x,y+5,i,'middle','label')});
  s+=txt(cx,299,visible?trace.join(' → '):'Loop hidden','middle','val')+txt(cx,329,'Cut 3 coefficient  '+row.coeffs[j]);
 });
 set('roads',s);
 set('collision','<h2>'+(visible?'Separated by one bit':'Free on the pair record')+'</h2><p>Pair signature <b>'+F.records[row.twin[0]]+'</b> is identical on both. The requested coefficient lists differ.</p><p>Loop bits &nbsp; <b>'+(visible?row.twin.map(i=>F.hit[i]).join(' versus '):'withheld')+'</b></p><p>There are 112 addresses, 110 pair signatures and two unresolved pairs. The loop reading repairs both.</p><div class=notice>Changing the start traces one walk. The bit checks all six possible starts.</div>');
 $('toggle').textContent=visible?'Hide loop reading':'Restore loop reading';
}
$('start').onchange=loops;$('toggle').onclick=()=>{visible=!visible;loops()};$('t1').onclick=()=>{rr=0;$('start').value=3;loops()};$('t2').onclick=()=>{rr=1;$('start').value=1;loops()};loops();
const tables=[...P.tables,{q:64,r:4,ranks:D.physical.ranks}];
set('table',tables.map(d=>'<option>'+d.q+' sent × '+d.r+' retained</option>').join(''));
function heat(){
 let d=tables[$('table').selectedIndex],s='',total=0,non=0;
 for(let o=0;o<2;o++){
  let left=24+o*305,bs=o?'pmc':'pms',list=[...'pmsc'].flatMap(x=>[...bs].map(y=>x+y));
  s+=txt(left+133,22,o?'One conjugated copy':'Three aligned copies','middle','val');
  list.forEach((a,i)=>{
   s+=txt(left+i*22+10,49,a,'middle','tiny')+txt(left-4,68+i*22,a,'end','tiny');
   list.forEach((b,j)=>{
    let name=(o?'w':'s')+a[0]+b[0]+a[1]+b[1],u=d.ranks[name],n=[...name.slice(1)].reduce((v,c,k)=>v*(c==='c'?(k<2?3:2):c==='s'?2:1),1);
    total+=u;non+=Number(u>0);
    s+='<g><title>'+name+' · '+u+' / '+n+'</title>'+rect(left+22*j,54+22*i,20,20,u===0?fog:u<n?'#76b8ac':'#05524f')+'</g>';
   })
  });
 }
 set('heat',s);
 let real=d.q===64,h=d.q===32&&d.r>=29||d.q===19;
 set('pass','<h2>'+d.q+' × '+d.r+' &nbsp; · &nbsp; '+(real?'Actual encoder':h?'Excluded by topology':'Formal table')+'</h2><p><b>288 of 288</b> blocks pass. '+non+' have positive rank. The ranks sum to '+total+'.</p><div class=notice>'+(real?'A tensor product of two quaternionic senders generates these moments.':h?'The bundle condition fails. Passing every cubic squared-norm comparison cannot imply existence.':'The exact moment test passes. No encoder has been inferred from this table.')+'</div><p>These block ranks belong to the proof. They are unrelated to the number of flags sent.</p>');
}
function pick(q,r){$('table').selectedIndex=tables.findIndex(d=>d.q===q&&d.r===r);heat()}
$('real').onclick=()=>pick(64,4);$('bad').onclick=()=>pick(32,32);$('table').onchange=heat;pick(32,32);
function frac(u){let [a,b='1']=u.split('/');return Number(a)/Number(b)}
function tails(){
 let q=+$('trial').value,k=+$('dirs').value,u=S.table[q-1],a=u.caps[k-1],x=i=>60+(i-8)*21,y=f=>40-26*Math.log10(f),best=t=>Math.max(...t.floors.map(frac),t.q===19?frac(S.bound):0);
 set('qo',q);set('ko',k);
 let s=txt(53,19,'Mass after the first q levels','start','val')+rect(x(q)-6,30,12,250,'#f6eac9');
 for(let j=0;j<=9;j++)s+=rect(49,40+j*26,520,1,'#c7d0d0')+txt(43,44+j*26,j?'1e−'+j:1,'end','tiny');
 for(let t of S.table.slice(7,32)){
  let z=best(t),f=frac(t.floors[k-1]);
  if(t.q%2===0)s+=txt(x(t.q),300,t.q);
  s+=dot(x(t.q),y(1-t.q/64),3.2,navy);
  if(z)s+=dot(x(t.q)-2,y(z),4.6,teal);
  if(f)s+=dot(x(t.q)+2,y(f),3.2,rust);
 }
 set('tailplot',s+txt(310,328,'Trial message cut q'));
 set('transport','<h2>q = '+q+' &nbsp; / &nbsp; k = '+k+'</h2><p>The bundle allows at most <b>'+a+'</b> retained directions on the positive subspace. Retained tail after '+a+' ≤ '+k+' × message tail after '+q+'.</p><p>Chosen volume bound &nbsp; <b>'+u.floors[k-1]+'</b></p><div class=notice>Best certified floor here &nbsp; '+(best(u)?best(u).toExponential(6):'zero')+'</div><p>'+(q===19?'The signed certificate uses k = 15. Volume alone gives zero.':'The actual 64-level control has tail '+(1-q/64).toFixed(5)+'.')+'</p>');
}
$('trial').oninput=$('dirs').oninput=tails;$('cap').onclick=()=>{$('trial').value=18;$('dirs').value=13;tails()};$('margin').onclick=()=>{$('trial').value=19;$('dirs').value=15;tails()};tails();
let pairTest=true;
function inspect(){
 let r=+$('rr').value,rows=D.beyond.rows.filter(t=>t.q===32),m=rows[r-8],x=i=>71+i*21,y=v=>48+Math.log10(1+Math.abs(v))*45;
 set('ro',r);
 let s=txt(60,20,'Negative residual • log₁₀(1 + magnitude) downward','start','val')+rect(x(r-8)-10,30,20,215,'#f7e0b7');
 for(let u of [0,-10,-100,-1000,-10000])s+=rect(58,y(u),533,1,'#aebfc3')+txt(50,y(u)+4,u,'end','tiny');
 rows.forEach((t,i)=>{
  let v=frac(t.stress);
  s+=rect(x(i)-6,48,12,y(v)-48,frac(t.first)<0?rust:'#75489a')+dot(x(i),48,4,teal);
  if(i%2===0)s+=txt(x(i),265,t.r);
 });
 set('breach',s);set('ver',(frac(m.first)>0?'Targeted search':'Initial table')+' &nbsp; r = '+r+' &nbsp; • &nbsp; residual <b>'+m.stress+'</b>. Replacement <b>0</b>.');
 let w=370/r; s=txt(12,20,'Probability on each retained coordinate','start');
 for(let i=0;i<r;i++){let h=57*(pairTest?1+Math.cos(i*2*Math.PI/r):1);s+=rect(12+i*w,149-h,w-2,h,i?teal:rust)}
 set('bars2',s+path('M10 92H385',ink,1.3)+txt(12,166,'0','start')+txt(383,166,r-1,'end'));
 set('pairtest',pairTest?'<b>Fails the real pair.</b> The first entry is 2/'+r+' instead of 1/'+r+'.':'<b>All coordinates pass.</b> Each entry is 1/'+r+'.');
}
$('rr').oninput=inspect;$('coord').onclick=()=>{pairTest=false;inspect()};$('line').onclick=()=>{pairTest=true;inspect()};inspect();
