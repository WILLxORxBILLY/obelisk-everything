const ledger=@ledger@,sweep=@growth/sweep@,frontier=@frontier@;
const get=id=>$(id).value,go=id=>$(id).scrollIntoView({block:'start'}),options=(id,rows)=>set(id,rows.map(([a,b])=>'<option value="'+a+'">'+b+'</option>').join('')),
num=x=>String(x).split('/').map(Number).reduce((a,b)=>a/b),sign=b=>b?'−':'+',law=()=>ledger.laws[get('law')],reading=()=>law().cuts[val('cut')][get('view')],
trace=(a,c,i)=>path(a.map((v,k)=>[28+406*k/(a.length-1),210-184*v]),c,2.7)+dot([28+406*i/(a.length-1),210-184*a[i]],5,c),
axes=()=>[0,.5,1].map(v=>line([27,210-184*v],[437,210-184*v],light)+txt([20,215-184*v],v,'end')).join('');
options('law',[['raw','Archive'],['orbit','16 · equal pairs'],['safe','24 · fair Q + edit'],['rotor','256 · half switches'],['half','164 · half radius'],['least','164 · prefix peak'],['joint','236 · four peaks']]);
function panel(){
 let i=val('phase'),t=val('cut'),w=law(),y=get('view'),v=reading(),u=num(v.U),h=w.cuts[t],x=w.routes[i],word=ledger.words[x],a=word.slice(0,t),n=ledger.node[a],[rank,tap,old,s0]=ledger.phases[i],e=+(old!==x);
 set('tc',t);set('idx',i);
 set('score',stats([['Active U',fmt(u)],['Conditional C',fmt(v.C)],['H(route | read)',fmt(v.H)],['Active S + C',fmt(g(Math.sqrt(u))+v.C)]]));
 set('curve',svg(axes()+trace(w.cuts.map(k=>num(k[y].U)),teal,t)+trace(w.cuts.map(k=>k[y].C),red,t)+trace(w.cuts.map(k=>k[y].H/4),blue,t)+range(10).map(k=>txt([28+406*k/9,232],k)).join(''),243));
 set('cross','Active U = '+v.U+'<br>Counted r² = '+v.r+'<br>'+(u===1?'Counted crossing retained':'Below counted crossing')+' · d = 6/7');
 let key=String({Q:n.q,G:n.g,P:a,Pe:a+'/'+e,Qe:n.q+'/'+e}[y]);
 set('cells',y==='T'?'<p>512 singleton phase cells. Each address in this lap identifies its issued word and sign. There are 256 of each sign.</p>':table([['Cell','+','−','Routes'],...v.cells.map(([k,p,m,b])=>[(key==k?'◆ ':'')+(k===''?'Root':k),p,m,b])]));
 set('info','Selected reading · largest phase fibre '+v.peak+'<br>Average parity loss '+v.L+'<br>To undo given Q · '+h.width+' alternatives at peak, '+fmt(h.delta)+' bits on average.');
 set('lap',svg(w.routes.map((z,j)=>{let k=[13+14*(j%32),13+14*(j>>5)];return (i===j?dot(k,7.9,gold):'')+dot(k,5.6,par(z)?red:teal)+(z!==ledger.phases[j][2]?dot(k,2,'white'):'')}).join(''),237));
 $('lap').firstChild.onclick=ev=>{let b=ev.currentTarget.getBoundingClientRect(),f=Math.round(((ev.clientX-b.left)*460/b.width-13)/14),j=Math.round(((ev.clientY-b.top)*237/b.height-13)/14);if(f>=0&&f<32&&j>=0&&j<16){$('phase').value=f+j*32;panel()}};
 set('address',table([['Raw rank · raw sign',rank+' · '+(s0>0?'+':'−')],['X₆ · packed code',tap.toString(2).padStart(6,'0')+' · '+old],['Issued · edit',x+' · '+e],['Calls',word],['Four-slide sign',sign(par(x))],['Q · local rank',n.q+' · '+n.j],['P',a||'Root']]));
}
each('phase cut law view',panel);panel();
for(let [name,i]of [['six',6],['seven',7]])click(name,()=>{$('cut').value=i;panel()});
click('all',()=>{choose(6/7,4/39*num(reading().U));go('root')});click('one',()=>{choose(0,num(reading().U));go('root')});
const nodes=Object.entries(ledger.node),words=nodes.map(x=>x[0]).filter(s=>s.length===9);
options('word',words.map(w=>[w,w+(ledger.words.includes(w)?' · attached':' · broad')]));
function reverse(q,j){
 for(let [a,[p,o]] of Object.entries(ledger.Q[q].inc))if(o<=j&&j<o+ledger.Q[p].n)return [p,j-o,a,o];
 return null
}
function showWord(w,t){$('word').value=w;$('depthU').value=t;undoView()}
function arrive(v){let w=get('word');showWord(w.startsWith(v)?w:words.find(s=>s.startsWith(v)),v.length)}
function jump(q,j){arrive(nodes.find(([v,k])=>k.q===q&&k.j===j)[0])}
function undoView(){
 let t=val('depthU'),u=get('word').slice(0,t),z=ledger.node[u],{q,j,b}=z,y=ledger.Q[q],prev=reverse(q,j),f=val('fault');
 set('dc',t);set('pr','P = '+(u||'root'));
 set('calls','Issue '+Array.from('ABCDE').map(a=>'<button id="call'+a+'" '+(a in y.out?'':'disabled')+'>'+a+(a==='E'?' · refusal':'')+'</button>').join(''));
 for(let a in y.out)click('call'+a,()=>arrive(u+a));
 set('qs',stats([['Grade',z.g],['Signed state Q',q],['Index j / size',j+' / '+y.n],['Rank at grade',z.r]]));
 $('back').disabled=!prev;
 let h=Object.entries(y.inc).map(([a,[p,o]],i)=>[a,p,o,o+ledger.Q[p].n,[blue,teal,red][i]]),step=420/y.n;
 set('span',svg(h.map(([a,p,l,r,c])=>line([20+l*step,26],[20+r*step,26],c,13)+txt([20+(l+r)/2*step,16],a)).join('')+range(y.n).map(k=>'<g data-j="'+k+'">'+dot([20+(k+.5)*step,52],j===k?7:5,j===k?gold:steel)+'</g>').join('')+txt([20,84],'0','start')+txt([440,84],y.n+' exclusive','end'),95)+(t?table([['Letter','Prior Q','Interval'],...h.map(([a,p,l,r])=>[(prev[2]===a?'◆ ':'')+a,p,'['+l+', '+r+')'] )]):''));
 for(let o of $('span').querySelectorAll('[data-j]'))o.onclick=()=>jump(q,+o.dataset.j);
 set('edge',prev?'Undo returns '+prev[2]+' and (Q, j) = ('+prev[0]+', '+prev[1]+'). Subtract '+prev[3]+' from '+j+'.':'At root. No predecessor.');
 let L=Array.from('ABCD').filter(a=>u.split(a).length%2===0).join('');
 set('live',table([['Odd-use product L',L||'Identity'],['Formal charge',sign(b)],['W⁻¹ Xᵤ L⁻¹ A',sign(b^+(f===1||f===2))],['Legal suffixes',y.future.length],['Formal terminal signs',[...new Set(y.future.map(r=>sign(r[1]<0)))].join(' or ')]]));
 set('broad',table([['Cut','P','G','Peak | G','G,b','Peak | G,b','Q','Peak | Q'],...ledger.profile]));$('broad').querySelectorAll('tr')[t+1].className='hot';
}
click('back',()=>{let z=ledger.node[get('word').slice(0,val('depthU'))];jump(...reverse(z.q,z.j).slice(0,2))});
click('begin',()=>arrive(''));click('finish',()=>arrive(get('word')));each('fault word depthU',undoView);
click('inspect',()=>{showWord(ledger.words[law().routes[val('phase')]],val('cut'));go('undo')});
showWord(ledger.words[8],6);
function precision(){
 let K=val('laps'),v=frontier.curves[K-1][1],rows=v.map((b,i)=>{let u=1-b.reduce((s,[k,m])=>s+m*m/k,0)/(512*K),c=b.reduce((s,[k,m])=>s+k*g(m/k),0)/(512*K);return [['Outward','Outward + edit','Prefix','Prefix + edit'][i],fmt(u),fmt(c),(c+g(Math.sqrt(u))).toFixed(10)]});
 set('scores',table([['View','U','C','S + C'],...rows]));set('kc',K);
 set('near','dist(K / √2, integers) = '+fmt(Math.abs(K/Math.SQRT2-Math.round(K/Math.SQRT2)))+'<br>Benchmark '+(2*g(Math.SQRT1_2)).toFixed(10)+' bits.<br>Separate fair-prefix task · '+256*(K-Math.floor(K/35))+' pooled edits at minimum to retain the old uncertainty when the edit is visible.');
 let h=val('loss')/1000,a=Math.sqrt(h)+(1-Math.sqrt(h))*val('split')/1000,b=a?h/a:0,p=a+b?b/(a+b):.5,c=p*g(a)+(1-p)*g(b),point=(x,y)=>[28+406*x,210-184*y];
 set('eta',fmt(h));set('envelope',svg(axes()+path(seq(v=>point(1-v,g(Math.sqrt(v))),250),teal,2)+path(seq(v=>point(1-v,g(v)/(1+v)),250),red,2)+dot(point(1-h,c),5,gold)+txt([225,234],'U = 1 − ab  →'),248));
 set('limits','Means +'+fmt(a)+' and −'+fmt(b)+'<br>Branch entropy '+fmt(g(2*p-1))+' · C = '+fmt(c)+'<br>Teal at equal magnitudes, rust at a pure branch. Real allocations.');
}
each('laps loss split',precision);precision();
click('k1',()=>{$('laps').value=1;precision()});click('pell',()=>{$('laps').value=239;precision()});click('plan',()=>{$('law').value='joint';$('view').value='Pe';$('cut').value=6;panel();go('wire')});
function measure(s){
 let v=s.counts.map(Number),n=v.reduce((a,b)=>a+b),d=v.reduce((a,b,i)=>a+(par(i)?-b:b),0)/n,U=0,C=0;
 for(let i of range(16))if(!(i&4)){let a=v[i],b=v[i^4];U+=4*a*b/(a+b)/n;C+=(a+b)*g((a-b)/(a+b))/n}
 return [d*d+U,C,U,d]
}
const ms=sweep.steps.map(measure);
options('net',sweep.wait.map((w,i)=>[i,w.chart+' · '+w.label]));
function orders(){
 let w=sweep.wait[val('net')],v=w.heights,max=Math.max(...v),h=val('growth'),s=sweep.steps[h],k=h%32;
 set('wait',svg(axes()+trace(v.map(x=>x/max),blue,v.indexOf(max))+txt([222,233],'Phase 0 → 511 · heights divided by '+max),248));
 set('waitstats','Sharp excess '+w.drift+' · cell size '+w.size+'<br>Height spread '+(max-Math.min(...v)));
 set('stage',k?'Sample '+h:s.label);
 set('births',svg(axes()+trace(ms.map(r=>r[0]),teal,h)+trace(ms.map(r=>r[1]),red,h)+txt([224,233],'Mixed pairs → completed level'),248));
 set('growstats','r² = '+fmt(ms[h][0])+' · C = '+fmt(ms[h][1])+'<br>U = '+fmt(ms[h][2])+' · d = '+fmt(Math.abs(ms[h][3]))+'<br>Inventory <span style="overflow-wrap:anywhere">'+s.total+'</span>');
}
set('milestones',range(7).map(i=>'<button id="m'+i+'">'+sweep.steps[i*32].label+'</button>').join(''));for(let i of range(7))click('m'+i,()=>{$('growth').value=i*32;orders()});
each('growth net',orders);orders();
const receipts=@receipts@;
function labelsView(){
 const m=val('distinct'),T=receipts.front,[u,c,,,a]=T[m-1],p=receipts.plans[m-1];
 set('mt',m);set('rcost',stats([['C at six',c.toFixed(9)],['Alternatives',a],['Fixed bits',Math.ceil(Math.log2(a))],['Label + route pairs',(a-m)/2]]));
 set('ropt','U = '+u+'<br>'+(m<=24?'Old uncertainty preserved':'Strict loss from disclosure')+' · '+(m<=8?'Shared label menu':'Distinct subcell labels'));
 set('rplot',svg(axes()+trace(T.map(r=>r[1]),red,m-1)+trace(T.map(r=>num(r[0])),teal,m-1).replace('<polyline','<polyline stroke-dasharray="5 4"')+trace(T.map(r=>r[4]/1536),blue,m-1)+txt([28,235],1)+txt([230,235],'Ordered by label count')+txt([434,235],512),250));
 set('parts',table([['Prefix','(+, −) × count'],...p.map((v,i)=>[ledger.laws.raw.cuts[6].P.cells[i][0],v.map(([x,y,k])=>'('+x+', '+y+') × '+k).join(' · ')])]));
}
each('distinct',labelsView);for(let [id,k]of [['last',24],['after',25],['equal',272],['endT',512]])click(id,()=>{$('distinct').value=k;labelsView()});labelsView();
