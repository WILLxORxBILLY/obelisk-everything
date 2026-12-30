 if(mode==='clock'){
   const i=+k,s=(i+t)%4,x=DATA.elapsed[i][s],Z=DATA.clock,op=['increment','decrement','take zero edge','halt and reset'];
   contract='Single W · read → undo → wait → read';
   h='The first date selects a row. The second checks its depth.';
   why='Every step moves one column right. The row stays fixed. At the diagonal the elapsed counter is encoded by 2<sup>−i</sup>. Each check doubles it up to one. After four steps the same cell returns.';
   price='One permutation';fine='General finite realization is undecidable. This halting example has a four-phase witness.';
   let a=tag(4,14,'First date',teal,'start')+tag(280,14,'Phase at the second read',teal);
   for(let j of seq(4))a+=tag(126+j*94,38,j,j===s?red:ink);
   for(let r of seq(4)){
     a+=tag(35,70+35*r,'i = '+r,r===i?red:ink);
     for(let j of seq(4)){
       const cell=DATA.elapsed[r][j],X=126+94*j,Y=65+35*r;
       a+=rect(X-44,Y-14,88,28,i===r&&j===s?'#ffe4a6':j===r?'#dcd1f1':Q(cell)===1?'#b5dbd3':'#e6eff2',i===r&&j===s?'stroke="'+red+'" stroke-width="2"':'');
       a+=tag(X,Y+5,cell)
     }
   }
   a+=tag(7,212,'W × '+i+'    →    first read    →    undo    →    W × '+t+'    →    second read',teal,'start');
   stage('One clock, sixteen cells','Use the legal interface menu to move the first date. Scrub the timeline to change the lag. Violet marks each start and gold tracks the check.',
     'Date '+i+' · '+op[i]+' · phase '+s+' · x = '+x,
     'Each cell gives the private fraction x inside a unit. The actual probes have three colors and uniform first marginals. No controller receives the row.',a,225);
   head='Which part of the row survives?';theory='Elapsed x in teal and its square in violet, within a unit of mass 1/144.';
   const X=ticks.map(j=>Q(DATA.elapsed[i][(i+j)%4]));
   plot('diagram',[X,X.map(z=>z*z)],[teal,purple]);
   res='Depth '+t+' · x = '+x+' · y = '+num(Q(x)**2);
   note='Outside the diagonal the auxiliary descent need not match the program at the later phase. The trajectory below uses the private x bit alone.';
   trace='The compiler uses two signs to test fair events inside each hidden row. It checks every ordered pair of clock phases.';
   machine=Z.tests.toLocaleString('en-US')+' comparisons · '+Z.names.toLocaleString('en-US')+' probe names';
   scope='These are witness sizes. The elapsed tail forces at least five seeds in this example. The device stores the initial atom and one of four phases.';
   bars('resources',['Names','Seeds','Points'],[Z.names,Z.seeds,Z.physical],[purple,teal,red])
 }else if(mode==='mask'){
   const R=DATA.masks[k],bad=k==='one',v=['S⁺','S⁻','H'];
   contract='Two alternative first probes · shared atoms';
   h=bad?'Outside the row, a bias can cancel the first test.':'Adding the two tests cancels everything outside the row.';
   why='On the row the first signs both equal +1. Off it they disagree. Each required product with the later sign H must have zero mean.';
   price='Inside · '+R.interior;fine=bad?'The second product would have mean one. Omitting its equation lets a completely biased row through.':'Both product means vanish. Inside the row the later event must be fair.';
   let a='';
   for(let i of seq(8)){
     let [m,z,p,q,h0]=R.atoms[i],x=44+i*57;
     a+=tag(x,20,P.labels[i],route[t]===i?red:ink);
     [p,q,h0].forEach((v,j)=>a+=badge(x,50+34*j,v===1?'+':'−',j===t&&i===route[t],v>0?'#b8ded4':'#efe1d6',50));
     a+=tag(x,151,m?'in':'out',m?teal:purple)
   }
   v.forEach((z,j)=>a+=tag(6,51+34*j,z,j===t?red:ink));
   stage('Where the signs cancel','Each column is one atom of mass 1/8. Gold follows the selected atom through three diagnostic coordinates.',
    'Selected '+v[t]+' · atom '+P.labels[route[t]],
    'The display aligns alternatives. Each actual script chooses just one first sign. Only palette colors are released.',a,168);
   head='Can both checks pass?';theory='Probability of equality with H. Each required bar must reach exactly one half.';
   bars('diagram',['S⁺ with H','S⁻ with H'],R.corr.map(x=>(1+Q(x))/2),[teal,bad?red:purple]);
   res='Product means · '+R.corr.join(' and ');note='Taking their sum yields twice the average of H times the row indicator.';
   trace='Eight atoms before palette relabelling. Assign the same palette at both dates and across both potential comparisons.';
   machine=bad?'One comparison passes. Its mate rejects.':'The outside terms cancel on each atom.';
   scope='Here the row has mass 1/2. The reduction permits an unknown positive row mass.';
   bars('resources',['Whole event','Row event'],[dot(P.Y[2],P.f[2]),Q(R.interior)],[teal,purple])
 }else if(mode==='lag'){
   const R=DATA.lags[k],ok=k==='period',fail=k==='conflict',v=R.require[t],match=v==null||Q(v)===Q(R.agree[t]);
   contract='Return to the same read · agreement probability';
   h=ok?'Repeated positive delays admit a finite test.':fail?'Any finite clock must repeat its first disagreement.':'The first positive delay can force an extra phase.';
   why=ok?'After the undo, all positive delays repeat modulo four. Keep four phases from any candidate. The new cyclic table inherits each required law.':'Demand a fair bit and the opposite answer after one wait. '+(fail?'Demand equality from delay two onward. A period P repeats the opposite at 1 + P.':'Later delays are unspecified. A two-cycle suffices. A one-cycle cannot flip.');
   price=ok?'4 points':fail?'Impossible':'2 points';fine=ok?'Four dates have disjoint marks of mass 1/4. A four-cycle is sharp.':fail?'Shown below is a failed two-cycle. The contradiction applies to every period.':'One exceptional offset breaks the tail-period shortcut. The full class with this freedom is undecidable.';
   let a=stepbar(ticks.map(j=>(route[0]+j)%R.cycle),28);
   ['Asked','Actual'].forEach((label,r)=>{
     a+=tag(3,99+r*40,label,ink,'start',12);
     ticks.forEach(j=>a+=badge(77+46*j,97+r*40,(r?R.agree:R.require)[j]??'·',j===t,R.require[j]!=null&&Q(R.require[j])!==Q(R.agree[j])?'#fbd5c5':'#dfece9',42))
   });
   stage('Change the delay rule','Top row follows one physical phase. Lower rows compare full agreement probabilities. A dot leaves a delay open.',
    'Delay '+t+' · '+(v==null?'open':match?'matches':'fails'),
    'The general test permits a separate menu at delay zero. It requires periodic availability from delay one, including the returned probe name.',a,166);
   head='What does the sample clock predict?';theory='Probability that both reads agree under the displayed uniform preparation.';
   plot('diagram',[R.agree.map(Q)],[teal]);
   res='Agreement '+R.agree[t]+' · requested '+(v??'open');note='A public return must preserve the comparison law. A power restoring the physical state alone cannot reset the experiment.';
   trace='Candidate phases carry one mark. The first probe releases the bit and its declared inverse restores the original point.';
   machine='Current phase '+route[t]+' · mark '+P.Y[t][route[t]];
   scope='A finite controller can store phase. The experiment grants no inverse of W.';
   bars('resources',['Shown seeds','Shown states'],[R.cycle,R.cycle],[purple,teal])
 }else if(mode==='orbit'){
   const D=DATA.designs,g=D.groups[k],fresh=k==='fresh',d=Math.floor(t/3),j=Math.min(2,d);
   contract='Three passive tables · nine individual calls';
   h=fresh?'A new hidden turn at each table erases the family.':'The third table reveals a shared turn.';
   why='Read the three positions outside each edge 01, 12 and 23 on successive tables. The two shared families agree through eight calls. The product of all nine signs separates them.';
   price=t===9?g.mean:'0 gap';fine=t===9?'Expected product for this schedule. The shared families differ in total variation by 16/375.':'Total variation between the two families for the observed prefix, under the selected sharing rule.';
   let a='';
   for(let r of seq(3)){
     let x=80+r*160;
     a+=tag(x,17,'Table '+(r+1),r===j?red:ink);
     let z=0;
     for(let u of seq(5)){
       const l=2*Math.PI*u/5-Math.PI/2,X=x+51*Math.cos(l),Y=94+51*Math.sin(l),omit=u===r||u===r+1;
       if(!omit)z++;
       a+=circ(X,Y,13,omit?'#e4e9ea':r*3+z<=t?'#96cec1':'#ffebc0')+tag(X,Y+4,u)
     }
     a+=tag(x,175,'omit '+r+(r+1),purple)
   }
   stage('Three complementary triples','Teal positions have been read. Gold positions remain. Gray endpoints are skipped.',
    t+' calls · '+d+' complete triples · '+(fresh?'independent turns':'degree '+d+' rank '+D.ranks[d]),
    'Ranks use the entire menu of table products through that degree. The shown path is one test. The bit below marks the all-positive prefix.',a,190);
   head='How many design weights can be seen?';theory='Rank with all table products through each degree for one shared design.';
   bars('diagram',['Constant','One table','Two tables','Three tables'],D.ranks,D.ranks.map((_,r)=>r===d&&!fresh?red:teal));
   res='P(all + through call '+t+') = '+g.prefix[t];note='A single table can be queried repeatedly. Its likelihood is joint. Products multiply across tables only under the supplied independence.';
   trace='Twelve labeled cycles give two complementary six-element families. A shared conditional law survives all preparations in one batch.';
   machine=fresh?'No persistent design needed between tables.':'Six distinct conditional laws at an endpoint. A strict mixture needs twelve.';
   scope='These counts exclude table draws and the query controller. The two-state graph follows only the prefix event.';
   bars('resources',['Distinct shared laws','Interior mixture'],fresh?[1,1]:[6,12],[teal,purple])
 }else if(mode==='batch'){
   const n=T,par=k.endsWith('p')?1:-1,F=DATA.parity[n],v=F.means[par];
   contract='Exchangeable finite batch · '+n+' tables';
   h='Every proper subbatch hides the last bit.';
   why='Keep one design. Condition the full batch on the product of all address-zero signs being '+(par===1?'positive':'negative')+'. Before conditioning, any unused table supplies a fair sign. R denotes a read.';
   price='TV = '+(t===n?1:0);fine='Distance between the two conditioned laws on '+t+' tables. Every fixed proper subset agrees even when complete tables are read.';
   let a=stepbar(route.map((r,j)=>j===0?'1':r===route[j-1]?'+':'−'),26);
   for(let r of seq(2))for(let j of ticks){
     let x=13+454/(n+1)*(j+.5),v=F.means[1-2*r][j];
     a+=badge(x,94+r*37,v,j===t,r?'#eee5fa':'#d9eee5',454/(n+1)-5)
   }
   stage('No fixed batch cutoff','Top row shows the individual signs on the highlighted path, starting with the empty product. Below are mean prefix products for even and odd batches.',
      t+' of '+n+' read · product '+(route[t]?'+1':'−1'),
      'The last sign is determined by the preceding signs and the selected parity. These conditioned laws cannot be extended exchangeably by even one table.',a,159);
   head='Where do the two batches separate?';theory='Probability of positive running product. Teal is even and violet is odd.';
   plot('diagram',[1,-1].map(s=>F.means[s].map(x=>(1+Q(x))/2)),[teal,purple]);
   res='Selected mean '+v[t]+' · '+(t===n?'parity exposed':'families agree');note='Each sign string of the chosen parity has the same weight. An omitted coordinate is uniquely recoverable from all the others.';
   trace='Within the batch, conditioning couples the draws. They no longer factor over tables given the design.';
   machine=F.strings+' sign strings · '+(n-1)+' bits for a uniform choice';
   scope='Only the signs at address zero are counted. Preparing complete tables also requires their conditional contents.';
   bars('resources',['Sample size','Independent signs'],[n,n-1],[purple,teal])
 }else
