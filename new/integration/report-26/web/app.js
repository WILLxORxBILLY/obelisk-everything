const {F,U,I,plans,fixed,front,cycles,scale}=db,pol={...cycles,...front.tariffs};
const H=id=>$(id).innerHTML,set=(id,v)=>$(id).innerHTML=v,fmt=n=>n.toLocaleString('en-US'),wr=s=>s||'ε',sign=['0','+','−'],vals=(n,f)=>Array.from({length:n},(_,i)=>f(i)).join(''),svg=(w,h,v)=>`<svg viewBox="0 0 ${w} ${h}" xmlns="http://www.w3.org/2000/svg">${v}</svg>`,
txt=(x,y,t,c=null,an='middle',sz=12)=>`<text x="${x}" y="${y}" text-anchor="${an}" style="${c?'fill:'+c+';':''}font-size:${sz}px">${t}</text>`,
ln=(a,b,c,d,v='#365566',size=1)=>`<path d="M${a} ${b}L${c} ${d}" stroke="${v}" stroke-width="${size}"/>`,
dot=(x,y,r,col)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="${col}"/>`,
bar=(v,c)=>`<div class="bar"><i style="width:${100*v}%;background:${c}"></i></div>`,
metric=(t,x,k='')=>`<div class="metric">${t}<div class="value">${x}</div><small>${k}</small></div>`,
opt=(x,t)=>`<option value="${x}">${t}</option>`,
series=(id,a,k,f)=>{set(id,a.map((t,j)=>`<button aria-pressed="${j===k}" class="${j===k?'selected':''}">${t}</button>`).join(''));[...$(id).children].forEach((b,j)=>b.onclick=()=>f(j))};
const width=id=>$(id).clientWidth;
const title={studio:'Studio reference',mirror:'Shortest mirror',work:'Minimum stops · 31',cross:'Reverse order',fast:'Fast · original labels',22:'22 contacts',23:'23 contacts',24:'24 contacts',25:'25 contacts'};
const tab=i=>{
 series('tabs',['History','Contacts','Latency'],i,tab);
 set('question',['How much of the past must cross a cut when the same source can answer 20 questions?','How many paid probes can a full decoding and clean return require, together?','How short can the longest complete transaction be, including the committed words?'][i])
 set('big',[28,22,37][i]);set('bigunit',['handoff labels','total contacts','ticks end to end'][i])
 set('explain',['820 fragments produce 452 distinct signed actions. The largest collision hides 28 histories. Each needs a different label.','Retracing exactly costs 40. A different return order brings the peak down to 22, with the source intact.','One encoder supports all four optimal settings. At 25 contacts, the longest history no longer sets the total price alone.'][i])
}
function part(i,boot=false){
 solo=i;series('modules',mods,i,part)
 set('part',['Five active modules share a carrier. The CAD plates identify functions. The controller counts every internal stop.','A–D apply a guarded turn. E must record its own committed, stationary refusal.','A stable signed action answers each context with denial, plus or minus. Internal data stay on this side.','Four columns of seven. Light j indicates label j, read across rows from back to front. The lower row shows the trit.','Twenty positions hold the selected test addresses. Their order depends on the label and direction.','VIEW presents the actual recovered word. POP uses the prior interval and restores one symbol to the sending tape at a time.'][i])
 if(!boot){$('zoom').value=100;orbit()}
}
const modecolor={CAP:blue,HELD:gold,TEST:mint,VIEW:'#fff3d5',CLEAN:vio,POP:'#f7a38f'};
let frame={},film=[],clock=0,timer,reg,word,jid,fwd,back,fd,bd,wl,focus=22;
function scene(at='answer'){
 stop();reg=$('policy').value;jid=+$('word').value;word=F[jid];
 const plan=pol[reg],labels=front.tariffs[reg]?front.labels:plans[20].labels;
 wl=labels[jid];[fd,bd]=plan.depth[jid];[fwd,back]=plan.orders[wl];
 let ofs=plan.orders.slice(0,wl).reduce((n,v)=>n+v[0].length-1,0)
 const [i,s]=I[jid],val=a=>a===i?s+1:0,h=word.length;
 film=[];let hits=0
 function add(mode,code,desc,display,letter='',pos=-1,addr=-1){
  let trit=addr<0?-1:val(addr)
  if(addr>=0)hits++
  film.push({mode,code,desc,display,letter,pos,addr,trit,label:mode==='HELD'?wl:-1,hits})
 }
 const intro='The label is visible. The signed action stays private. Begin the autonomous RUN cycle.'
 const state=(x,y)=>x+' · '+y,why=a=>`Pay for ${wr(U[a].test[0])} [ · ] ${wr(U[a].test[1])} on support ${a}. ${val(a)?'Signed hit '+sign[val(a)]+'.':'Denial.'}`
 for(let j=0;j<=h;j++){
  let c=word[j-1],d=word.slice(0,j);
  add('CAP',1960+F.indexOf(d),!j?'An empty capture register is ready at the legal left seam.':c==='E'?'E is a real, committed refusal. The payload stays put. Its historical rank changes.':'Commit '+c+' and update the same payload and ordinal in one bound transition.',d,c)
 }
 add('HELD',wl,intro,'')
 add('TEST',28+ofs,'Enter the first test state for this label. No trit has been requested yet.','')
 for(let r=0;r<fd;r++){
    let a=fwd[r],done=r===fd-1
    add(done?'VIEW':'TEST',done?584+jid:28+ofs+r+1,why(a)+(done?(val(a)?' Recovered the history.':' The sole remaining singleton wins by exclusion.'):' Continue.'),done?word:'','',r,a)
 }
 for(let r=bd-1;r>=0;r--){
   let a=back[r];add('CLEAN',1404+ofs+r,why(a)+' The current state routes its own inverse contact. No former reply is supplied.','','',r,a)
 }
 add('HELD',wl,'Clean again. The same label and source can start another round. No answers remain in the controller.','')
 for(let j=h;j>=0;j--){
  let d=word.slice(0,j)
  add('POP',2780+F.indexOf(d),j===h?'Unseal the attained pair into the chronological ordinal. No history input arrives here.':(word[j]==='E'?'Undo the E receipt without a payload write.':'Undo '+word[j]+' on the held payload.')+(j?' Return its actual command.':' Source tape and entry payload restored.'),d,word[j]||'')
 }
 if(film.length!==2*h+fd+bd+5)throw Error('tick count')
 if($('ready').checked)add('CAP',1960,'One fixed swap returns to empty CAP. The complete starting controller, supply and payload are ready.','')
 $('tick').max=film.length-1
 seek(at==='answer'?h+2+fd:at)
}
function seek(t){
 clock=Math.max(0,Math.min(t,film.length-1));$('tick').value=clock;frame=film[clock];
 $("step3d").max=film.length-1;$("step3d").value=clock;set("code3d",clock+" · "+frame.mode+" · "+wr(word));
 set('now',clock+' / '+(film.length-1));set('phase',frame.mode);set('state','code '+frame.code);set('detail',frame.desc)
 set('letters',vals(9,i=>'<b>'+(frame.display[i]||'·')+'</b>'))
 set('meters',metric('Handoff label',wl,'shared by '+(fwd.length+fwd.filter(i=>F.filter((_,j)=>I[j][0]===i&&(front.tariffs[reg]?front.labels:plans[20].labels)[j]===wl).length===2).length)+' histories')+metric('Contacts used',frame.hits+' / '+(fd+bd),fd+' forward · '+bd+' return')+metric('Hidden support',I[jid][0]+' '+sign[I[jid][1]+1],'readable by trits only')+metric('Actual length',word.length,'counts committed E'))
 set('log','<span style="color:'+blue+'">Capture</span> → <span style="color:'+mint+'">Test</span> → View → <span style="color:'+vio+'">Clean</span> → <span style="color:#f7a38f">Pop</span><br>Word to return · <code>'+wr([...word].reverse().join(''))+'</code>')
 set('steps',film.map((x,j)=>`<button title="${j} · ${x.mode} ${x.code}" aria-label="Tick ${j}, ${x.mode}" class="${j===clock?'here':j<clock?'past':''}" style="background:${modecolor[x.mode]}">${x.letter||sign[x.trit]||x.mode[0]}</button>`).join(''))
 ;[...$('steps').children].forEach((v,j)=>v.onclick=()=>{stop();seek(j)})
 braid();redraw()
}
function braid(){
 let w=width('braid'),m=65,x=w-m,y=j=>40+16*j,ink='',keys=''
 let normal=I[jid][0],a=frame.addr>=0?frame.addr:normal
 for(let [i,u] of fwd.entries()){
   let j=back.indexOf(u),z=a===u,c=z?gold:i<fd&&j<bd?'#63c8c2':'#406376'
   ink+=`<path d="M${m} ${y(i)} C${w*.44} ${y(i)},${w*.56} ${y(j)},${x} ${y(j)}" fill="none" stroke="${c}" opacity="${z?1:.68}" stroke-width="${z?3.8:1.4}"/>`
   for(let [v,p,k,color]of [[m,i,fd,mint],[x,j,bd,vio]]){
    let active=p<k,fl=p===fwd.length-1;
    keys+=dot(v,y(p),z?4:2.6,z?gold:active?color:'#426172')+txt(v+(v===m?-8:8),y(p)+4,(fl?'* ':'')+u,z?gold:active?fg:null,v===m?'end':'start')
   }
 }
 set('braid',svg(w,y(fwd.length)+2,ink+keys+txt(6,14,'Scan ↓',mint,'start')+txt(w-5,14,'↑ Clean',vio,'end')))
 set('braidkey','* Untested fallback · gold marks support '+a+'. Read down the left to the decision, then climb the used positions on the right. Each endpoint shows a support ID.')
}
function stop(){$("run3d").textContent="Play 3D";clearInterval(timer);timer=null;$('play').textContent='Play'}
function selectWord(w){$('word').value=F.indexOf(w);scene()}
$('tick').oninput=e=>{stop();seek(+e.target.value)}
$('prev').onclick=()=>{stop();seek(clock-1)};$('next').onclick=()=>{stop();seek(clock+1)}
$('play').onclick=()=>{if(timer)return stop();if(clock===film.length-1)seek(0);$('play').textContent='Pause';timer=setInterval(()=>{seek(clock+1);if(clock===film.length-1)stop()},420)}
$('ready').onchange=$('word').onchange=$('policy').onchange=()=>scene()
$('sync').onclick=()=>{part(0);$('bench').scrollIntoView()}
$('longest').onclick=()=>selectWord(F[pol[reg].depth.findIndex(([x,y],i)=>x+y+4+2*F[i].length===pol[reg].ticks)])
$('denied').onclick=()=>{let labels=front.tariffs[reg]?front.labels:plans[20].labels;selectWord(F.find((w,j)=>I[j][0]===pol[reg].orders[labels[j]][0].at(-1)))}
$('twin').onclick=()=>selectWord(word==='AABC'?'BCAA':'AABC')
function grid(w,h,ys,y,m=35){return ys.map(v=>ln(m,y(v),w-15,y(v))+txt(m-7,y(v)+4,v,null,'end')).join('')}
function bounds(j){
 focus=j;let w=width('curve'),h=230,y=t=>h-34-13*(t-35),x=t=>48+(w-78)*(t-22)/4
 let base=grid(w,h,[36,38,40,42,44],y),pts=[43,39,38,37,37]
 pts.forEach((t,i)=>{
   let a=x(22+i),b=y(t),c=j===22+i?gold:mint
   if(i<4)base+=ln(a,b,x(23+i),b,mint,2)+ln(x(23+i),b,x(23+i),y(pts[i+1]),'#499486',1)
   base+=`<g data-p="${22+i}">${dot(a,b,7,c)+txt(a,b-14,t,c)+txt(a,215,i===4?'26+':22+i,c)}</g>`
 })
 set('curve',svg(w,h,base));document.querySelectorAll('[data-p]').forEach(n=>n.onclick=()=>bounds(Math.min(25,+n.dataset.p)))
 series('points',['22','23','24','25'],j-22,t=>bounds(t+22))
 $('points').insertAdjacentHTML('beforeend','<button id="load">Load trace ↑</button>')
 $('load').onclick=()=>{$('policy').value=j;scene();$('longest').click();$('trace').scrollIntoView()}
 set('verdict','At most '+j+' paid probes in both directions together. Optimal time <strong>'+pts[j-22]+' ticks</strong>. Every point uses the same 28-label assignment. The return order can change.')
 const test=[42,38,37,36][j-22],limit=j===25?40:j,z=[1,5,24,74,100,112,100,84,56,28],
 credit=z.reduce((n,v,d)=>n+v*Math.min(limit,test-4-2*d),0)
 set('lower','Suppose '+test+' ticks suffice')
 if(j===22){
  set('charge',`<div class="barlabel">21 supports · two scans <code>460 positions</code></div>${bar(1,mint)}<div class="barlabel">20 × 22 + 1 × 20 <code>460 credits</code></div>${bar(1,gold)}<div class="line">First forward + last return ≤ 1 + 20</div><div class="line">First return + last forward ≤ 1 + 20</div>`)
  set('obstruction','One label must hold 21 supports. The nine-letter support is the only one allowed fewer than 22 contacts in this accounting. Both first positions would have to be that support, spending just two of its twenty credits. Tightness fails.')
 }else{
  set('charge',`<div class="barlabel">Required depth sum <code>12,712</code></div>${bar(1,mint)}<div class="barlabel">Available at ${test} ticks <code>${fmt(credit)}</code></div>${bar(credit/12712,gold)}<div class="large"><strong>−${fmt(12712-credit)}</strong><span>missing depth units</span></div>`)
  set('obstruction','Count one job per majority word. Its allowance is the smaller of '+limit+' reads and '+(test-4)+' minus twice its length. Splitting a job adds at least 42 required depth units and at most '+limit+' credits.')
 }
 set('compare','<table><thead><tr><th>Schedule</th><th>Peak reads</th><th>Peak ticks</th><th>Rearmed</th><th>Scan visits</th><th>Clean visits</th><th>Joint stops</th></tr></thead><tbody>'+['studio','mirror','work',22,23,24,25].map(k=>{
  let p=pol[k];return `<tr class="${k===j?'focus':''}"><td>${title[k]}</td><td>${p.reads}</td><td>${p.ticks}</td><td>${p.ticks+1}</td><td>${fmt(p.work[0])}</td><td>${fmt(p.work[1])}</td><td>${fmt(3280+p.work[0]+p.work[1])}</td></tr>`
 }).join('')+'</tbody></table>')
}
const lossOf=u=>{let [a,b]=u.words.map(v=>v.length);return 4*a*b/(a+b)**2}
function gcd(a,b){return b?gcd(b,a%b):a}
function frac(a,b){let k=gcd(a,b);return b===k?''+a/k:(a/k)+'/'+(b/k)}
function fibres(z,word){
 $('support').value=z;let u=U[z], [a,b]=u.words.map(v=>v.length),n=a+b,[l,r]=u.test;
 let w=width('scatter'),y=t=>267-t*232,x=n=>50+(w-89)*Math.log2(n)/Math.log2(44)
 let plot=grid(w,300,[0,.25,.5,.75,1],y,40),grp={}
 for(let u of U){let k=u.words.flat().length+'_'+lossOf(u);grp[k]=(grp[k]||0)+1}
 let seen={},active=''
 U.forEach((u,i)=>{
  let t=lossOf(u),n=u.words.flat().length,k=n+'_'+t,p=(seen[k]||0);seen[k]=p+1
  let cx=x(n)+(p-(grp[k]-1)/2)*Math.min(6,26/grp[k]),cy=y(t)
  let mark=`<g data-i="${i}"><title>${i} · ${n} words · ${t.toFixed(4)}</title>${dot(cx,cy,i===z?7:Math.min(4,1.75+10/grp[k]),i===z?gold:mint)}</g>`
  if(i===z)active=mark;else plot+=mark
 })
 set('scatter',svg(w,322,plot+active+[1,2,4,8,16,32,44].map(i=>txt(x(i),287,i)).join('')+txt(w/2,313,'Words per support · log₂')+txt(40,14,'Sign defect',mint,'start')))
 document.querySelectorAll('[data-i]').forEach(e=>e.onclick=()=>fibres(+e.dataset.i))
 set('supp','Support '+z+' · '+u.volume+' possible exteriors')
 set('ctxt',wr(l)+' [ · ] '+wr(r))
 set('split',`<div class="barlabel"><code style="color:${mint}">+ ${a}</code><span>${n} histories</span><code>− ${b}</code></div><div class="bar" style="background:${gold}"><i style="background:${mint};width:${a/n*100}%"></i></div><div class="grid2">${metric('F09 sign defect',frac(4*a*b,n*n))+metric('Local label floor',Math.max(a,b))}</div>`)
 word=word??u.words.flat()[0]
 set('members',u.words.map((v,j)=>v.map(s=>`<button class="${j?'minus':''} ${s===word?'selected':''}">${wr(s)}</button>`).join('')).join(''))
 ;[...$('members').children].forEach((e,j)=>e.onclick=()=>fibres(z,u.words.flat()[j]))
 set('twins',z===104?'AABC and BCAA have the same signed action. To undo one step, the device must choose C in the first case and A in the second.':'Select any word to inspect its incoming branch widths. Colour shows the sign in this test.')
 let v=1,link='';for(let j=0;j<=word.length;j++){
   let i=I[F.indexOf(word.slice(0,j))][0],p=U[i].words.flat().length
   link+=(j?` <code>→ ${word[j-1]} · ${frac(v,p)} →</code> `:'')+`<span class="tag">${i} / ${p}</span>`;v=p
 }
 set('chain',`<h3>Append gain along ${wr(word)}</h3>Support ID / width &nbsp; · &nbsp; edge labels show the actor and 1 − defect<br>${link}<div class="row"><span>The gains telescope to ${frac(1,v)}. Return the actual last letter ${word.at(-1)||'∅'}.</span><button id="follow">Open history ↑</button></div>`)
 $('follow').onclick=()=>{selectWord(word);$('trace').scrollIntoView()}
}
$('support').onchange=()=>fibres(+$('support').value)
$('collision').onclick=()=>fibres(104,'AABC');$('full').onclick=()=>fibres(326,'ABCDEDCBA');$('loss').onclick=()=>fibres(U.findIndex(x=>lossOf(x)===1))
function bill(){
 let b=+$('B').value,{price:q,freq}=plans[b],w=width('plot'),y=t=>210-t*.225,x=i=>41+(w-66)*i/20
 set('budget',b)
 let s=grid(w,245,[0,200,400,600,800],y)+ln(x(b),16,x(b),210,gold)
 for(let [ys,c]of [[fixed,gold],[plans.map(p=>p.price.k),mint]]){
  for(let i=0;i<=20;i++){
    if(i)s+=ln(x(i-1),y(ys[i-1]),x(i),y(ys[i]),c,1.6)
    s+=dot(x(i),y(ys[i]),i===b?6:2.4,c)
  }
 }
 set('plot',svg(w,245,s+[0,5,10,15,20].map(v=>txt(x(v),231,v)).join('')))
 let lo=Math.ceil(584/(b+1)),lo2=Math.ceil(820/(2*b+1))
 set('price',`<div class="grid2">${metric('Label-dependent',q.k,'20 tests reach 28')+metric('Globally fixed',fixed[b],'299 tests reach 28')}</div><div class="line">K = max(28, ${lo}, ${lo2})</div><div class="line">${q.P} paired letters of opposite sign · ${q.Q} scan addresses</div><div class="line">${fmt(q.reader+1640)} public codes · ${fmt(q.k*452)} rectangular handoff pairs</div>`.replace('paired letters','paired jobs'))
 set('states',fmt(q.stops)+' occupied joint stops')
 set('stopbars',[[3280,'Capture, held, view, pop',blue],[q.V,'Scan',mint],[q.V,'Clean',vio]].map(([n,l,c])=>`<div class="barlabel">${l}<span>${fmt(n)}</span></div>${bar(n/7472,c)}`).join(''))
 let m=width('hist'),dx=(m-28)/freq.length,mx=Math.max(...freq.map(z=>z[1]))
 set('hist',svg(m,110,freq.map(([n,c],j)=>`<rect x="${14+j*dx}" y="${83-c/mx*61}" width="${dx*.8}" height="${c/mx*61}" fill="${mint}"><title>${c} histories · depth ${n}</title></rect>`+((!(j%Math.ceil(26/dx))||j===freq.length-1&&dx>24)?txt(14+(j+.4)*dx,102,n)+txt(14+(j+.4)*dx,76-c/mx*61,c,fg):'')).join('')))
 set('cost','Mirrored reading costs up to '+q.read+' probes. Keeping both halves of the tape inside raises the stop count to '+fmt(q.stops+9110)+'.')
}
$('B').oninput=bill;$('floor').onclick=()=>{$('B').value=20;bill()};$('none').onclick=()=>{$('B').value=0;bill()}
function large(){
 let d=scale[+$('scale').value],q=d.bills.at(-1)
 set('scaleout',`<p>At the label floor, ${fmt(d.groups)} census groups compile to ${q.strips} schedule strips with at most ${q.B} probes one way. ${q.samples} entries checked by rank and inverse rank.</p><div class="grid2">${metric('Histories',q.H)+metric('Labels',q.k)+metric('Scan states',q.Q)+metric('Joint stops',q.stops)}</div>`)
}
function boundary(i){
 series('ports',['Bound replay','Detached writer','No recontact'],i,boundary)
 const card=x=>`<span class="tag">${x}</span>`,line=a=>a.map(card).join(' <span class="arrow">→</span> ')
 set('link',['ε','E'].map((w,j)=>`<div class="line">World ${j+1}<br>${line([w+' at seam','same grade',i===1?'claims E':'rank '+w])}<br>${i===1?'The same writer transcript can continue.':j?'Last event E must return.':'No last event may be emitted.'}</div>`).join('')+`<p>${i===1?'Even unlimited retries can agree.':i===2?'Without a private replay the entire spelling must cross.':'The left seam after ABCD permits both stops. Only the committed contact may advance its receipt.'}</p>`)
 set('outcome',['One private action, one public label','No finite record can certify the act','820 public histories'][i])
 set('why',['The 452-valued private key is exercised only by test address. At 20 tests the 28-label public cut suffices.','Let a detached writer emit the same report on omission and genuine E. No future signed answer about that report proves the physical act.','Labels are the sole input to recovery. Any collision immediately defeats a late question about the complete past.'][i])
 set('deps',[['Actual guards','live factors'],['Left and right tests','signed supports'],['Counting defects','two widths per support'],['Widths + tap','paid trees'],['Total permutations','clean inverse'],['Interval rank + output','actual rollback']].map(z=>'<div class="line">'+z.join(' <span class="arrow">→</span> ')+'</div>').join(''))
}
set('word',F.map((v,j)=>opt(j,j+' · '+wr(v))).join(''));set('policy',Object.entries(title).map(([k,t])=>opt(k,t)).join(''))
set('support',U.map((v,j)=>opt(j,j+' · '+v.words.flat().length+' words')).join(''));set('scale',scale.map((v,j)=>opt(j,v.n)).join(''))
$('scale').value=4;$('policy').value='studio';tab(0);part(0,true);selectWord('ABCDEDCBA');bounds(22);fibres(104);bill();large();boundary(0);$('scale').onchange=large
let delay;window.onresize=()=>{clearTimeout(delay);delay=setTimeout(()=>{redraw();braid();bounds(focus);fibres(+$('support').value);bill()},110)}
$('run3d').onclick=()=>{orbit();$('play').click();$('run3d').textContent=timer?'Pause':'Play 3D'}
$('step3d').oninput=()=>{stop();orbit();seek(+$('step3d').value)}
