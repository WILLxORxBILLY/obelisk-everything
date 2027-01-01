const packet=@phase@, centre=@../gate/centre@, worlds=@native/cases@, panels=@hybrid@, failures=@fault@, online=@local@;
const orbit=@orbit@,L={...packet.laws,...orbit}, nameMap={raw:'Original',fair:'Fair paths',radius:'Exact half',few:'Fewest edits to peak',best:'Receipt peak',local:'Path feedback',feedback:'Calibrated feedback',orbit:'Uniform pairs',safe:'Receipt stays fair',rotor:'Reversible toggles'},
put=(id,list)=>set(id,list.map(([v,l])=>`<option value="${v}">${l}</option>`).join('')),
get=id=>$(id).value,idle=id=>$(id).scrollIntoView({block:'start'}),sg=b=>b?'−':'+',bits=v=>v.toString(2).padStart(6,'0'),
divide=x=>x.split('/').reduce((a,b)=>+a/b)*1,cond=c=>c.cells.reduce((a,[k,x,y])=>a+(x+y)*g((x-y)/(x+y))/512,0),
sum=c=>g(Math.sqrt(divide(c.U)))+cond(c),tag=()=>get('layout');
put('law',Object.entries(nameMap));$('law').value='feedback';$('view').value='receipt';
put('word',worlds.filter(([s,w,a,b])=>s==='E'&&!a&&!b).map(([s,w])=>[w,w+' · '+(centre.words.includes(w)?'16':'44 only')]));
$('word').value='ABCDDABC'
let dest
function joint(law,flag){
 let cells={},counts=range(16).map(()=>0)
 law.routes.forEach((x,i)=>{
    let j=(par(x&11)?-1:1),key=flag?[j,+(x!==L.raw.routes[i])]:j
    let r=cells[key]??=range(16).map(()=>0);r[x]++;counts[x]++
 })
 let loss=1,h=0,c=[]
 for(let [k,r] of Object.entries(cells)){
    let n=r.reduce((a,b)=>a+b),p=0
    r.forEach((z,i)=>{if(z){loss-=z*z/(512*n);h+=z*Math.log2(n/z)/512;if(!par(i))p+=z}})
    c.push([k,p,n-p])
 }
 let U=c.reduce((v,[k,p,q])=>v+p*q/(128*(p+q)),0)
 let test=law[flag?'bundle':'beta']
 if(test&&Math.abs(divide(test.loss)-loss)>1e-9)throw Error('Character loss')
 return {cells:c,U:test?test.U:(U>1-1e-12?'1':fmt(U)),loss,h,counts}
}
for(let [id,k] of [['sixteen','orbit'],['safe','safe'],['rotor','rotor']])click(id,()=>{$('law').value=k;$('view').value='bundle';lap()})
function lap(){
 let law=L[get('law')], c=(['bundle','beta'].includes(get('view'))?joint(law,get('view')==='bundle'):law[get('view')])||{cells:[['name',256,256]],U:'1'},n=val('phase'),m=+$('fold').selectedIndex,
 d=m?6/7:0,k=m?4/147:1,u=divide(c.U)*k,r2=d*d+u,
 a=centre.phases[n],x=a[2],y=law.routes[n],S=g(Math.sqrt(r2)),C=cond(c)*k;
 let sides=[joint(law,false),joint(law,true)],counts=sides[0].counts
 set('whole',table([['Kept','U','Mean defect','Route bits'],...sides.map(({U,loss,h},i)=>[i?'35 + edit':'35',U,fmt(loss),fmt(h)])])+'<p>Mean defect uses all 16 route characters. The maximum given 35 is 7/8. With the edit also kept, the maximum is 355/406.</p><b>Selected policy &nbsp; '+nameMap[get('law')]+'</b>')
 set('orbits',svg([0,4,9,13,1,5,8,12].map((v,i)=>{
    let y=18+29*i,a=counts[v],b=counts[v^3],q=a+b
    return txt([4,y+5],v+' ↔ '+(v^3),'start')+line([86,y],[86+a*4,y],teal,13)+line([86+a*4,y],[86+q*4,y],blue,13)+
    `<path d="M${86+q*2},${y-8}l6,8l-6,8l-6,-8Z" fill="${gold}" stroke="white"/>`+txt([452,y+5],a+' : '+b,'end')
 }).join(''),240))
 dest=[d,m&&c.U==="1"?4/39:u/(1-d*d)]
 set('score',stats([['Changed paths',law.edits],['Folded r²',m?fmt(r2):c.U],['S + C   /   bits',fmt(S+C)],['Gap to depth bound',fmt(2*g(Math.sqrt((1+d*d)/2))-S-C)]]))
 set('cells',table([['Cell','+','−','Mean','Defect'],...c.cells.map(([i,p,q])=>[i,p,q,frac(p-q,p+q),frac(4*p*q,(p+q)**2)])]))
 set('cross','<b>'+nameMap[get('law')]+'</b><br>Active U = '+c.U+'<br>Counted fold with these cells &nbsp; <b>'+(c.U==='1'?'crossing retained':'crossing lost')+'</b><br>3r⁴ − 64U there = '+fmt(3*(36/49+4*divide(c.U)/147)**2-64*4*divide(c.U)/147))
 set('metrics',bars([['Axial',g(d),ink],['Spectral S',S,blue],['Conditional C',C,teal],['U',u,red]]))
 set('lap',svg(law.routes.map((v,i)=>{let pt=[13+14*(i%32),12+14*(i>>5)];return (i===n?dot(pt,7.65,ink)+dot(pt,6.35,'white'):'')+dot(pt,5.4,par(v)?red:teal)+(v===L.raw.routes[i]?'':dot(pt,2.72,'white'))}).join(''),236))
 set('tick',n);set('address',`Raw rank ${a[0]} &nbsp; · &nbsp; X₆ ${bits(a[1])}<br>Raw original ${sg(a[3]<0)} &nbsp; · &nbsp; four-slide ${sg(par(y))}<br>${centre.paths[x%4]} → <b>${centre.paths[y%4]}</b> &nbsp; · &nbsp; refuse E &nbsp; · &nbsp; ${centre.words[y].slice(4)}`)
 set('compare',table([['Policy','Edits','Path','With edit'],...Object.entries(L).map(([k,v])=>[k===get('law')?'<b>'+nameMap[k]+'</b>':nameMap[k],v.edits,sum(v.row).toFixed(9),sum(v.receipt).toFixed(9)])]))
}
$('lap').onclick=e=>{let r=$('lap').firstChild.getBoundingClientRect(),j=Math.round(((e.clientX-r.left)*460/r.width-13)/14),i=Math.round(((e.clientY-r.top)*236/r.height-12)/14)
 if(i>=0&&i<16&&j>=0&&j<32){$('phase').value=j+i*32;lap()}}
each('law view fold phase',lap);click('load',()=>{choose(...dest);idle('root')})
click('inspect',()=>{$('word').value=centre.words[L[get('law')].routes[val('phase')]];$('err').selectedIndex=0;$('drift').selectedIndex=0;gate();idle('gate')})
let theta=0
const ix=id=>$(id).selectedIndex
function gate(){
 const a=ix('ini'),f=ix('err'),w=get('word'),u=ix('drift'),v=panels[tag()],t=worlds.find(([j,x,y,z])=>j===tag()&&x===w&&a===y&&f===z)
 theta=t[6];let X=[128,...t[4]],pt=(x,i)=>[24+i*45,191-(x-100)*.98],pts=X.map(pt)
 set('trace',svg(line([201,20],[247,20],gold,2)+txt([224,14],'refusal')+path(pts,teal,2.5)+pts.map((p,i)=>dot(p,5,i===5?gold:teal)+txt([p[0],p[1]-10],X[i])+txt([p[0],216],('·'+w.slice(0,4)+'E'+w.slice(4))[i])+txt([p[0],242],i)).join(''),257))
 set('step','Installed grades &nbsp; '+v.bank.join(' · ')+'<br>Formal sign '+sg(t[5])+' &nbsp; · &nbsp; returned <b>'+sg(theta)+'</b><br>Fifth request at '+X[4]+'. The unchanged grade does not certify the attempt.')
 set('meter',table([['Reference','Read','Structural bill'],['W = XA',sg(theta^(u&1)),'24'],['Temporal',sg(theta^(u>>1)),ix('layout')?'31 or 55':'35 or 59']])+
 `<div class="result">Section bits ${a} and ${a^theta^(u>>1)}. ${['Both readers agree.','Child answer reversed.','Temporal answer reversed.','Both agree and both fail.'][u]}<br>True correction &nbsp; ${theta?'central flip or ABCABC':'none required'}.</div>`)
 set('census','Uniform census only if each history is actually credited once. Distinct prefix gives 8 plus and 8 minus. Broad gives 28 plus and 16 minus. Your selected word belongs to '+(centre.words.includes(w)?'both.':'the broad set only.'))
 diagnose()
}
each('word ini err drift',gate)
put('query',panels.E.queries.map(({J},i)=>[i,`${i} · rank ${Math.log2(J.length)} · ${J.join(' ')}`]))
$('query').value=panels.E.queries.findIndex(q=>q.limits.join()==='4,2,0,0,0')
let selected=0
function net(){
 let t=panels[tag()],P=t.panels[selected],q=t.queries[val('query')],b=val('budget'),l=Math.log2(new Set(P.K.map(x=>q.J.map(r=>par(x&r)).join(''))).size),
 active=P.C.filter(c=>q.J.some(r=>par(c&r))).length,
 pt=i=>[55+112*i,128],extra=val('extra'),size=P.K.length,n=extra+size,
 loss=1-((extra+1)**2+size-1)/n**2,ent=Math.log2(n)-(extra+1)/n*Math.log2(extra+1);
 set('budgetv',b);set('extras',extra);set('roster',tag()+' · slots '+t.outer.join('   /   ')+' · '+t.panels.length+' panels')
 set('network',svg(t.rows.map(r=>{
    let ids=range(4).filter(i=>r>>i&1),on=P.rows.includes(r),c=on?teal:light,u=pt(ids[0]),v=ids.length===1?[u[0],196]:pt(ids[1]);
    return ids.length===1?line(u,v,c,on?4:2)+txt([v[0],216],'H'):
       `<path d="M${u} Q${(u[0]+v[0])/2},${115-(ids[1]-ids[0])*65} ${v}" fill="none" stroke="${c}" stroke-width="${on?4:2}"/>`
 }).join('')+t.outer.map((j,i)=>dot(pt(i),26,P.C.some(v=>v>>i&1)?blue:gold)+dot(pt(i),22,'white')+txt([pt(i)[0],133],t.bank[j])).join(''),233))
 set('edges',t.rows.map(r=>`<button id="edge${r}" class="${P.rows.includes(r)?'active':''}">${r} · ${t.pairs[r].join('–')}</button>`).join(''))
 t.rows.forEach(r=>click('edge'+r,()=>{selected=t.panels.findIndex(p=>t.rows.every(x=>p.rows.includes(x)===(P.rows.includes(x)!==(x===r))));net()}))
 set('terms',`<b>Minimum births by bit budget 0 to 4</b><br>${q.limits.join(' &nbsp; → &nbsp; ')}<br>Current panel holds ${P.rows.length} children. Gold means grounded. Blue components have ${P.h} free bits.<p>Further carry required &nbsp; <b>${l} bits</b> ${l>b?'(over budget)':'(feasible)'}<br>Sample ${active} slots at each cut.<br>Residual states after the query &nbsp; ${size/2**l}</p>`)
 set('loss',`${size} possible vectors · ${n} occurrences<br>H = ${fmt(ent)} of ${P.h} bits<br>Mean parity defect = ${fmt(loss)} of ${frac(size-1,size)}`)
}
function cheapest(){selected=panels[tag()].queries[val('query')].example[val('budget')];net()}
each('query budget',cheapest);click('min',cheapest);click('clear',()=>{selected=0;net()});each('extra',net)
function diagnose(){
 let d=failures[tag()],m=ix('mode'),e=+get('who'),row=d.rows.find(([a,b])=>a===theta&&b===e);
 function code([a,b,r]){let z=r.toString(2).padStart(4,'0').split('').reverse().map(Number)
 if(!m)return z.slice(1).join('')
 if(m===1)return z.join('')
 let u=failures.opt[m===2?0:11][1],c=(a*u[8])^(u[d.slots.indexOf(b)]||0)
 return (m===2?z:[z[0]^z[1],z[2],z[1]^z[3]]).join('')+' · '+c.toString(2).padStart(2,'0')}
 let match=d.rows.filter(r=>code(r)===code(row)),codes=d.rows.map(code)
 set('diagnose',`<h3>Attained replies</h3>Target change ${sg(theta)}<br>Reference fault &nbsp; ${e||'none'}<p class="big">${code(row)}</p>${[0,0,5,7][m]} temporal slots at each cut.<br>${new Set(codes).size} classes for 24 possibilities.`)
 set('symptoms',`<h3>Consistent deviations</h3>${table([['Target','Reference'],...match.map(([a,b])=>[sg(a),b||'none'])])}<p>${match.length===1?'Unique diagnosis. Actual corrective action still needs permission.':'The sign is certain. Cause still ambiguous.'}</p>`)
}
function resetBank(){put('who',failures[tag()].refs.map(x=>[x,x?'Grade '+x:'No fault']));gate();cheapest()}
each('layout',resetBank);each('who mode',diagnose)
function rule(){
 let data=online.tests[get('menu')],n=val('n'),x=data[n-1],a=i=>18+i*417/1022,pt=(i,v)=>[a(i),178-v*1.1]
 set('num',n);set('stream',svg(line([18,178],[435,178],light,1)+[0,1].map(j=>path(data.map((v,i)=>pt(i,(j?v[4]:v[2]-v[3])/2)),j?red:teal,2)).join('')+line([a(n-1),14],[a(n-1),184],ink,1)+txt([18,207],'0','start')+txt([435,207],'1,022 deliveries','end'),220))
 set('short',`Plus ${x[2]} · minus ${x[3]}<br>Teal &nbsp; actual excess ${(x[2]-x[3])/2}<br>Rust &nbsp; forced excess ${x[4]/2}`)
 let y=online.runs[val('laps')-1],u=divide(y[3]),s=g(Math.sqrt(u))+y[4].reduce((s,[n,b])=>s+n*g(b/n),0)/(512*y[0])
 set('count',y[0]);set('learn',bars(y[4].map(([n,b],i)=>['Row '+(i>>1)+(i%2?' · edit':' · stay'),b/n,i%2?blue:teal])))
 set('learned',`${y[1]} changes · ${512*y[0]} events<br>U = ${fmt(u)} · S + C = ${s.toFixed(10)}<br>Gap to equilibrium &nbsp; ${(2*g(Math.SQRT1_2)-s).toExponential(3)} bits`)
}
each('menu n laps',rule)
function bill(){
 let k=val('cost'),points=range(1+Math.min(256,Math.floor(k/6))).map(x=>{let y=Math.min(256,Math.floor((k-6*x)/5)),n=x+y;return [x,y,n?4*x*y/n/512:0,n?n*g((x-y)/n)/512:0]})
 let pt=(v,j)=>[22+v[0]*1.62,216-190*v[j]],pair=[2,3].map(j=>points.reduce((a,b)=>a[j]>=b[j]?a:b))
 set('premium',k);set('trade',svg(line([22,216],[437,216],light)+line([22,26],[22,216],light)+txt([14,30],'1')+txt([22,238],'0')+txt([437,238],'x = 256','end')+[2,3].map((j,i)=>path(points.map(v=>pt(v,j)),i?teal:red,2.2)+dot(pt(pair[i],j),4,i?teal:red)).join(''),256))
 set('deal','6x + 5y ≤ '+k+'<br>'+table([['Quantity','x','y','Value'],...pair.map(([x,y,d,h],i)=>[i?'C · teal':'U · rust',x,y,fmt(i?h:d)])])+'<p>These are maximizing pooled counts with ties resolved toward smaller x then larger y. The zero endpoints use the pure-bin convention. A command trace can reveal more than a duration.</p>')
}
each('cost',bill);lap();resetBank();rule();bill()

const cutData=@monitor/cuts@
function cutRow(){return cutData[get('law')]['broad'+get('service')]}
function showCut(){
 let h=val('cut'),v=cutRow(),w=v[h],u=divide(w.U)
 let C=({cells})=>cells.reduce((z,[p,q])=>z+(p+q)*g((p-q)/(p+q))/512,0)
 set('depthCut',h);set('ctrl',nameMap[get('law')]+' · one active address')
 set('curve',svg(v.map((r,j)=>{
 let x=31+44*j
 return (j===h?line([x,14],[x,205],light,41):'')+line([x-7,202],[x-7,202-174*divide(r.U)],teal,12)+line([x+7,202],[x+7,202-174*C(r)],red,12)+txt([x,231],j)
 }).join('')+txt([6,33],1)+txt([6,202],0),245))
 let pairs=[...new Set(w.cells.map(z=>z.join(',')))]
 set('read',table([['Multiplicity','Plus','Minus'],...pairs.map(k=>[w.cells.filter(z=>z.join(',')===k).length,...k.split(',')])]))
 set('statCut',`Necessary masks &nbsp; ${w.basis.join(', ')||'constant'}<br>U = ${w.U} &nbsp; · &nbsp; C = ${fmt(C(w))}<br>${u===1?'Crossing retained':u===0?'Sign determined':'Partial disclosure'}`)
}
each('service cut',showCut);$('law').addEventListener('input',showCut);for(let id of ['sixteen','safe','rotor'])$(id).addEventListener('click',showCut)
click('toCut',()=>{choose(6/7,4/39*divide(cutRow()[val('cut')].U));idle('root')});showCut()
