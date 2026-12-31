const P=@panel@,C=@cycle@,T=@tape@,W=@audit@;
const num=s=>{let [a,b=1]=String(s).split('/');return a/b},rat=id=>{let x=val(id);set(id+'V',frac(x,100));return x/100},numSet=id=>{set(id+'V',val(id));return val(id)},alpha=e=>2*Math.sqrt(e*(1-e));
function plot(rows,at,lo=0,hi=1,end=.5){
 let pt=(x,y)=>[49+390*x/end,210-180*(y-lo)/(hi-lo)],s='';
 for(let k=0;k<=4;k++){let y=lo+(hi-lo)*k/4;s+=line(pt(0,y),pt(end,y),light)+txt([39,pt(0,y)[1]+4],+y.toFixed(3),'end')}
 for(let i=0;i<=4;i++){let x=i/4*end;s+=txt([pt(x,lo)[0],232],+x.toFixed(3))}
 s+=line(pt(at,lo),pt(at,hi),steel);
 rows.forEach(([name,fun,col],i)=>{let y=259+23*i;s+=path(seq(x=>pt(x*end,fun(x*end)),128),col,2.7)+dot(pt(at,fun(at)),4,col)+line([48,y-5],[69,y-5],col,3)+txt([79,y],name,'start')+txt([438,y],fmt(fun(at)),'end')})
 return svg(s,248+23*rows.length)
}
function echo(){
 let bank=P[$('rank').selectedIndex],k=$('frame').selectedIndex,r=bank[k],alt=bank[1-k],s='';
 ['Launch','First','Middle','Return'].forEach((v,i)=>s+=txt([61+112*i,17],v));
 r.lanes.forEach((row,j)=>{let y=50+42*j;s+=txt([4,y+4],j+1,'start')+line([60,y],[397,y],light,3);
 row.forEach((v,i)=>{let x=61+112*i;s+=dot([x,y],17,v==alt.lanes[j][i]?teal:red)+'<text x="'+x+'" y="'+(y+5)+'" text-anchor="middle" style="fill:white;font-size:13px">'+v+'</text>'})})
 set('lanes',svg(s,40+42*r.lanes.length));set('verdict','Echo '+r.echo+' · answer '+r.sign+' · '+($('alias').selectedIndex?'<span class="bad">token changed, values unchanged</span>':'original token stipulated'));
 set('miss','Orange differs on the other frame. The one bit misses '+r.missed.toLocaleString('en-US')+' wrong permutations. The paired panel misses zero under the fixed-profile model.');
 let e=rat('eps'),a=rat('hit');$('leak').max=val('hit');let l=rat('leak'),d=1-2*e,v=Math.max(0,d-l),ok=a+1e-10>=d;
 set('loss',ok?bars([['Coherent',.5*(a-Math.sqrt(Math.max(0,(a-l)**2-v*v))),teal],['Retained tape',.5*Math.max(d,l),blue],['Sharp copy',.5,red]]):'');
 set('floor',(ok?'Feasible':'<span class="bad">Infeasible</span>')+' · contact must reach '+frac(100-2*val('eps'),100)+'. '+(a<1?'Some trials have no contact.':'Every run has contact by assumption.'))
}
each('frame rank alias hit leak eps',echo);click('clean',()=>{$('hit').value=100;$('leak').value=0;echo()});click('expose',()=>{$('leak').value=val('hit');echo()});echo();
function choices(){
 let n=val('names'),e=rat('error'),R=d=>(Math.sqrt(1-d)+Math.sqrt((n-1)*d))**2/n,rows=[['One choice · coherent',x=>R(2*(1-1/n)*x),teal],['Legal name · coherent',R,blue],['Legal name · tape',x=>1/n+x,red]];
 set('choices',plot(rows,e));set('prices',table([...rows.map(([name,f])=>[name,fmt(f(e))]),['Parities · tape',fmt(1/n+2*(1-1/n)*e)],['Min. uniform parity tape¹',e&&e<.5?String(frac(2*val('error'),100*n)).split('/')[1]||1:'—']])+'<p class="note">¹ Number of equally likely seed values at the retained-tape optimum, for interior e.</p>')
}
each('names error',choices);click('fifth',()=>{$('error').value=20;choices()});choices();
function realPrice(q,b=4){
 let x=j=>(1-1/b)*(1-Math.cos(Math.PI*j/256)),z=Math.acos(Math.max(0,1-q/(1-1/b)))*256/Math.PI,j=Math.min(127,Math.floor(z)),v=Math.max(0,Math.min(1,(q-x(j))/(x(j+1)-x(j))));
 let avg=f=>(1-v)*f(x(j),Math.cos(Math.PI*j/256))+v*f(x(j+1),Math.cos(Math.PI*(j+1)/256));
 return {nodes:[v<1-1e-9?j:null,v>1e-9?j+1:null].filter(n=>n!=null).join(' + '),u:avg((x,c)=>1-c*c),C:avg((x,c)=>g(c)),info:9-avg(x=>g(1-2*x)+x*Math.log2(b-1)),survive:avg(x=>(Math.sqrt(1-x)+Math.sqrt((b-1)*x))**2)}
}
function recurring(){
 let m=numSet('orb'),e=rat('err'),[,t,b,c,z]=C.rank_table[m-257],f=x=>1+b*Math.min(1-1/b,num(c)*x);
 let rp=x=>realPrice(Math.min(1-1/b,num(c)*x),b);
 set('recurs',plot([['Real coherent',x=>rp(x).survive,teal],['Rational or tape',f,blue],['Boolean · rational',x=>1+2*x,red]],e,1,4));
 set('recTab',table([['Shortest circuit t',t||'None'],['Largest posterior support',b],['Error multiplier',c],['Rational F',e===.2?z:fmt(f(e)/512)],['Real coherent F',fmt(rp(e).survive/512)],['Angles × 2π/512',rp(e).nodes]]));set('recText',b===4?'Four-phase records are allowed. At rank 265 the two low starts must match modulo 16.':'The affine posterior can keep at most a pair. A longer circuit still changes which pairs can serve the later tests.')
}
each('orb err',recurring);for(let [id,n] of [['small',265],['large',511],['full',512]])click(id,()=>{$('orb').value=n;recurring()});recurring();
function phases(){
 let i=numSet('guess'),gap=numSet('gap'),e=rat('ge'),block=[i,i^256,(i+gap)%512,((i+gap)%512)^256],counts=C.counts[0],ct=counts[gap/16-1],u=2*e*4/147*ct/256,s='',bits=block.map(j=>C.F[j]);
 let real=$('law').selectedIndex,rp=realPrice(1.5*e),cond=u;
 if(real){u=rp.u*4/147*ct/256;cond=rp.C*4/147*ct/256}
 for(let j=0;j<512;j++){
 let x=40+13*(j%32),y=14+13*(j>>5);
 if(!(j%32))s+=txt([28,y+10],j,'end');
 s+='<rect x="'+x+'" y="'+y+'" width="10.7" height="10.7" rx="1" fill="'+(C.F[j]?teal:light)+'" stroke="'+(j===i?red:block.includes(j)?gold:'none')+'" stroke-width="3"/>'}
 set('phaseGrid',svg(s,231));set('selected',table([['Phase',...block],['Word¹',...block.map(j=>W.words[j])],['Sign bit',...bits]])+'<p class="note">¹ Nine-bit word index. Orange is the guessed phase. '+(e===0?'The block has zero mass.':bits.reduce((a,b)=>a+b)===2?'Two of each sign remain.':'The sign is already known.')+'</p>');
 set('starts',svg(counts.map((v,k)=>{let x=36+55*k,y=152-(v-180)*6;return line([x,152],[x,y],gap===(k+1)*16?red:teal,31)+txt([x,y-9],v)+txt([x,175],16*(k+1))}).join('')+txt([230,199],'Low gap · bars start at 180'),214));
 set('geoTab',table([['Folded U',real?fmt(u):frac(8*val('ge')*ct,100*147*256)],['Conditional C',fmt(cond)],['Spectral S',fmt(g(Math.sqrt(36/49+u)))],['S + C',fmt(g(Math.sqrt(36/49+u))+cond)],['Phase information',fmt(real?rp.info:9-4*e)+' bits'],['Maximum F',real?fmt(rp.survive/512):frac(100+6*val('ge'),51200)]]));
 let scores=counts.map(n=>g(Math.sqrt(36/49+u*n/ct))+cond*n/ct);
 set('ordering',(real?'Angles '+rp.nodes+' in units 2π/512. ':'')+(e===0?'No split. ':'For these common gaps S + C peaks at '+16*(1+scores.indexOf(Math.max(...scores)))+', with minimum at '+16*(1+scores.indexOf(Math.min(...scores)))+'. ')+'Information refers to one active address. Every optimum here leaves the counted crossing.');
 click('send',()=>{choose(6/7,u/(1-36/49));$('root').scrollIntoView()})
}
each('gap guess ge law',phases);click('turn',()=>{$('guess').value=(val('guess')+1)%512;phases()});phases();
function replies(){
 let q=$('q').value,k=numSet('length'),r=T[q][k-1],e=rat('ce');
 set('tape',bars([['Fresh tape',num(r.independent),red],['Preissued tape',num(r.preissued),blue],['Coherent flags',Math.sqrt(num(r.coherent_squared)),teal]]));
 set('tPrice',table([['Best tape overlap',r.preissued],['Uniform seed size',r.seed],['Sign products · all stops',r.products],['Controller states',r.states]]));
 let a=x=>{let u=1-2*x;return .5+u*(1+u**4)/4},d=x=>{let u=1-2*x;return .5+u*Math.max(1,(1+u*u)**2/2)/4};
 set('cube',plot([['Deferred success',a,teal],['Read success',d,red]],e,.5,1));set('adv','Advantage '+fmt((a(e)-d(e))*100)+' percentage points · leakage '+fmt(1-((1+alpha(e))/2)**5))
}
each('q length ce',replies);replies();
function wedge(){
 let j=numSet('sw'),e=rat('we'),t=128-j,v=128*128-t*t,d=v/16384;
 set('four',plot([['Original',x=>1,blue],['Clifford',x=>2*(1-x/128)**2-1,teal]],j,-1,1,128));
 set('fTab',table([['Correlation t',W.curves[j][1]],['Clifford XYXY',frac(2*t*t-16384,16384)],['Squared norm of K',frac(v,16384)],['Sharp loss',frac(v,32768)]]));
 set('fee',bars([['Sharp copy',d/2,red],['Retained tape',d/2*(1-2*e),blue],['Coherent flag',d/2*(1-alpha(e)),teal]]));
 set('wText','Across all 294 names · active mass 4/147. The sharp loss is '+frac(4*v,147*32768)+'. The coherent minimum at the chosen error is '+fmt(d*2/147*(1-alpha(e)))+'.')
}
each('sw we',wedge);click('best',()=>{$('sw').value=18;wedge()});wedge();
