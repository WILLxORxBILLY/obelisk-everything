// All drawings share a 508 x 412 canvas, checked in Chromium.
const ink='#132f42',teal='#00645c',amber='#9d3c0d',gray='#445f70',
 green='#d4eee7',peach='#ffead8',light='#ecf1f3',border='#ccdadd',paper='#fff',blue='#144f7e'
const face='Arial,sans-serif',mono='monospace'
const esc=x=>String(x).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;')
const rect=(x,y,width,height,fill=light,rx=6)=>tag('rect',{x,y,width,height,fill,rx})
const tag=(name,attrs,t)=>'<'+name+' '+Object.entries(attrs).map(([k,v])=>k+'="'+v+'"').join(' ')+(t==null?'/>' : '>'+t+'</'+name+'>')
const text=(x,y,t,b=16,fill=ink,w=400,k='start',f=face)=>tag('text',{x,y,fill,'font-family':f,'font-size':b,'text-anchor':k,'font-weight':w},esc(t))
const center=(x,y,t,b=16,c=ink,w=400,f=face)=>text(x,y,t,b,c,w,'middle',f)
const label=(x,y,t)=>text(x,y,t,14,gray,700)
const line=(x1,y1,x2,y2,stroke=border,w=1)=>tag('line',{x1,y1,x2,y2,stroke,'stroke-width':w})
const map=(s,f)=>s.map(f).join('')
const inset=(t,u,c=teal,b=green)=>rect(18,337,472,60,b)+text(31,361,t,16,c,700)+text(31,383,u,15,ink)
const tile=(title,body)=>tag('svg',{xmlns:'http://www.w3.org/2000/svg',viewBox:'0 0 508 412',role:'img'},'<title>'+esc(title)+'</title>'+rect(0,0,508,412,paper)+text(19,34,title,21,ink,700)+line(18,49,490,49)+body)
const frame=(name,title,sub,first,second,cap,note)=>({name,title,sub,first,second,cap,note})

const row=(y,items,x,s=17,b=ink,w=600)=>map(items,(t,i)=>center(x[i],y,t,s,b,w)),
 heads=(items,x,y=72)=>row(y,items,x,14,gray,700),
 strip=(a,y,w=51)=>map(seq(9),i=>rect(20+i*w,y,w-4,35,!a[i]?light:a[i]==='E'?peach:green)+center(18+(i+.5)*w,y+24,a[i]||'·',20,a[i]==='E'?amber:teal,700,mono)),
 num=x=>String(x).length>20?String(x).slice(0,12)+'… ('+String(x).length+' digits)':String(x),
 chip=(x,y,w,t,c=teal,b=green)=>rect(x,y,w,32,b)+center(x+w/2,y+22,t,16,c,700),
 kv=(a,y=80,dy=40)=>map(a,([k,v],i)=>text(20,y+i*dy,k,16,gray)+text(486,y+i*dy,v,17,ink,700,'end',mono)+line(20,y+i*dy+10,486,y+i*dy+10)),
 bar=(x,y,w,h,f,c=teal)=>rect(x,y,w,h,light,3)+rect(x,y,w*f,h,c,3);
function setup({u,k}){
 const {a,z}=stock(u,k),names=slots[u],t=z.at(-1),a0=roots[u];
 let left=label(20,73,'Source row')+label(20,113,'Current row');
 for(let i=0;i<9;i++){
  left+=center(154+i*39,73,a0[i]||'·',16,gray)+rect(135+i*39,88,37,34,t&&t[3]===i?peach:light)+center(154+i*39,111,a[i]||'·',16,ink,700)
 }
 left+=heads(['step','acting','recipient','guard','writes'],[62,147,246,362,453],146);
 for(const [i,v] of stock(u,7).z.entries()){
  let [j,h,b,m]=v;
  left+=rect(18,155+i*25,470,23,i===k-1?green:i<k?light:paper,2)+row(172+i*25,[['open','silent'][i]||'T'+(i-1),j,h,b,m],[62,147,246,362,453],15,i>=k?gray:ink)
 }
 left+=inset('Ordered bank '+(u?'U':'E')+'    ·    '+k+' / 7 operations','The 64 update requires separate permission.');
 const xy=i=>[230+80*Math.sin(i*Math.PI/2),187-80*Math.cos(i*Math.PI/2)];
 let net='',dots='';
 for(let i=0;i<4;i++){
  for(let j=0;j<i;j++)if(guard(H[i],H[j]))net+=line(...xy(i),...xy(j),teal,2);
  if(P[i])net+=line(72,187,...xy(i),amber,2);
  const [x,y]=xy(i);dots+=chip(x-36,y-16,72,alphabet[i]+' '+H[i]);
 }
 net+=chip(20,171,100,'X   128',amber,peach)+dots+chip(376,171,100,'E   100',blue,light);
 net+=label(20,74,'TARGET')+label(184,74,'PAID ACTORS')+label(390,74,'MARKER')+center(251,316,'A → '+names[0]+'     B → '+names[1]+'     C → '+names[2]+'     D → '+names[3]+'     E → '+names[4],17,ink,700);
 net+=inset('A and C have positive initial comparison.','E crosses all four and compares zero at paid depth 4.');
 return frame('source','What comes from the original eight?','Choose a bank and step through its commissioned installation. The right diagram shows the final paid comparison graph and slot addresses.',tile('Original and current grades',left),tile('Target contacts and cross hits',net),'All six distinct paid pairs compare positively. No transition table supplies these bits.','The graph is computed from the eight-row Gram form. The two orange edges are possible initial choices. They do not issue a command.')
}
function admission({w,a}){
 const s=input(w),out=attempt(s,a),{g,hit,phase,room,trap,b,valid}=out,t=out.out,alias=input('CDDCE');
 let left=strip(w+a,63)+kv([['Paid counts before',s.c.join(' ')],['Offered letter',a],['Measured comparison',b],['Quota available',room?'yes':'no'],['Correct phase',phase?'yes':'no'],['Correct guard',hit?'yes':'no']],132,35);
 const verdict=out.ok?'ADMIT':trap?'REFUSE   ·   dead after payment':'REFUSE   ·   local guard';
 left+=inset(verdict,'Current grade '+g+'    ·    panel y = '+panel(s),out.ok?teal:amber,out.ok?green:peach);
 const m=t.c.reduce((z,v,i)=>z|mask(P[i],v),0);
 let right=label(22,78,'Is there …')+map(['a positive actor still unclosed?','an open negative actor?','an unused negative actor?'],(v,i)=>text(22,117+i*39,v,17)+chip(394,95+i*39,88,!valid?'—':m>>i&1?'yes':'no'));
 right+=heads(['state','counts','grade','panel y'],[96,235,337,434],234)+row(265,['proposed',valid?t.c.join(''):'—',valid?gr(t.c):'—',valid?panel(t):'—'],[96,235,337,434],17,trap?amber:ink)+row(301,['live CDDCE',alias.c.join(''),128,panel(alias)],[96,235,337,434],17,teal);
 right+=inset(trap?'Trap pattern  0 · 0 · 1':!valid?'No candidate to project.':'The proposed inventory can finish.',trap?'The projected destination alone can mislead.':'All admission tests run at the source.',trap?amber:teal,trap?peach:green);
 return frame('admission','Check the source before projecting','The candidate extends a live prefix. Three local tests can pass while the next state has no legal completion.',tile('The proposed operation',left),tile('Completion test and collision',right),'AACBEBC and CDDCE project to grade 128 and panel 1111. Only CDDCE can finish.','Each paid actor has quota two. The four-bit panel y combines the marker flag, closed-actor bits and parity. An admitted E leaves the grade fixed and consumes the opportunity.')
}

function counts({n,m}){
 let d=exactComplete(n,m),[a,b]=d.pair,tot=a+b;
 let left=label(22,82,'Actors by initial comparison')+bar(22,102,464,30,m/n)+text(22,161,m+' positive',17,teal,700)+text(485,161,(n-m)+' negative',17,ink,700,'end');
 left+=kv([['Total',num(tot)],['Positive sign',num(a)],['Negative sign',num(b)]],206,39);
 left+=inset('Exact total length    ·    '+d.bit+' bits','The complete counts are available in the explorer.');
 let right=label(20,81,'Deletion terms per aggregate cell')+map(['odd  /  remove opening P','odd  /  remove closing N','even  /  remove opening N','even  /  remove closing P'],(t,i)=>rect(20,99+i*42,467,35,i%2?light:green)+text(31,123+i*42,t,17,ink,600)+text(470,123+i*42,i%2?'closed':'open',16,teal,600,'end'));
 right+=center(254,301,'Open P  −  open N  =  paid depth mod 2',17,ink,700)+inset(d.size+' memo cells    ·    '+d.arithmetic+' grouped terms','One count pair per visited tuple, including dead cells.');
 return frame('counts','Count labeled words without visiting each profile','Aggregate by unused and open counts within the two initial types. A fixed transparent E contributes no inversion.',tile('Exact signed totals',left),tile('Four grouped predecessor types',right),'Each deletion adds a pair of arbitrary-precision counts. Its parity may swap the two entries.','The terminal histogram is even, so its parity is independent of how labels are ordered. At intermediate profiles, reordering odd-count labels can reverse the sign.')
}
function rewind({s,msg}){
 let w=word(s),ints=incoming(s),pop=undo(s),tot=ways(s);
 let left=strip(w,66)+kv([['Grade',gr(s.c)],['Paid histogram',s.c.join(' ')],['E committed',s.e],['Inversion parity',s.p],['Prefixes in this cell',tot],['Local rank',s.r]],140,34);
 left+=inset(msg||'Decoded from state and local rank','Each pop reads the current state only.');
 let right=heads(['last','start','end excl.','width'],[65,180,300,430]);
 for(const [i,x] of ints.entries()){
  const chosen=x.low<=s.r&&s.r<x.low+x.n;
  right+=rect(18,90+37*i,470,32,chosen?green:light)+row(112+37*i,[x.a,x.low,x.low+x.n,x.n],[65,180,300,430],17,chosen?teal:ink)
 }
 if(!ints.length)right+=center(254,177,'Root has no incoming interval.',19,gray);
 const t=Number(tot);
 for(let j=0;j<t;j++)right+=rect(20+j*468/t,266,468/t-2,32,j===Number(s.r)?amber:[teal,blue][ints.findIndex(i=>i.low<=j&&j<i.low+i.n)&1],2);
 right+=label(20,318,'0')+text(485,318,tot,14,gray,700,'end');
 right+=inset(pop?'Recovered '+pop[0]+'    ·    predecessor rank '+pop[1].r:'Root only',pop?'Subtract the selected interval start.':'No earlier actor can be recovered here.');
 return frame('rollback','Which actor actually arrived last?','Change the local rank, issue an offer or pop an actor. Every interval width is a signed predecessor count.',tile('Reconstructed history',left),tile('Disjoint incoming intervals',right),'AACB and CBAA have equal signed futures. Their last actors differ, so their inverse ranks differ.','The explorer keeps the inventory, marker bit, parity and rank explicitly. It demonstrates interval unranking without packing those fields into the six-bit grade-local code.')
}
const clean=t=>t.toUpperCase().replace(/[^ABCDE]/g,'').slice(0,9);
function fragments({x,y,z}){
 let a=signature(x),b=signature(y),j=compose(a,b),k=signature(z),d=equivalent(j,k);
 const c=[94,228,329,408,465];
 let left=heads(['block','counts','offsets','E at','p'],c);
 for(const [i,v] of [a,b,j,k].entries()){
  left+=rect(18,94+i*51,472,43,i===2?green:i===3?peach:light);
  const h=[x||'ε',y||'ε','join',z||'ε'][i];
  left+=row(121+i*51,[h,v.f.map(t=>t>9?'!':t).join(''),v.a.map(t=>t<0?'·':t).join(''),v.t<0?'·':v.t,v.p],c,16,ink)
 }
 left+=label(21,319,'Offsets are first paid-position parities for A, B, C, D.');
 left+=inset('Crossing bit    ·    '+(a.p^b.p^j.p),'Join parity = left XOR right XOR crossings.');
 let right='';
 for(const [i,Q] of [d.a,d.b].entries()){
  const y=75+i*139;
  right+=label(20,y,i?'Candidate':'Joined block');
  for(let t=0;t<9;t++){
   const u=Q.by.find(q=>q.k===t);
   right+=chip(19+t*52,y+12,45,t,u?.ok?paper:u?amber:gray,u?.ok?teal:u?peach:light)
  }
  right+=text(20,y+73,Q.witness?'Start counts  '+Q.witness.c.join(' ')+'   ·   E flag  '+Q.witness.e:'No productive context',16,Q.witness?teal:amber,700)
 }
 right+=inset((d.ok?'Equivalent':'Distinct')+'    ·    '+d.reason,'Dark cells mark possible incoming paid depths.',d.ok?teal:amber,d.ok?green:peach);
 return frame('fragments','Join two summaries and test a replacement','Change either operand and the candidate fragment. The grouped domain test checks feasibility in all legal left and right contexts.',tile('Signed signatures',left),tile('Admissible entry depths',right),'A productive replacement must preserve every paid multiplicity. Even a valid rewrite saves no hits.','The first-position masks and E offset fix the domain once a context exists. Orange depth cells fail a count or trap test. Gray cells fail local validity or timing. The reduced fragment is atomic on failure.')
}

function intervals({Q,m,x}){
 const d=capacity(P,Q,signature(x),m),z=d.chosen;
 const f=signature(x).f;
 let left=heads(['actor','quota','in block','available before'],[62,154,262,399]);
 for(const i of seq(4)){
  left+=row(112+48*i,[alphabet[i],Q[i],f[i],Q[i]-f[i]],[62,154,262,399]);
  left+=bar(27,124+48*i,454,6,Math.max(0,1-f[i]/Q[i]))
 }
 const req=sum(Q.map((v,i)=>odd(v)*(2*P[i]-1))),r=odd(sum(Q));
 left+=label(22,309,'Full quota balance    ·    '+req+' supplied, '+r+' required.');
 left+=inset('Fragment '+(x||'ε')+'    ·    transparent E cut '+m,'Quota bars show the portion outside the fragment.');
 let right=kv([['Actor scans',d.work],['Endpoint witness trials',d.trials],['Odd-count trials',d.sweep]],86,36);
 if(z){
  const e=i=>i<0?'empty':alphabet[i];
  right+=text(23,210,'Prefix opens with '+e(z.i)+'    ·    suffix ends with '+e(z.j),16,ink,600);
  const X=v=>34+430*v/(d.D||1);
  right+=line(34,264,464,264,border,4)+line(X(z.low),264,X(z.high),264,teal,11);
  right+=tag('circle',{cx:X(z.k),cy:264,r:10,fill:amber});
  right+=center(250,310,'['+z.low+', '+z.high+']    step 2     ·     selected depth '+z.k,17,teal,700)
 }else right+=center(252,257,'No compatible interval.',20,amber,700);
 right+=inset(z?'There is a productive start.':'There is no admissible start.',z?'Orange point meets both timing and balance.':'Try changing the cut, block or quotas.',z?teal:amber,z?green:peach);
 return frame('capacity','When can the quotas grow?','Use arbitrary hit limits on a complete cross-hit graph. A transparent marker is compulsory at the selected depth. The fragment menu uses up to two copies per actor.',tile('Residual quota by actor',left),tile('Feasible depth certificate',right),'After fixing the two endpoint witnesses, attainable sums at fixed parity fill a step-two interval.','The capacity pass counts actor scans inside witness construction and interval tests. It excludes parsing and arithmetic bit costs. Quota values in the explorer are capped for exact browser arithmetic.')
}
function obstruction({m,subset}){
 const w=[1,2,3,4],a=w.map(z=>2*z+1);
 let left='',right='',hit=0;
 for(let i=0;i<4;i++){
  left+=text(20,83+i*62,'Pair '+(i+1),16,ink,600);
  for(let j=0;j<=a[i];j++){
   let c=j===0||j===a[i];
   left+=chip(90+40*j,63+i*62,35,c?'A':'B',c?paper:gray,c?(j===(subset>>i&1)*a[i]?amber:teal):light)
  }
  left+=text(91,113+i*62,'Entry offset  '+(subset>>i&1)*a[i],14,gray,600)
 }
 const value=u=>sum(a.map((v,i)=>v*(u>>i&1))),v=value(subset);
 left+=inset('Selected depth '+v+'   ·   E cut '+m,v===m?'This choice permits the fragment.':'The chosen offsets do not sum to the cut.',v===m?teal:amber,v===m?green:peach);
 right+=label(20,78,'Subset mask and incoming paid depth');
 for(let i=0;i<16;i++){
  let x=19+119*(i%4),y=94+57*Math.floor(i/4),pass=value(i)===m;hit+=+pass;
  right+=rect(x,y,110,48,pass?teal:i===subset?peach:light)+center(x+55,y+18,i.toString(2).padStart(4,'0').split('').reverse().join(''),14,pass?paper:gray,600,mono)+center(x+55,y+40,value(i),18,pass?paper:ink,700)
 }
 right+=inset(hit+' of 16 choices permit E A₁ A₂ A₃ A₄.','A local A is ready only at depths 0 and 2w + 1.',hit?teal:amber,hit?green:peach);
 return frame('boundary','What fails on disjoint edges?','Each pair has one positive A with quota two and one negative B with quota 2w. Orange marks the A that must follow the transparent cut.',tile('Local words forced by the guards',left),tile('Four independent pairs, one cut',right),'The global cut asks whether a subset of 3, 5, 7 and 9 sums to its depth.','Here the four pairs do not interact across edges. Independent shuffles let their local offsets add. Exhausting all 16 masks illustrates this small example only. The proof handles the binary input family.')
}
function scale({n}){
 const list=[...new Set([2,4,8,16,32,n].filter(v=>v<=n))].sort((a,b)=>a-b).map(growth),d=list.at(-1);
 let l=label(20,78,'Bit length of grid size and visited cell count');
 const val=x=>x.toString(2).length,dim=val(d.grid);
 for(const [i,z] of list.entries()){
  let y=95+i*37;
  l+=text(23,y+20,z.n,17,ink,700)+bar(70,y,375,12,val(z.grid)/dim,amber)+bar(70,y+14,375,12,val(z.size)/dim,teal)+text(453,y+10,val(z.grid),12,amber,700)+text(453,y+25,val(z.size),12,teal,700)
 }
 l+=inset('Orange   ·   full labeled grid 3ⁿ','Green   ·   aggregate signed recurrence, one terminal query');
 let r=kv([['Paid actors',d.n],['Labeled grid',num(d.grid)],['Aggregate cells',d.size],['Grouped terms',d.arithmetic],['Count bits',d.bit],['End sign',d.pair[0]>d.pair[1]?'+ more':d.pair[0]<d.pair[1]?'− more':'equal']],83,40)
 r+=inset('No labeled-profile sweep enters this graph.','The grid count is a direct integer power.');
 return frame('growth','Count discovered states and exact output bits','Vary the number of actors with evenly split initial types and quota two. Both series use binary length on the same axis, starting at zero.',tile('State scale by actor count',l),tile('Current terminal query',r),'Grouping shrinks the visited state space. Its arbitrary-precision counts still grow with the output.','The chart reports one independent grouped computation per size. It excludes interpreter compilation, physical reads and delivery. Memo cells do not measure clock time or hardware storage.')
}
const tabs=['Source','Admit','Count','Pop','Join','Quotas','Limits','Scale'];
function base(i){return {i,u:0,k:7,w:'AACBEB',a:'C',n:i===7?64:4,m:i===6?12:2,s:input('ABCDEDABC'),x:i===5?'EA':'AA',y:'CB',z:'CBAA',Q:[4,2,6,4],subset:9}}
function draw(o){return [setup,admission,counts,rewind,fragments,intervals,obstruction,scale][o.i](o)}

