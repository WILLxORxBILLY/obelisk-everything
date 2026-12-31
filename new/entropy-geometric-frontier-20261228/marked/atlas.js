const P=@pull@,hours=@hz@,N=512,w=4/147,d0=6/7;
const pi=(x,m)=>par(x&m),show=(id,v)=>$(id).value=v,opts=a=>a.map(x=>'<option>'+x+'</option>').join(''),r6=range(64),
span36=a=>a.reduce((s,b)=>[...new Set(s.concat(s.map(x=>x^b)))],[0]),
panel=()=>['maskA','maskB','maskC'].map(val), slot=(x,a)=>a.reduce((s,b,i)=>s+(pi(x,b)<<i),0),
label=(x,k)=>({none:0,tag:P.tags[x],both:slot(x,[15,60]),pair:slot(x,[1,40]),X:x,fault:P.tags[x]?0:1,cut:+[0,5,11,14].includes(P.tags[x]),book:P.book[x],custom:k==='custom'?slot(x,panel()):0})[k]??pi(x,+k);
let cells36,u36;
function dist(k,q='h',offset=0){
 let s=new Map;
 for(let i=0;i<512;i++){
  let j=label(P.X[i],k);if(!s.has(j))s.set(j,[0,0]);s.get(j)[P[q][(i+offset)%512]]++
 }
 return [...s].sort((a,b)=>a[0]-b[0]).map(([i,[a,b]])=>({i,a,b,n:a+b,m:(a-b)/(a+b),v:4*a*b/(a+b)**2}))
}
function plane(){
 let {a,b,n,m,v}=cells36[$('fibre').selectedIndex],z=Math.acos(m),pt=t=>[225+88*Math.cos(t),112+88*Math.sin(t)];
 let str=path(seq(t=>pt(t*tau)),light,2)+line([115,112],[335,112],steel)+line([225,11],[225,213],steel);
 str+=path(seq(t=>pt(t*z)),red,4)+line([225,112],pt(z),teal,3)+dot(pt(z),6,teal)+txt([225,242],'Angle  '+fmt(z*360/tau)+'°   •   mean  '+frac(a-b,n));
 set('rot',svg(str,260));set('rotN','1 − m² = '+frac(4*a*b,n*n)+' · '+(m===0?'Quarter turn. Both signs carry exactly half the mass.':Math.abs(m)===1?'Pure cell. Only a scalar action survives. The angle is a limit.':Math.abs(m)===.5?'Finite order with factor three. No 512-step return.':'Infinite signed order. No 512-step return.'))
}
function record(){
 let k=$('view').value,q=$('target').value,sum=0,c=0,l=0;
 cells36=dist(k,q);let m=cells36.length,step=425/m;
 set('dist',svg(cells36.map(({a,b,n,i},j)=>{
  let x=16+step*(j+.5),r=112*a/n;
  return line([x,124],[x,12],red,step*.88)+line([x,124],[x,124-r],teal,step*.88)+(m<=16?txt([x,145],i):'')
 }).join('')+line([6,68],[452,68],'white',2)+txt([230,169],'Conditional share   •   teal +    /    rust −'),183));
 set('cells',table([['Label','+','−','Mean','1 − m²'],...cells36.map(({i,a,b,n,m,v})=>{
  sum+=v*n;c+=g(m)*n;l+=n*Math.log2(512/n);
  return [k==='fault'?(i?'Pass':'Refuse'):i,a,b,frac(a-b,n),frac(4*a*b,n*n)]
 })]));
 set('fibre',opts(cells36.map(x=>x.i)));if(k==='fault')$('fibre').selectedIndex=0;plane();
 u36=w*sum/512;let r2=d0*d0+u36,fair=sum===512,hr=Math.log2(294)+w*l/512;
 set('metrics',stats([['Folded U',fair?'4/147':fmt(u36)],['Conditional C',fmt(c*w/512)],['Spectral S',fmt(g(Math.sqrt(r2)))],['Axial H',fmt(g(d0))]]));
 set('verdict',(fair?'Counted crossing survives. ':'Crossing fails. ')+'3r⁴ − 64U = '+fmt(3*r2*r2-64*u36)+'. Joint classical entropy = '+fmt(hr+c*w/512)+' bits across '+(286+8*m)+' public labels. '+(k==='fault'?'Negative control with zero reader. Status records the actual inverse check.':k==='custom'?'Public masks '+panel().join(', ')+'.':''))
}
function loadView(k){show('target','h');show('view',k);record()}
each('view target',record);each('fibre',plane);
for(let [id,k] of Object.entries({clean:'none',failed:'fault',disclose:'tag',dual:'pair'}))click(id,()=>loadView(k));
click('toFold',()=>{choose(d0,u36===w?4/39:u36/(1-d0*d0));$('root').scrollIntoView()});click('toTrace',()=>$('trace').scrollIntoView());
const app=(a,x)=>a.reduce((q,y,i)=>q^((x>>i&1)*y),0),walk36=(a,x,ops)=>{let pts=[x],flags=[];for(let v of ops){let m=pi(app(a,v),x);flags.push(m);x^=v*m;pts.push(x)}return {x,pts,flags}};
const rect=(x,y,b,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+b+'" height="'+h+'" fill="'+c+'"/>';
let missing=false;
function trace(){
 let i=val('phase'),r=val('rank'),split=$('arm').selectedIndex,q=r===6,x=q?P.X[i]:P.X8[i],e=P.tags[x&63],ops=q?P.word:split?P.A2:P.A,B=q?P.G:P.H,
 V=range(r).map(j=>1<<j),a=pi(x,q?15:255),b=q&&!split?pi(x,60):a;
 if($('roster').selectedIndex)V.splice(0,4,14,13,11,7);
 set('phaseN',i);let map=P.X.map((z,j)=>{
 let x0=7+14*(j%32),y=5+14*Math.floor(j/32);
 return (i===j?rect(x0-2,y-2,16,16,gold):'')+rect(x0,y,11,11,P.h[j]?red:teal)+(P.tags[z]?'':dot([x0+5.5,y+5.5],2.6,'white'))
 }).join('');
 set('map',svg(map,233));set('input',table([['Window rank',P.raw[i]],['Original / four-slide bits',P.t[i]+' / '+P.h[i]],['X in chart',x],['FX',q?e:'No auxiliary'],['Actual slots · low first',range(r).map(j=>x>>j&1).join(' ')]]));
 let rows=[['First',v=>1],['Dwire middle',v=>a^pi(x,v)],['Word middle',v=>b^pi(x,v)],['Difference',v=>a^b],['Dwire final',v=>1^((1^a)*pi(x,v))],['Word final',v=>1^((1^b)*pi(x,v))]];
 let out=txt([6,22],'Resident','start');
 for(let [j,v]of V.entries()){let x0=143+(j+.5)*302/r;
 out+=txt([x0,22],v);
 for(let [n,[name,f]]of rows.entries()){let y=57+34*n;if(!j)out+=txt([6,y+4],name,'start');
 out+=dot([x0,y],12,f(v)?(n===3?red:teal):light)+'<text text-anchor="middle" x="'+x0+'" y="'+(y+4)+'" style="fill:'+(f(v)?'white':ink)+'">'+f(v)+'</text>'}}
 set('diagram36',svg(out,251));set('reply','Middle difference '+(a^b)+' · corrected Q = '+x+' in both paths · reader 51 gives '+P.h[i]+'. '+(q&&!split?'The discrepancy equals the four-slide bit.':'The middle flags agree for all inputs.'));
 let n=ops.length; $('step').max=2*n;$('erase').disabled=!q;
 let j=val('step'),forward=walk36(B,x,ops),cut=missing&&q?forward.x&63:forward.x,back=walk36(B,cut,ops.slice().reverse()),seq0=[...forward.pts.slice(0,-1),...back.pts];
 set('stepN',j+' / '+2*n);
 let points=seq0.map((v,k)=>[14+432*k/(2*n),88-70*v/(q?1023:255)]);
 set('states',svg(line([230,9],[230,99],red)+path(points,blue,1.6)+points.map((p,l)=>dot(p,l===j?5:2.7,l===j?red:teal)).join('')+txt([12,115],'Start','start')+txt([230,115],'Use and return lanes')+txt([449,115],'Inverse','end'),125));
 set('stateInfo','Integer profile at step '+j+' = '+seq0[j]+'. Turn word reaches '+forward.x+'. Inverse starts at '+cut+' and ends at '+back.x+'. '+(back.x===x?'Source restored.':'Source mismatch. Service refuses.')+(missing&&q?' Erasure control active.':''))
}
each('phase roster arm step',trace);each('rank',()=>{missing=false;show('step',val('rank')===6?13:4);trace()});click('next',()=>{show('phase',(val('phase')+1)%512);trace()});
click('go',()=>{missing=false;show('step',+$('step').max/2);trace()});click('undo',()=>{show('step',$('step').max);trace()});click('erase',()=>{missing=true;show('step',$('step').max);trace()});
click('map',e=>{let b=$('map').getBoundingClientRect(),x=Math.floor(((e.clientX-b.left)*460/b.width-7)/14),y=Math.floor(((e.clientY-b.top)*233/b.height-5)/14);if(x>=0&&y>=0&&x<32&&y<16){show('phase',x+32*y);trace()}});
const mids=['maskA','maskB','maskC'];
for(let id of mids)set(id,opts(r6));
function privacy(){
 let v=span36(panel()),z=v.map(m=>m^51),count=z.filter(m=>P.M[m]).length;
 let str='';
 for(let i=0;i<8;i++)str+=txt([66+i*51,18],i)+txt([20,52+i*33],i*8);
 for(let m of r6){
 let a=P.M[m],x=66+(m%8)*51,y=47+(m>>3)*33;
 if(z.includes(m))str+=rect(x-25,y-16,50,32,a?red:teal);
 str+=rect(x-22,y-13,44,26,a?(a>0?'#9ed5cf':'#f7ccba'):'#e4ecea')+txt([x,y+5],a)
 }
 set('chart',svg(str,302));
 let tag=span36([3,4,8,48]),c=v.filter(a=>tag.includes(a)).length;
 set('cost',table([['Public rank',Math.log2(v.length)],['Nonzero signed sums',count],['Private X choices',64/v.length],['Choices after tag',64/span36(panel().concat(tag)).length],['Tag overlap rank',Math.log2(c)],['Largest phase fibre',Math.max(...dist('custom').map(z=>z.n))]]));
 set('safeInfo',(count?'At least one cell is biased.':'The conditional maximum survives.')+' '+(span36(panel().concat(tag)).length===64?'Private tag plus public label recovers X.':'More information is needed for X.'))
 if($('view').value==='custom')record()
}
function setPanel(v){mids.forEach((m,j)=>show(m,v[j]));privacy()}
each(mids.join(' '),privacy);click('keep',()=>setPanel([1,40,0]));click('unsafe',()=>setPanel([1,40,2]));click('reveal',()=>setPanel([15,60,0]));click('apply',()=>{loadView('custom');$('front').scrollIntoView()});
let prior,curve;
function deadline(){
 let k=$('held').value,j=val('lag');set('lagN',j);
 if(k!==prior){curve=range(512).map(t=>dist(k,'h',t).reduce((v,a)=>v+(a.a-a.b)**2/a.n/512,0));prior=k}
 let top=Math.max(...curve),pt=t=>[16+t*426/511,196-170*curve[t]/top],c=pt(j);
 set('loss',svg(line([16,196],[443,196],steel)+line([16,26],[443,26],light)+path(range(512).map(pt),teal,1.4)+line([c[0],16],[c[0],200],red)+dot(c,5,red)+txt([16,17],fmt(top),'start')+txt([16,218],'0','start')+txt([230,218],'Lag')+txt([442,218],'511','end'),229));
 set('lossN',(curve[j]?'Loss '+fmt(curve[j])+' at this lag.':'All active means vanish here.')+' '+curve.filter(v=>!v).length+' of 512 delays remain fair individually. First failure at '+curve.findIndex(v=>v!==0)+'.');
 let a=hours[0].dual[j],b=hours[1].dual[j],a0=hours[0].dual[0],s='';
 for(let i of r6.slice(1)){
  let x=28+50*((i-1)%9),y=26+30*Math.floor((i-1)/9);
  s+=rect(x-21,y-13,42,26,a.includes(i)?'#8cd6c8':a0.includes(i)?'#ecc6b4':'#e7eceb')+txt([x,y+5],i)
 }
 set('remain',svg(s,233));set('limit','Teal keeps both lag 0 and '+j+' ('+a.length+' ingress masks, '+b.length+' tag masks). Rust keeps only lag 0. Gray already fails there.')
}
each('lag held',deadline);for(let [id,j] of [['lastSplit',3],['breakSplit',4]])click(id,()=>{show('held','cut');show('lag',j);deadline()});
function order(){
 let x=val('eight'),guard=$('guard').selectedIndex;
 set('eightN',x);
 let rows=[['Order','1','2','3','4','End']],cut=[];
 for(let [i,a]of [P.A,P.A2].entries()){
 let {x:end,pts,flags}=walk36(P.H,x,a),j=flags.indexOf(0);
 cut.push(j<0?'none':j+1);rows.push(['AB'[i],...a.map((m,k)=>guard&&j>=0&&k>j?'—':m+(flags[k]?' ✓':' ×')),guard&&j!==-1?'Refuse':end])
 }
 set('schedules',table(rows));set('history','First silent slot in A and B · '+cut.join(' / ')+'. '+(guard?'One refusal stops this attempt.':'Total turns continue past a silent slot.'))
 let f='';for(let [j,c]of [1,8,24,48,48].entries()){let x=44+j*92;f+=line([x,181],[x,181-3*c],teal,38)+txt([x,167-3*c],c)+txt([x,208],j)}
 set('tree',svg(f+txt([230,234],'Completed slots'),246))
}
each('guard eight',order);click('miss',()=>{show('eight',1);order()});click('pass',()=>{show('eight',15);order()});
setPanel([1,40,0]);record();trace();deadline();order();
const DS=@descent@;
set('whichR',opts(DS.records.map((r,i)=>(i+1)+' · '+r.action.length+' labels')));
function descend(){
 let mask=val('pm'),n=val('num'),masks=[],rows=[['Visit','Mask','Rank','Crossing']];
 for(let i=1;i<=n;i++){
 masks.push(mask);let v=span36(masks),fail=v.some(a=>P.M[51^a]!==0);
 rows.push([i,mask,Math.log2(v.length),v.includes(51)?'Sign known':fail?'Biased':'Fair']);mask=app(P.D,mask)
 }
 set('grows',table(rows));set('pmN',val('pm'));set('numN',n);
 set('descN','The last nonzero difference is always 51. The joint record '+(span36(masks).includes(51)?'already determines that bit.':'still has both signs in each cell.'));
 let r=DS.records[$('whichR').selectedIndex],q='';
 for(let [i,o]of DS.orbits.entries()){
 let y=15+i*26;q+=txt([6,y+4],'D'+(i+1),'start');
 for(let [j,x]of o.entries()){
 let u=68+j*46;
 if(j)q+=line([u-33,y],[u-12,y],steel);
 q+=dot([u,y],12,[teal,blue,red][r.labels[x]])+'<text style="fill:white;font-size:13px" x="'+u+'" y="'+(y+4)+'" text-anchor="middle">'+x+'</text>'
 }}
 set('orbitR',svg(q,320));set('outR','Successors in label order · '+r.action.join(', ')+'. Worst cell · '+r.peak+' inputs, maximum '+r.mass+' phases. Teal 0 · blue 1 · rust 2.')
}
each('pm num whichR',descend);click('lastR',()=>{show('num',6);descend()});click('optR',()=>{$('whichR').selectedIndex=9;descend()});$('whichR').selectedIndex=9;descend()
