 if(mode==='mux'){
    const d=DATA.demo9[key],r=d.stats[t],fail=k==='removed',slip=k==='slip';
    contract='Two copy equations · one exceptional pair';
    h='Which seeds obey the step?';
    why='The selector z routes the top two rows through a and b, the bottom two through c and d. One comparison asks U now to match V one wait later. The two transfer tests extend that agreement across the other class.';
    price=fail?'Half the seeds escape':slip?'Wrong point restored':'Both copies forced';
    fine='At delay one the routed error is '+d.stats[1][0]+'. The a to b error is '+d.stats[1][1]+'.';
    let labels=['z','a₀','bₜ','c₀','dₜ','U₀','Vₜ','a₀·z·bₜ'],xs=[28,80,133,185,237,289,341,422],s='';
    labels.forEach((x,i)=>s+=tag(xs[i],22,x,i>4?teal:ink));
    d.cells.forEach((x,i)=>{
      let j=i^((t-(slip&&t>0?1:0))%2),y=d.cells[j],a=[x[0],x[1],y[2],x[3],y[4],x[5],y[6],x[1]*y[7]];
      a.forEach((v,b)=>s+=badge(xs[b],54+32*i,v>0?'+':'−',i===route[0],(b===2&&v!==x[1]||b===6&&v!==x[5])?'#ffcbba':v<0?'#ede8f5':'#cae6de',b===7?82:44))
    });
    s+=tag(240,184,'Delay t   ·   fraction with a₀ ≠ bₜ',teal)+stepbar(d.stats.map(r=>r[1]),213);
    stage('Four equally weighted seeds','Gold follows the selected initial seed. Compare the first answers at zero with the second answers at the selected delay.',
      'Delay '+t+' · mean of last column = '+r[3],
      'Only delay one must copy. The last column must average to zero at every lag when enabled. Every row is a projection. No single script reveals the entire table.',s,254);
    head='Test the two original equations';theory='Mismatch probabilities for the routed pair, a to b and c to d. The experiment fixes only the one-step copy.';
    bars('diagram',['Routed pair','First copy','Second copy'],r.slice(0,3).map(Q),[teal,red,purple]);
    res=fail?'The routed test passes. Half the first copies fail.':slip?'An extra flip undoes the intended wait.':'Both transfers vanish at every delay.';
    note='On z = +1 the first copy is certain. Its error on the other class contributes with only one sign to the transfer test.';
    trace='Read U, restore the same point, wait t times, read V. The slipped variant adds a flip for positive delays.';
    machine='Two step equations become one';scope='A single merge adds two routed names, four intersection names and two signed transfers. The reference and selector are charged separately.';
    bars('resources',['Old steps','New steps','Extra names'],[2,1,10],[purple,teal,red])
 }else if(mode==='tiny'){
    const d=DATA.demo9[key],n=d.plans[0][0].length,r=route[0],period=d.pairs.length,turn=k==='turn',bad=k==='blocked';
    contract=n+' binary probes · '+(turn?'two steps':'one step');
    h=turn?'Can two dates close both equations?':'What does one shared plan require?';
    why=bad?'AC is always equal across the tail. A now equals B next. This forces BC equal, conflicting with a zero product mean.':turn?'A now equals B next, and B now negates A next. After two waits both signs have reversed.':'A now equals B next. The mixture assigns every sign for both dates at preparation. Repeating both columns preserves every requested cell.';
    price=bad?'Infeasible':turn?'Four dates required':'Two dates suffice';
    fine=bad?'This attempted witness exposes the forced BC law. The exact program supplies a separating dual.':d.p.length+' positive plans in this witness. Each may start on its own cycle.';
    let s='',y=51;
    ticks.forEach(i=>{
        let x=87+58*i;s+=tag(x,19,i,i===t?red:ink);
        d.plans[r][i%period].forEach((v,j)=>{if(!i)s+=tag(32,y+36*j,'ABC'[j]);
        s+=badge(x,y+36*j,v>0?'+':'−',i===t,v>0?'#bee3d6':'#e4deee',47)})
    });
    s+=tag(237,157,'All plans   ·   weights at preparation',teal);
    d.p.forEach((v,i)=>s+=badge(12+(i+.5)*456/d.p.length,191,v,i===r,'#e6eeeb',Math.min(71,456/d.p.length-4)));
    stage('The selected deterministic plan','The upper rows show the answers on one plan. The lower row gives the entire mixing law.',
      'Plan '+r+' · mass '+d.p[r]+' · phase '+t%period,
      'The identity arrows below track the plan index. For execution include the displayed phase and cycle it with W.',s,215);
    head='Pair agreement over all plans';theory='The first two entries are directed. Local entries use the same date. Only requested cells are obligations.';
    bars('diagram',['A → B','B → A','AB local','AC local','BC local'],d.pairs[t%period].map(x=>(1+Q(x))/2),[teal,purple,teal,teal,red]);
    res=bad?'BC agreement 1 violates the target 1/2.':turn?'A returns after four dates.':n===3?'AC has mean product 1/3 at all lags.':'AB always disagree locally.';
    note='With at most three names and one exceptional pair, a rational program on at most 64 tables decides existence.';
    trace=turn?'The two seeds are complements. A seam at date two reverses their roles and fails the equations.':'Compare all seeded answers before identifying any two dates. The dual in the conflict example is exact.';
    machine=period+' dates · '+d.p.length+' plan indices';scope='Sampling units and execution dates are distinct. The bar for points counts separate cycles before sharing.';
    bars('resources',['Names','Plans shown','Points shown'],[n,d.p.length,period*d.p.length],[teal,purple,red])
 }else if(mode==='cost9'){
    let d=DATA.demo9[key],x=d[t],m=DATA.counts9[k],one=k==='single',s='',names=['Flags & signs','Labels','Rows & bases','Slots & carry','Merges'],cost=[72,193,215,16,one?44:0];
    contract='Fixed guard · one entrance · two releases';
    h='What does one comparison cost?';
    why='Both fixed menus simulate the same interpreter. The compact version has six exceptional edges. A binary tree combines them into one using 44 more names. Only input probabilities vary within either menu.';
    price=m.names+' binary names';fine=m.rows.toLocaleString('en-US')+' pair rows including '+m.domains['1']+' exceptional. This is an upper bound.';
    names.forEach((v,i)=>{let y=21+i*29;s+=tag(6,y,v,ink,'start',13)+rect(141,y-12,cost[i]*1.2,15,[teal,purple,teal,purple,red][i])+tag(451,y,cost[i],ink,'end')});
    s+=tag(235,169,'Interpreter location by date',teal)+stepbar(d.map(x=>x.pc),198);
    stage('Every helper counts','A small prefix of the chosen run appears under the probe inventory. The highlighted location is internal to the conditional proof.',
      'Date '+t+' · '+x.pc+' · '+x.edge+' · mode '+x.mode,
      'The fixed controller has 32 locations and 68 edges. No location, edge or arithmetic register is an additional input to a probe.',s,240);
    head='Registers before the chosen edge';theory='Input n = '+(one?5:0)+'. The interpreter consumes a base-six digit by decrementing N, with quotient Q.';
    bars('diagram',Object.keys(x.reg),Object.values(x.reg),[teal,purple]);
    res=x.scratch===null?'Outside the test group.':'Remaining count '+x.scratch+' in the test group.';
    note='The initial edge loads the program number. The prefix is a calculation on a marked row and does not enumerate a realizing carrier.';
    trace='Input correlations have degree at most four in 2 raised to −n. The certificate may have unbounded period even though this menu is fixed.';
    machine=m.domains['1']+' exceptional · '+m.domains['*']+' tail rows';scope='The exact minimum number of names is open. With one exceptional comparison three names are decidable. With arbitrary steps two are decidable.';
    bars('resources',['Local','Step','Tail'],[m.domains['0'],m.domains['1'],m.domains['*']],[purple,red,teal])
 }else if(mode==='rays'){
    const d=DATA.demo9[key],n=+k,x=DATA.rays9.width[n-1],eq=d[t][0]===d[t][1];
    contract='Width two · length supplied · '+n+' points';
    h='When do two different words collide?';
    why='Compare j copies of a followed by b with b followed by j copies of a. Both have the same length. At j = 0 they are the same word. At every positive j they are distinct.';
    price=t===0?'Common origin':eq?'Collision at '+t:'Separated at '+t;
    fine='On '+n+' points no recorder delays the first collision beyond j = '+T+'.';
    let s='',X=j=>83+j*373/T,Y=i=>159-131*i/(n-1);
    seq(n).forEach(i=>s+=tag(32,Y(i)+4,i)+line(68,Y(i),465,Y(i),pale));
    ticks.forEach(j=>{
        s+=tag(X(j),187,j,j===t?red:ink);
        d[j].forEach((z,i)=>{
          let c=[teal,purple][i],u=X(j)+i*8-4;
          if(j)s+=line(X(j-1)+i*8-4,Y(d[j-1][i]),u,Y(z),c,1.7);
          s+=circ(u,Y(z),j===t?7:4,c,'stroke="white"')
        })
    });
    s+=tag(244,216,'Exponent j   ·   late b in teal   /   early b in violet',teal);
    stage('The two endpoint sequences','Each vertical level is a recorder point. Lines compare separate scripts as j changes.',
      'j = '+t+' · late b ends at '+d[t][0]+' · early b ends at '+d[t][1],
      'The proof uses negative powers to locate a collision. Only positive scripts are run. Advancing by a common cycle length makes the collision legal.',s,240);
    head='How far can a fixed cap get?';theory='The optimal first collision as a function of the cap. A window ending one exponent earlier passes.';
    bars('diagram',seq(7).map(j=>(j+1)+' points'),DATA.rays9.width.slice(0,7).map(z=>z.first),seq(7).map(j=>j+1===n?red:teal));
    res='First positive collision '+T;note='Each cap admits a finite check. The whole language has no finite permutation recorder.';
    trace='The graph below identifies the selected word family. It retains neither endpoint as an extra input to the recorder.';
    machine=x.cycles[1]?'Two disjoint a cycles':'One a cycle';scope='b swaps points 0 and '+x.b[0]+'. Waiting through the relevant cycle lengths returns both endpoints together.';
    bars('resources',['First cycle','Other cycle','First collision'],[...x.cycles,T],[teal,purple,red])
 }else if(mode==='spell'){
    const d=DATA.demo9[key],a=DATA.histories9[k][t],j=t+1,fmt9=v=>v.toLocaleString('en-US');
    contract='Rank '+k+' · full effect supplied at decoding';
    h='How many histories have the same effect?';
    why='Keep all nonempty partial transformations and count spellings exactly. The largest fibre gives a storage lower bound even if the decoder already knows the length and the entire final map.';
    price=fmt9(d.width[t])+' histories';fine=d.bits[t]+' bits needed in the largest fibre at length '+j+'.';
    let s=tag(15,20,'Codimension',teal,'start')+tag(188,20,'Effects',teal)+tag(292,20,'Minimum',teal)+tag(418,20,'Maximum',teal);
    Object.entries(a).forEach(([i,row])=>[i,...row.slice(0,3)].forEach((v,l)=>s+=badge([71,188,292,418][l],52+32*(+i-1),fmt9(v),l===3&&v===d.width[t],'#dfece9',l===3?122:99)));
    s+=tag(238,179,'Bits by tick   ·   length = tick + 1',teal)+stepbar(d.bits,207);
    stage('Multiplicity by domain','The minimum and maximum count spellings per effect at the selected domain codimension.',
      'Length '+j+' · '+Object.values(a).reduce((z,r)=>z+r[0],0)+' effects',
      'No probability enters these counts. The lower graph illustrates the separate, explicitly uniform law on successful words from a fixed start.',s,248);
    head='Storage for one length';theory='Bits conditional on the full map in teal. Violet gives the number of choice bits without final side information from a fixed start.';
    plot('diagram',[d.bits,ticks.map(i=>(i+1)*(+k-1))],[teal,purple],175,[1],(+k-1)*10);
    res='Conditional maximum '+d.bits[t]+' bits';note='The two counts have different side information. Neither implies undecidability.';
    trace='Each nonzero point has '+d.q+' legal next commands. Exactly one repeats the last command. The projected diagnostic records that event.';
    machine=d.q+' live choices per step';scope='An additional recorder for all histories must grow without bound. A cap on physical states is a separate resource.';
    bars('resources',['Map supplied','Fixed start'],[d.bits[t],j*(+k-1)],[teal,purple])
 }else
