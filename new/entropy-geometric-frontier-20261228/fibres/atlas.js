
const packet=@packet@, plans=@bill@, slices=@slices@,charge=@append/data@,forms=@native/tests@,ticks=@calls@;
const qnum=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b),modes=packet.panels,
ss=packet.S,ph=range(512),opt=(v,t)=>'<option value="'+v+'">'+t+'</option>',digit=n=>n.toLocaleString("en-US"),
dots=(i,group,flags)=>svg(ph.map(j=>{
 const xy=[13+14*(j%32),12+14*(j>>5)];
 return (j==i?dot(xy,7,ink)+dot(xy,5.9,'white'):'')+dot(xy,group[j]==group[i]?5:3,group[j]==group[i]?(ss[j]>0?teal:red):(ss[j]>0?'#a1c7c0':'#e7b8ab'))+(flags?.[j]?dot(xy,2,'white'):'')
}).join(''),236);
const point=(id,fn)=>click(id,e=>{let r=$(id).querySelector('svg').getBoundingClientRect(),x=Math.round(((e.clientX-r.left)*460/r.width-13)/14),y=Math.round(((e.clientY-r.top)*236/r.height-12)/14);if(x>=0&&x<32&&y>=0&&y<16)fn(x+y*32)});
let current=1,ii=1;
function update(){
 let p=modes[$('mode').value],six=val('cut')==6,h=six?p.six:p.four,i=val('phase'),[x,y]=p.keys[i],c=p.D[x],s=packet.pre[x]+'E'+packet.post[y],group=p.keys.map(([a,b])=>a*2+(six?b>>1:0));
 current=qnum(h.U);set('idx',i);set('out',stats([['Active U',h.U],['Conditional bits',fmt(h.C)],['Named r²',h.r2],['Biased cells',h.biasRank]]));
 set('matrix',table([['',...packet.post,'x','y'],...p.N.map((r,a)=>[packet.pre[a],...r.map((z,b)=>'<button '+(z?'':'disabled ')+'data-a="'+a+'" data-b="'+b+'" class="'+(a==x&&b==y?'active':'')+'">'+z+'</button>'),...p.D[a]])]));
 for (let b of $('matrix').querySelectorAll('button'))b.onclick=()=>{$('phase').value=p.keys.findIndex(([r,s])=>r==b.dataset.a&&s==b.dataset.b);update()};
 set('info','Matrix rank <b>'+p.ranks[0]+'</b> · '+packet.pre[x]+' has x − y = '+(c[0]-c[1])+' and x + y = '+(c[0]+c[1])+'.');
 set('lap',dots(i,group));let plus=ph.filter(j=>group[j]==group[i]&&ss[j]>0).length,minus=group.filter(v=>v==group[i]).length-plus;
 set('match','<code>'+s.slice(0,val('cut'))+'</code> | '+s.slice(val('cut'))+' &nbsp; · &nbsp; '+plus+' positive, '+minus+' negative.');
 let v=packet.X[i],a=1-2*par(v&9),b=1-2*par(v&36);
 set('pairResult','Phase '+i+' · taps '+v.toString(2).padStart(6,'0')+' (bit 0 at right) · χ₅₁ = '+ss[i]+' · rim ('+(a+b)/2+', '+(a-b)/2+') · '+(h.biasRank?'some charge survives.':'every occupied cell cancels.'))
}
each('mode cut phase',update);point('lap',i=>{$('phase').value=i;update()});update();
click('active',()=>{choose(0,current);$('root').scrollIntoView()});click('names',()=>{choose(6/7,4*current/39);$('root').scrollIntoView()});
function graph(data,colors,lo,hi,now,xt,ref=false){
 const pt=(j,y)=>[61+375*j/(xt.length-1),218-184*(y-lo)/(hi-lo)];
 let z=[0,.5,1].map(f=>{let y=lo+(hi-lo)*f;return line(pt(0,y),pt(xt.length-1,y),light,1.5)+txt([50,pt(0,y)[1]+5],+y.toFixed(4),'end')}).join('');
 for(let i=0;i<xt.length;i++)if(xt[i]!=='')z+=txt([pt(i,0)[0],244],xt[i]);
 if(ref)z+='<path d="M61,34h375" stroke="'+steel+'" stroke-dasharray="3,5"/>';
 z+=line(pt(now,lo),pt(now,hi),gold,1.5);
 data.forEach((arr,i)=>{let q=arr.map((v,j)=>pt(j,v));z+=path(q,colors[i],2.7)+dot(q[now],6,colors[i])});
 return svg(z,262)
}
function invoice(){
 let k=val('bill'),j=(k-16)/2,d=plans.rows[j],flags=ph.map(()=>0),keep=val('flag');
 plans.blocks.forEach(([i,l,y],b)=>{
  let [z,r,s]=d.Uplan[b];
  [r,s].forEach((u,h)=>{for(let [row,n]of [[i,modes.raw.N[i][y+h]-u],[l,z-u]])
    ph.filter(t=>modes.raw.keys[t][0]==row&&modes.raw.keys[t][1]==y+h).slice(0,n).forEach(t=>flags[t]=1)
  })
 });
 if(k===256)flags=plans.edits.full;
 let group=modes.raw.keys.map(([i,b],j)=>packet.pre[flags[j]?3-i:i]+'E'+packet.post[b][0]+(keep?' · '+flags[j]:''));
 let rows={};group.forEach((v,t)=>{if(!rows[v])rows[v]=[0,0];rows[v][+(ss[t]<0)]++});
 let u=0,ent=0;for(let [a,b] of Object.values(rows)){u+=4*a*b/(a+b)/512;ent+=g((a-b)/(a+b))*(a+b)/512}
 if(flags.reduce((a,b)=>a+b)!==k||Math.abs(u-(keep?qnum(d.U):1))>1e-8||Math.abs(ent-(keep?d.C:1))>1e-8)throw Error('receipt mismatch '+k);
 set('budget',k);set('cost',stats([['Visible cells',Object.keys(rows).length],['Residual U',fmt(u)],['Conditional bits',fmt(ent)],['Named r²',fmt(36/49+4*u/147)]]));
 set('curve',graph([plans.rows.map(r=>qnum(r.U)),plans.rows.map(r=>r.C)],[teal,blue],.96,1,j,plans.rows.map((r,i)=>i%40?'':r.k),true));
 set('flaglap',dots(ii,group,flags));let [a,b]=rows[group[ii]];
 set('fphase','Phase '+ii+' · '+group[ii]+' · '+a+' positive, '+b+' negative.');
 set('exact','Exact joint U = '+d.U+'. '+(k===256?'This optimum keeps all eight public cells.':k===248?'First attainment of the archive ceiling.':'The archive ceiling is 42671/42840.'));
 set('cells',table([['Visible key','Positive','Negative','Charge'],...Object.entries(rows).sort().map(([v,[a,b]])=>[v,a,b,a-b])]));
}
each('bill flag',invoice);point('flaglap',j=>{ii=j;invoice()});for(let [id,k]of Object.entries({min:16,keep:248,every:256}))click(id,()=>{$('bill').value=k;invoice()});invoice();
function bank(){
 let n=val('size');$('occupy').max=n-1;let p=val('occupy'),i=slices.grid.findIndex(v=>v.N==n&&v.p==p),r=slices.grid[i],b=ticks.grid[i];
 set('num',n);set('occ',p);
 set('dims',stats([['Grades',digit(r.m)],['Loop signatures',digit(r.h)],['Binary flip rank',r.r],['Universal flip',r.flip?'Exists':'Absent']]));
 set('orders',table([['Order','Relative rank','Final sign rank'],...r.v.map((v,j)=>[j,digit(r.a[j]??r.h),digit(v)])]));
 set('readcost','At order one, '+digit(r.h-(r.a[1]??1))+' further relative totals are needed. Minimum sum of orders beyond stock = '+digit(r.price)+'.');
 set('calls',table([['Calls','Rank','Gain'],...Object.entries(b.rank).map(([k,v],i)=>[k,digit(v),digit(v-(Object.values(b.rank)[i-1]||0))])]));
 set('callcost','Least total guarded calls for a basis = <b>'+digit(b.calls)+'</b>. A degree d &gt; 0 costs max(8, 2d + 2⌈d/6⌉).');
 set('lost',r.h===1?'Singleton boundary. Every identity loop has the same effect.':n===2*p?'Complementary grades have identical loop signatures. '+digit(r.m-r.h)+' grade directions stay hidden. A canonical prefix bank of depth two resolves the signed discrepancy.':'Every grade has a distinct loop signature. The ranks determine the available tests. Actual signed totals must still be checked.');
}
each('size occupy',bank);for(let [id,[n,p]]of Object.entries({orig:[5,2],off:[11,5],mid:[12,6],large:[19,9]}))click(id,()=>{$('size').value=n;$('occupy').max=n-1;$('occupy').value=p;bank()});bank();
function twist(){
 let j=val('future');set('layer',j);
 set('readers',forms[2].ladder.map(r=>{
 let d=r.depth[j],cells=d.cells,m=Math.max(...cells.map(([a,b])=>a+b)),w=420/cells.length,h=90/m,c=0;
 let plot=cells.map(([a,b],i)=>{c+=(a+b)*g((a-b)/(a+b))/40;let x=20+w*(i+.5);return line([x,110],[x,110-a*h],teal,.75*w)+line([x,110-a*h],[x,110-h*(a+b)],red,.75*w)}).join('');
 return '<div><h3>Reader '+r.name+' &nbsp; / &nbsp; '+cells.length+' cells</h3>'+svg(plot,125)+'U = '+d.U+' &nbsp; · &nbsp; C = '+fmt(c)+' &nbsp; · &nbsp; '+cells.filter(([a,b])=>a!==b).length+' biased</div>'
 }).join(''))
}
each('future',twist);for(let [id,n]of Object.entries({present:0,closed:2}))click(id,()=>{$('future').value=n;twist()});twist();
function atCut(refresh){
 let a=charge.panels[$('pop').value],j=val('time'),v=a[j];set('issued',j);
 set('cstats',stats([['Prefixes',v.rows],['Profiles',v.profiles],['Completion rank',v.rank],['Signed monitor U',v.UQ]]));
 set('timeline',graph(['Uprofile','UQ','UP'].map(k=>a.map(v=>qnum(v[k]))),[blue,teal,red],0,1,j,range(10)));
 set('cuttable',table([['Record','Terminal U','Bits'],...['Profile','Signed','Exact'].map((s,i)=>['<b style="color:'+ [blue,teal,red][i]+'">'+s+'</b>',v[['Uprofile','UQ','UP'][i]],fmt(v[['CV','CH','CP'][i]])])]));
 if(refresh)set('block',v.blocks.map((e,i)=>opt(i,e.key)).join(''));
 let r=v.blocks[val('block')];set('parts',table([['Prefix',...r.w.map(s=>s||'∅'),'Terminal charge'],...r.N.map((row,i)=>[r.h[i]||'∅',...row,r.a[i]*r.signedSum[i]])]));
 set('f09','Rows count suffix occurrences. The prefix inversion sign alone has U = '+r.Ua+' in this block. The weighted completion block has rank '+r.rank+'.');
}
each('time pop',()=>atCut(true));each('block',()=>atCut(false));atCut(true);
