const data=@law@,trial=@construct@,wc=@waits@.cases,guard=@hinge/hinge@,transport=@e6/front@,
get=id=>$(id).value,num=x=>String(x).split('/').map(Number).reduce((a,b)=>a/b),options=(id,rows)=>set(id,rows.map(([k,n])=>'<option value="'+k+'">'+n+'</option>').join('')),
load=(u,named=false)=>{choose(named?6/7:0,named?4*u/39:u);$('root').scrollIntoView()},Ix=range(512),sign=i=>data.S[i],
axes=()=>[0,.5,1].map(v=>line([27,210-184*v],[437,210-184*v],light)+txt([20,215-184*v],v,'end')).join(''),
trace=(a,c)=>path(a.map((v,k)=>[28+406*k/Math.max(1,a.length-1),210-184*v]),c,2.7),
title={Blank:'Coarse endpoint',Q6:'Q6 · signed future',P6:'P6 · reversible prefix',Q7:'Q7 · seventh signed cut',A:'A · mask 9',Rim:'Rim · 9 and 36',Axis:'Axis · mask 45',Link:'Adjacent comparison',Bond:'Signed relation · 58','A+Bond':'A + signed relation',Answer:'Four-slide sign · 51',Original:'Raw sign · 1',Taps:'Six taps',Phase:'Complete phase',Parity:'Phase parity',Residue:'Residue 256',Components:'All three components',Part0:'Component 416',Part1:'Component 36',Part2:'Component 60'};
options('read',Object.entries(title));$('read').value='P6';
let cur,tu,su,wu,held;
function panel(){
 let r=data.panels[get('read')],rr=r.rows; $('h').max=rr.length;
 let i=val('phase'),t=val('h'),v=rr[t-1],u=num(v.U);cur=u;
 let test=j=>range(t).every(k=>r.R[(i+k)%512]===r.R[(j+k)%512]),z=Ix.filter(test),pos=z.filter(j=>sign(j)>0),neg=z.filter(j=>sign(j)<0),xx=28+406*(t-1)/Math.max(rr.length-1,1);
 set('idx',i);set('len',t+' / '+rr.length);
 set('out',stats([['Classes',v.n],['Free cells',v.free],['Active U',v.U],['Conditional C',fmt(v.C)]]));
 set('curve',svg(axes()+trace(rr.map(k=>num(k.U)),teal)+trace(rr.map(k=>k.C),red)+trace(rr.map(k=>k.n/512),blue)+line([xx,16],[xx,215],ink)+dot([xx,210-184*u],4,teal)+txt([28,235],'1','start')+txt([434,235],rr.length+' observations','end'),246));
 set('rank','Translated totals with stock have rank <b>'+r.rank+'</b>. Same-case pairs reach <b>'+r.p+'</b>. The full future needs up to <b>'+r.K+'</b> extra symbols over the current value.');
 set('lap',svg(Ix.map(j=>'<circle cx="'+(12+14*(j%32))+'" cy="'+(12+14*Math.floor(j/32))+'" r="'+(test(j)?5.8:4)+'" fill="'+(sign(j)>0?teal:red)+'" opacity="'+(test(j)?1:.2)+'" stroke="'+(j===i?'black':'none')+'" stroke-width="2"/>').join(''),236));
 set('same','Phase '+i+' · X = '+data.X[i]+' · σ = '+(sign(i)>0?'+1':'−1')+'<br>Class of '+z.length+' · '+pos.length+' positive, '+neg.length+' negative<br>Least positive '+(pos[0]??'absent')+' · least negative '+(neg[0]??'absent'));
 set('cost','<b>Present sign twin</b> '+(r.twin?r.twin.join(' and '):'none')+' &nbsp; · &nbsp; <b>First reuse collision</b> '+(r.step?r.step.join(' and '):'none')+'<br>Named r² = '+fmt(36/49+4*u/147)+' · '+(u===1?'counted crossing 16/21':'below the counted crossing'));
}
each('read',()=>{$('h').value=1;panel()});each('phase h',panel);
click('now',()=>{$('h').value=1;panel()});click('last',()=>{$('h').value=$('h').max;panel()});
click('active',()=>load(cur));click('names',()=>load(cur,true));
$('lap').onclick=e=>{let box=$('lap').querySelector('svg').getBoundingClientRect(),x=Math.round(((e.clientX-box.left)/box.width*460-12)/14),y=Math.round(((e.clientY-box.top)/box.height*236-12)/14);if(x>=0&&x<32&&y>=0&&y<16){$('phase').value=y*32+x;panel()}};
function trade(){
 let i=val('a'),j=val('b'),a=i/104,b=j/24,C=(13*g(a)+3*g(b))/16;tu=1-(13*a*a+3*b*b)/16;
 set('ia',i+'/104');set('ib',j+'/24');set('acct',stats([['Chart centre','(0, 0)'],['Active U',fmt(tu)],['Conditional C',fmt(C)],['S + C',fmt(C+g(Math.sqrt(tu)))]]));
 let q=[230,150];set('rimplot',svg('<circle cx="230" cy="150" r="102" fill="none" stroke="'+steel+'"/>'+[a,b,-a,-b].map((k,l)=>{let t=l*tau/4,p=r=>[230+r*Math.cos(t),150-r*Math.sin(t)];return line(q,p(102),light,2)+line(q,p(102*Math.abs(k)),k>=0?teal:red,6)+dot(p(102),6,k>=0?teal:red)+txt(p(l%2?134:161),fmt(k))}).join('')+dot(q,5,ink)));
 set('totals','Line length shows |mean|. Teal marks positive or zero. The centre of directions is fixed.');
 set('parts',table([['Pair','Each member','σ × A'],['0, 256',104-i,'−'],['21, 277',104+i,'+'],['1, 257',24-j,'−'],['16, 272',24+j,'+']]));
 set('readback','Total χ58 = '+(4*i+4*j)+' · total χ23 = '+(4*i-4*j)+'<br>These two totals recover both signed biases. The admissible inventory here need not include every phase.');
}
each('a b',trade);for(let [id,i,j]of [['origin',0,0],['best',74,17],['near',77,13],['pure',104,24]])click(id,()=>{$('a').value=i;$('b').value=j;trade()});click('loadtrade',()=>load(tu));
options('mod',data.stable.map((s,i)=>[i,s.n]));$('mod').value=7;
function steady(){
 let j=val('mod'),v=data.stable[j],n=v.n,sc=data.stable.map(k=>num(k.lo)/1e27);su=num(v.U);
 set('st',stats([['Active r²',v.U],['Free cells',v.free],['C',fmt(v.C)],['S + C',sc[j].toFixed(9)]]));
 let xy=i=>[26+44*i,214-1450*(sc[i]-1)];
 set('points',svg(path(range(10).map(xy),blue,2.6)+range(10).map(i=>dot(xy(i),i===j?6:3.5,i===j?red:teal)+txt([xy(i)[0],239],2**i)).join('')+txt([230,19],'1.100938227 at 128 classes'),255));
 let mm={};for(let k=0;k<n;k++){let q=Ix.filter(i=>i%n===k).reduce((z,i)=>z+sign(i),0);mm[q]=(mm[q]||0)+1}
 set('mass',svg(line([20,205],[440,205],steel)+Object.keys(mm).map(z=>{let m=z*n/512,x=230+198*m,y=200-165*mm[z]/n;return line([x,204],[x,y],teal,6)+dot([x,y],4,blue)}).join('')+[-1,0,1].map(v=>txt([230+198*v,226],v)).join('')+txt([230,253],'Sign mean · height is fraction of cells'),265));
 set('caption','S = '+fmt(g(Math.sqrt(su)))+' · gap to the continuous sum bound = '+fmt(2*g(Math.SQRT1_2)-sc[j])+' bit.');set('gains','At 256 the radius is exact but the cells are pure or fair. The 128-class reading gains '+(sc[7]-sc[8]).toFixed(9)+' bit.');
}
each('mod',steady);click('pulse',()=>{$('mod').value=7;steady()});click('ax',()=>{$('mod').value=8;steady()});click('loadmod',()=>load(su));
function wires(){
 let i=val('p'),r=trial.R[i],x=i=>r>>i&1,v=[x(3),x(1)^x(5),x(3)^x(1)^x(8),x(3)^x(1)^x(9),x(0)^x(1)^x(11)],mark=(s,i)=>2859>>i&1?'<strong style="color:#007468">'+s+'</strong>':s;
 set('pn',i);set('wireGrid',table([range(12).map(j=>mark((j<6?'x':'y')+j%6,j)),range(12).map(j=>mark(x(j),j))]));
 set('formula','Phase '+i+' · masked key '+(r&2859)+' · factors '+v.join(' × ')+' = <b>'+trial.pulse[i]+'</b> · phase mod 128 = '+i%128);
}
each('p',wires);click('next',()=>{$('p').value=(val('p')+1+(636-val('p'))%128)%512;wires()});
options('rule',Object.entries(wc).map(([k,v])=>[k,'Mod '+v.p+' · '+(k.startsWith('peak')?'best retention':'tap rule')+' · '+v.T+' ticks']));$('rule').value='peak32';
function waits(){
 let d=wc[get('rule')],i=val('tick');$('tick').max=d.T-1;i=val('tick');set('wn',i);wu=num(d.U);
 let z=Ix.flatMap(j=>range(d.w[j]).map(t=>[j,t])),[j,t]=z[i],p=d.p,c=range(p).map(k=>Ix.reduce((a,h)=>a+(h%p===k?sign(h):0),0));held=z;
 set('wo',stats([['Display U',1],['Future states',d.P],['Closed U',d.U],['Ticks',d.T]]));
 set('holds',svg(line([23,203],[441,203],steel)+line([23+410*j/511,19],[23+410*j/511,215],ink)+d.w.map((w,i)=>w>1?line([23+410*i/511,203],[23+410*i/511,203-178*(w-1)/(Math.max(...d.w)-1)],sign(i)>0?teal:red,3):'').join('')+txt([26,225],0)+txt([432,225],511)+txt([230,252],'Phase · highest addition '+(Math.max(...d.w)-1)),264));
 set('status','Phase '+j+' · tick '+(t+1)+' of '+d.w[j]+' · <b>'+(t+1===d.w[j]?'exit':'hold')+'</b><br>Display '+(j%p)+' → '+z[(i+1)%z.length][0]%p+' · joint state '+i%d.P+' → '+(i+1)%d.P);
 set('exits',svg(line([20,114],[440,114],ink)+c.map((v,k)=>{let x=20+420*(k+.5)/p,y=114-80*v/Math.max(...c.map(Math.abs));return line([x,114],[x,y],v>=0?teal:red,Math.min(26,285/p))+(v?txt([x,y+(v>0?-7:19)],v):'')}).join('')+txt([230,252],'Last ticks only · positive minus negative'),264));
 set('explain','Exit totals by parity stay −20 and +20. The visible runs repeat after '+d.q+' visits. Reading exit charge requires access to the joint record.');
 set('waitgrid',table([['Tick','Phase','Sign','Display','Joint','Exits'],...range(5).map(o=>{let k=(i+o)%d.T,[h,u]=z[k];return [k,h,sign(h),h%p,k%d.P,u+1===d.w[h]?'yes':'no']})]));
}
each('rule tick',waits);click('tick1',()=>{$('tick').value=(val('tick')+1)%held.length;waits()});click('hold',()=>{let i=val('tick');$('tick').value=range(held.length).map(j=>(j+i+1)%held.length).find(j=>held[j][0]===held[(j+1)%held.length][0]);waits()});click('loadwait',()=>load(wu));
options('loop',guard.checks.map(([k],i)=>[i,k||'Empty word']));
function loops(){
 let j=val('loop'),v=guard.checks[j][1],a=guard.cells.map(([p,n],i)=>(p-n)*v[i]);
 set('looprow',svg(line([218,2],[218,245],ink)+a.map((u,i)=>txt([10,23*i+19],guard.edges[i],'start')+line([218,23*i+14],[218+u*.3,23*i+14],v[i]>0?teal:red,9)+txt([445,23*i+19],u,'end')).join(''),248));
 set('kernel','Signed total '+guard.totals[j]+' · rust rows flip the previous charge. Left labels are packed edges.');
 let x=val('x'),k=transport.best.labels[x];set('xm',x);set('labels',table([['Cell','Positive','Negative'],...transport.best.rows.map(([p,n],i)=>[i===k?'◆ '+i:i,p,n])]));
 let out=[];for(let i=0;i<9;i++){out.push(transport.best.labels[x]);x=transport.D[x]}set('trajectory','Public labels '+out.join(' → '));
}
each('x loop',loops);panel();trade();steady();wires();waits();loops();
