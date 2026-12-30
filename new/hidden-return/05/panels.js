 const stage=(title,caption,more,under,canvas,H)=>{
   show('focus',true);set('scene','<div><h3>Selected experiment</h3><h2>'+title+'</h2><p>'+caption+'</p><b>'+more+'</b></div><div id="chart"></div>');
   svg('chart',H,canvas);set('annotation',under)
 };
 const stripe=(text,i,y)=>tag(5,y,text,i===t?red:ink,'start',13);
 const badge=(x,y,val,active,color='#dfece9',w=53)=>rect(x-w/2,y-14,w,23,active?'#ffe5a6':color,active?'stroke="'+red+'"':'')+tag(x,y+2,val,ink,'middle',13);
 const stepbar=(labels,y=37)=>{
   let s='',pitch=454/labels.length;
   labels.forEach((v,i)=>{let x=13+pitch*(i+.5);if(i)s+=line(x-pitch,y-3,x,y-3,teal,2);
   s+=badge(x,y,v,t===i,'#dfece9',pitch-10)+tag(x,y+28,i,t===i?red:ink)});
   return s
 };
 if(mode==='flag'){
   let n=+k,S=DATA.schedules[k],r=route[0],R=DATA.rare.find(v=>+v.n===n);
   contract='One silent wait · finite palette · p = '+R.p;
   h='The seed count grows linearly. The device grows quadratically.';
   why='Every start rises from low to high. To come back down it must meet a flag on at least one end of the drop. At each date only 1/'+n+' of the mass can carry a flag.';
   price=R.seeds+' seeds · '+R.states+' states';fine='Both minima attained together. '+R.seed_bits+' initial bits of capacity and '+R.state_bits+' persistent bits in fixed-width codes.';
   let pitch=393/(n+1),s=tag(4,16,'Phase',teal,'start');
   ticks.forEach(j=>s+=tag(73+pitch*(j+.5),16,j,j===t?red:ink));
   for(let i=0;i<n;i++){
     let y=41+25*i;s+=tag(4,y+3,'r'+i,r===i?red:ink,'start');
     for(let j of ticks){
       let a=S.x[j][i],b=S.f[j][i],x=73+pitch*(j+.5);
       s+=rect(x-pitch*.47,y-13,pitch*.94,22,b?'#ffda93':a?'#a7d6ca':'#e6eaec',j===t?'stroke="'+red+'" stroke-width="1.7"':'');
       s+=tag(x,y+3,a+(b?' ●':''),ink)
     }
   }
   stage('All '+n+' starting phases','Values show the concealed low or high bit. A gold cell carries a flag. Each row is repeated for six permutations of the label names.',
      'Tick '+t+' · flagged row r'+(t%n)+' · follow r'+r,
      'The red column follows the timeline. The final column repeats date zero. The required initial rise is tested only at the root.',s,45+25*n);
   head='Which rows can pay for a return?';theory='Teal · probability of high. Violet · probability of a flag, fixed at every wait.';
   plot('diagram',[S.x.map(a=>sum(a)/n),S.f.map(a=>sum(a)/n)],[teal,purple]);
   res='High mass '+num(sum(S.x[t])/n)+' · flag mass '+R.p;
   note='Within one palette each flagged seed has mass at most 1/'+6*n+'. Each positive seed must eventually be flagged.';
   trace='A cycle with m starting points contains at least m flags. Time averaging and Cauchy–Schwarz give at least 6 / p² states.';
   machine='One distinct '+n+'-cycle per seed attains the bound. At p = 0 no finite cycle can serve a start.';
   scope='The initial weights are uniform. A flagged pair discloses the full color order after just two reads. The low or high bit remains hidden.';
   bars('resources',['Relabellings','Seeds','States'],[6,6*n,6*n*n],[purple,teal,red])
 }else if(mode==='program'){
   let halts=k==='halt',R=DATA.counter.filter(a=>a.mode===k),r=R[t],Z=DATA.device;
   h=halts?'An exact finite completion':'No finite support can serve this run';
   contract='A finite guard · two silent advances';price=halts?'Finite witness':'Unbounded';
   fine=halts?'The compiled example uses '+Z.seeds.toLocaleString('en-US')+' seeds and '+Z.physical.toLocaleString('en-US')+' points. These are upper bounds.':'Every finite window works. The elapsed events need arbitrarily many distinct positive atoms.';
   why='W advances the counter program. An alternative Q branch checks hidden probabilities. No permitted script releases more than two colors.';
   let labels=halts?['Entry','Inc','Test +','Test 0','Halt','Entry']:ticks.map(i=>'c'+i),s=stepbar(labels,28);
   s+=tag(10,85,'Elapsed event probability',teal,'start');
   ticks.forEach(i=>{let x=13+454/labels.length*(i+.5);s+=badge(x,113,R[i].event,i===t,'#ede8f5',454/labels.length-5)});
   stage('Inside the time cycle','The event is hidden by a common permutation of the palette. Compare a forbidden diagnostic with either prescribed pair law using the palette control.',
     'Elapsed = '+r.elapsed+' · scaled chance '+r.event,
     'The boxes display program control and elapsed probability. The branch tests below use the same preparation.',s,133);
   let sel=$('probe').value,d=sel==='hidden'?Q(r.event):sel==='unit'?1/Z.unit:1;
   head=sel==='hidden'?'A comparison outside the menu':'A legal pair of colors';
   theory='Rows give the palette anchor, columns the second probe. Entries are joint probabilities under uniform relabelling.';
   matrix(seq(3).map(i=>seq(3).map(j=>i===j?(1-d)/3:d/6)),['0','1','2']);
   res=sel==='hidden'?'Diagnostic only · disagreement '+r.event:sel==='unit'?'Pinned probability 1/'+Z.unit:'Unequal with probability one';
   note='Each legal comparison starts with a fair choice among three colors. The inverse restores the seed before the second probe.';
   trace='Strictly decreasing powers of two. Each event outweighs all the smaller ones in this window combined.';
   machine='At least '+(Math.min(t,halts?4:t)+2)+' distinct seeds are forced so far including one outside the union.';
   scope='The implementation uses an intentionally large uniform grid. Proving that a finite witness exists does not require optimizing its size.';
   bars('resources',['Elapsed','Seed lower bound'],[+r.elapsed,Math.min(t,halts?4:t)+2],[purple,teal])
 }else if(mode==='tangent'){
   let bad=k.startsWith('bad'),n=+k.slice(-1),R=DATA.tangent.filter(a=>+a.n===n&&!!Q(a.leak)===bad),r=R[t],s='';
   contract='Auxiliary Q branch · counter '+n;h='Can a positive counter borrow a zero branch?';
   why='A proposed split removes mass z from all three coordinates. Advancing Q doubles the first moment and quadruples the second. The last check detects even a small false split.';
   price=bad?'Rejected at '+n:'Passes';fine=bad?'Every earlier score in this proposal is nonnegative. The last one rules it out.':'After this check the auxiliary path may return to its first point.';
   let X=x=>42+400*x,Y=y=>164-144*y;
   for(let j of [0,.5,1])s+=line(42,Y(j),442,Y(j),pale)+tag(34,Y(j)+4,j,ink,'end');
   for(let i=1;i<=80;i++)s+=line(X((i-1)/80),Y(((i-1)/80)**2),X(i/80),Y((i/80)**2),teal,2);
   s+=line(X(.5),Y(0),X(1),Y(1),purple,1.5);
   R.forEach((a,i)=>{let u=Q(a.x)/Q(a.t),v=Q(a.y)/Q(a.t);
     if(i)s+=line(X(Q(R[i-1].x)/Q(a.t)),Y(Q(R[i-1].y)/Q(a.t)),X(u),Y(v),red,1.4);
     s+=circ(X(u),Y(v),t===i?7:4,i===t?gold:red,'stroke="'+ink+'"')});
   s+=tag(237,187,'Normalized x',ink)+tag(54,13,'y / mass',ink,'start');
   stage('The last tangent separates the split','Teal traces the encoded curve. Violet is the final linear test. Red points use the proposed residual, divided by remaining mass.',
      'Depth '+t+' · score '+r.g,'The marker at the selected depth is gold. A path below the final line has negative score. The pair of endpoints used by the compiler imply every dyadic test.',s,194);
   head='A negative score rules out a split';theory='The score is y − 2x + remaining mass at the selected depth. Orange bars mark negative values.';
   let a='',dx=427/ticks.length;
   R.forEach((b,i)=>{let z=Q(b.g),x=36+dx*i;a+=rect(x+1,Math.min(109,109-99*z),dx-4,Math.max(1,Math.abs(z)*99),z<0?red:teal,i===t?'stroke="'+ink+'" stroke-width="3"':'')+tag(x+dx/2,182,i,i===t?red:ink)});
   svg('diagram',193,a+line(25,109,470,109,ink)+tag(15,113,'0'));
   res='At depth '+t+' · '+(Q(r.g)<0?'fails':'passes locally')+' · z = '+r.leak;
   note='At the decisive depth the cleared score is −z (2ⁿ − 1)².';
   trace='These proposed numbers are private event masses before scaling. The guard uses only comparisons of colors and fixed pins.';
   machine='Residual x = '+r.x+' · y = '+r.y+' · mass = '+r.t;
   scope='The dishonest panel follows a rejected candidate. It is not a possible exact device.';
   bars('resources',['Mass','x','y'],[Q(r.t),Q(r.x),Q(r.y)],[teal,purple,red],num);
 }else if(mode==='signs'){
   let m=+k,L=DATA.odd.find(x=>+x.m===m),a=Q(L.requested),s='';
   contract='One initial sign table · pair reads with undo';h='Every proper subset works. All '+m+' signs fail together.';
   why='A zero eigenvalue asks the sum of all signs to vanish. An odd number of signs cannot sum to zero.';
   price='TV gap '+L.tv;fine='Exact least worst pair error. The repaired symmetric table uses '+L.words+' words before any support reduction.';
   let d=420/m;
   for(let i=1;i<=m;i++){
     let y=1+(i-1)*a;
     s+=rect(39+d*(i-1),132-97*y,d-6,97*y+1,i===m?red:teal,i===t?'stroke="'+ink+'" stroke-width="2.5"':'')+tag(36+d*(i-.5),152,i,i===t?red:ink)
   }
   s+=tag(8,24,'Smallest requested Gram eigenvalue',teal,'start')+line(36,134,463,134,ink);
   stage('Grow a subset one sign at a time','Every proper set inherits a genuine law from a balanced even set mixed with independent signs. The common support fails only at full width.',
      t===0?'No signs chosen':t===m?'Full width · Gram passes, law fails':t+' signs · compatible',
      'Below, the count process follows the closest symmetric repair. It exposes a full candidate assignment for analysis.',s,164);
   head='Required pair correlation '+L.requested;
   theory='A matrix check alone accepts this table. Each off-diagonal entry must be an expectation under one shared preparation.';
   let M=seq(m).map(i=>seq(m).map(j=>i===j?1:a)),sz=226/m;
   let grid='';
   M.forEach((row,i)=>row.forEach((z,j)=>grid+=rect(118+j*sz,5+i*sz,sz-2,sz-2,i>=t||j>=t?'#e9eae9':i===j?teal:'#f1ae94')));
   svg('diagram',238,grid);
   res='At full width · requested E(sum²) = 0 · minimum = 1';
   note='Teal diagonal, orange off-diagonal. Pale cells have not yet been included.';
   trace='Closest fair pair correlation '+L.closest+'. A uniform mixture on sums −1 and +1 attains it.';
   machine='Zero requested variance in the all-ones direction cannot be explained by any distribution on odd sign sums.';
   scope='No independent resampling between queries. Only selected pairs are required outputs.';
   bars('resources',['Subset','All probes'],[t,m],[teal,purple]);
 }else if(mode==='actor'){
   let held=k==='held',R=DATA.actor.find(x=>x.mode===k),s=stepbar(['Prepare KXY','Toggle X','Toggle Y'],33);
   h='The actor changes the conditional law';contract='Fair K · independent X and Y with one-probability 1/4';
   why='Look at either result alone and the bit is fair. Now keep the first result. Does it change the forecast for the second?';
   price=R.given;fine='Chance the second mark is one given the first was one. This panel measures dependence.';
   stage('Two toggles, one retained stop',held?'Both targets see the same actor. The XOR of their marks survives exactly.':'The second target sees an independent actor. Its marginal agrees with the retained case.',
       'Tick '+t+' · '+(t? t===1?'first mark released':'second mark released':'before the toggles'),
       'Only the first actor is stored in the eight-point display. The independent alternative sums over the second actor.',s,72);
   head='Joint law after both toggles';theory='Rows are the first released bit and columns the second.';
   matrix([[Q(R['00']),Q(R['01'])],[Q(R['10']),Q(R['11'])]],['0','1']);
   res='Both margins 1/2 · conditional chance '+R.given;
   note='The second actor is an extra independent input in the redraw comparison.';
   trace='Counts (6,10) and (8,8) correspond to the same retained first answer on denominator 32.';
   machine=held?'One shared sign cancels in the product of the two target signs.':'Independent fair actors remove the original pair moment.';
   scope='The signed chart tracks the current diagnostic under the constant record.';
   bars('resources',['Unconditional','After first 1'],[.5,Q(R.given)],[teal,purple],num)
 }else
