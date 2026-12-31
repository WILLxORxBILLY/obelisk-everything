 if(['fifth','sixteen','radius','clocks','budget','radii'].includes(mode)){
    let d=DATA.demo10[key],w=d.word,n=w[0].length,idx=t%n,s='',pt=route[0];
    let names=['AC','AB','CB','BB′','AA′','CC′','AB′','CB′','BA′','BC′'];
    const sign=(v)=>((v==='+')!==!!pt)?'+':'−';
    const title='One phase path · '+(pt?'negative':'positive')+' global sign';
    const showWord=(len=n)=>{
        let width=424/len;
        seq(len).forEach(i=>{
            let x=47+(i+.5)*width;
            s+=tag(x,18,i,t%len===i?red:ink);
            w.forEach((r,j)=>{
                let y=50+j*31,b=sign(r[i%n]);
                if(!i)s+=tag(20,y+2,'ACB'[j]);
                s+=badge(x,y,b,i===t%len,b==='+'?'#cae6de':'#e9e5f7',width-3)
            })
        });
    };
    trace='One W advances the date. The first read is actually undone before the second wait. The table shows alternative queries. Only two signs are released per script.';
    if(mode==='fifth'){
        let all=k==='all',steps=[3,4,6,8,9],target=DATA.fifth10.target;
        contract='Three fair probes · one cross tail';
        h='The fifth step raises the minimum';
        price=all?'Minimum order 18':'Order '+d.order+' works';
        why='Keep AC fixed at −110/993 at every gap. The two other local products are 15/993 and 128/993. Try removing any single step below. The retained values stay fixed.';
        fine=all?'Every shorter clock violates at least one exact inequality. This law uses 17 weighted words of length 18.':'This plan is an upper bound. A shorter solution for the reduced menu may exist.';
        showWord();
        steps.forEach((j,i)=>{
            let x=51+94*i,yes=String(j)!==d.drop;
            s+=tag(x,155,names[j],yes?teal:ink)+badge(x,187,yes?target[j]:'omitted',false,yes?'#cae6de':'#fae2d4',90)
        });
        s+=tag(240,225,'Requested correlations   ·   primes advance one date',teal);
        stage(title,'One component is shown above the requested step means. It may repeat sooner than the whole law.',
          'Date '+t+' · word phase '+idx+' · mass '+d.weight,
          'Gold follows one phase. The test uses all phases and both choices of the global sign. Every displayed menu still has the same three probe labels.',s,242);
        head='How much clock is enough?';theory='Each row gives a verified feasible order on this same target. The five-step minimum is exact. Violet bars show shorter witnesses.';
        bars('diagram',['All five',...steps.map(j=>'Omit '+names[j])],[18,12,12,4,4,12],['all','d3','d4','d6','d8','d9'].map(a=>a===k?teal:a==='all'?red:purple));
        res=all?'18 is necessary and sufficient':'The retained steps fit order '+d.order;
        note='For each length from 8 to 17 a linear form is nonnegative on all its realizations and strictly negative at the full target. Each positive length below eight divides a tested length.';
        machine='One menu change';scope='The number of clocks stays at one. All values are sampled before the script. The diagnostic follows just one pair of complementary words.';
        bars('resources',['Probes','Step tests','Word length','Wait order'],[3,all?5:4,n,d.order],[teal,purple,teal,red])
    }else if(mode==='sixteen'){
        let vals=DATA.limits10.orders, pass=n===16;
        contract='Full menu · common magnitude 63/227';
        h='Sixteen waits are necessary';
        why='The signs in order AC, AB, CB, BB′, AA′, CC′, AB′, CB′, BA′, BC′ are − − + + − + − + + −. Each prime means one wait. AC has this same correlation at every lag.';
        price=pass?'Order 16 works':'Order '+n+' fails';
        fine='At length '+n+' the exact maximum is '+d.z+'. The best shorter than sixteen is 179/645 at length ten.';
        showWord();
        s+=tag(240,157,'Maximum common magnitude   ·   lengths 8 through 16',teal);
        const y=z=>184+(Q('63/227')-Q(z))*12500;
        s+=line(26,184,455,184,red,1.7,'stroke-dasharray="4 4"');
        seq(9).forEach(i=>{
          let x=49+i*48,p=i+8,Y=y(vals[p]);
          s+=rect(x-12,Y,24,258-Y,p===n?gold:teal)+tag(x,279,p,p===n?red:ink)
        });
        s+=tag(240,302,'Baseline 0.27161   ·   dashed target 63/227',ink);
        stage(title,'The selected strip is one of '+d.count+' weighted words attaining this length’s maximum. Read down the gold column at date '+t+'.',
          'Word mass '+d.weight+' before sign and phase', 'The bars enlarge a narrow interval. The ten and sixteen bars differ by 2/146415. Exact values decide the comparison.',s,315);
        head='Read the difference at full precision';theory='Absolute magnitudes, scaled by 100,000 above 0.27. The bars share that baseline.';
        bars('diagram',['Order '+n,'Best below 16','Target'],[d.z,vals[10],vals[16]].map(q=>1e5*(Q(q)-.27)),[purple,teal,red]);
        res='Order '+n+' · '+d.z+' = '+Q(d.z).toFixed(8);
        note='Shorter orders through seven divide some length from eight through fifteen. Exact closed-walk bounds exclude every smaller order.';
        machine='What is counted?';scope='Wait order is the common period. The number of word rows and the size of their disjoint implementation answer different questions.';
        bars('resources',['Probes','Step tests','Wait order','Word rows'],[3,7,n,d.count],[teal,purple,red,teal])
    }else if(mode==='radius'){
        let r=d.h,ok=t<=r;
        h='How far can the wrong law pass?';contract='Four step tests · one cross tail';
        why='A flip of B forces a repeated A. Averages over a complete orbit force the endpoint product to vanish, yet the requested tail is '+d.delta+'.';
        price=ok?'Window passes':'Tail fails';
        fine='Requested k = '+d.delta+'. At offset '+t+' the trial gives '+d.lag[t]+'. No finite carrier realizes the target.';
        showWord(Math.min(12,n));
        s+=tag(240,155,'A at zero × C at the chosen offset   ·   mean over phases',teal);
        s+=line(15,209,465,209,ink,1);
        ticks.forEach(i=>{
            let z=450/ticks.length,x=15+(i+.5)*z,v=i<=r;
            s+=rect(x-z*.32,v?178:209,z*.64,31,t===i?gold:v?teal:red)+tag(x,260,i,t===i?red:ink);
        });
        stage(title,'First '+Math.min(12,n)+' of '+n+' phases. Each bar is a product mean of magnitude '+d.delta+'. Above the line is positive.',
          'Offset '+t+' · actual '+d.lag[t]+' · requested '+d.delta,
          'This target depends on the selected radius. A different rational input at each radius defeats any fixed window.',s,273);
        head='Whole orbit inequality';theory='The absolute tail must be at most the mean square of (A + A′ − B′ + B)/2. The supplied step rows make that square vanish.';
        bars('diagram',['Required |k|','Mean square'],[Q(d.delta),0],[red,teal]);
        res='First missed lag '+(r+1)+' · target impossible';note='The bound 1/(2h+1) is exact on this family. Lag tests include both orientations through h.';
        machine='Two different tests';scope='The relaxed trial is periodic. It passes the short lags and violates the actual tail. Twelve is a sufficient period to search for the four-step problem.';
        bars('resources',['Lag radius','Trial period','Search period'],[r,n,12],[teal,purple,red])
    }else if(mode==='clocks'){
        contract='Three directed steps · unequal noise';h='Two clocks on one permutation';
        why='Use the four-date component Q, the three-date R and independent constant signs with masses 111/128, 1/8 and 1/128. One initial draw fixes all answers.';
        price=t===12?'Both return':'Q '+t%4+' · R '+t%3;
        fine='The selected word is from '+k+'. At every date both endpoint marginals are fair under the initial sign.';
        showWord();
        [4,3].forEach((m,j)=>{
            s+=tag(17,167+38*j,j?'R':'Q');
            ticks.forEach(i=>s+=badge(51+34*i,165+38*j,i%m,i===t,i%m===0?'#cae6de':'#e9e5f7',30))
        });
        s+=tag(236,239,'Wait count from 0 to 12   ·   green marks phase zero',teal);
        stage(title,'Below the word, the two rows show simultaneous phase residues. Each seed uses only its assigned cycle.',
        'Date '+t+' · selected phase '+idx,'The union estimate forces a perfect quarter turn somewhere for any proposed order below twelve. Only orders four or eight survive it.',s,255);
        head='Eight-date separator';theory='Compare S = 2k − 2AB + CB + 2AB′ − 2BA′ + BC′ for the law with the universal length-eight bound.';
        bars('diagram',['Length eight','Noisy target'],[4,389/96],[purple,teal]);
        res='389/96 exceeds 4';note='All four cells in every requested pair are positive. The peak of the length-eight integer sum is 32.';
        machine='Period depends on the joint support';scope='The least common multiple is twelve. No sampled word here needs twelve distinct phases.';
        bars('resources',['Q','R','Common order'],[4,3,12],[teal,purple,red])
    }else if(mode==='budget'){
        let ok=!!d.code,z=d.zero,info=DATA.summary10.stats[d.code],all=DATA.summary10.menus;
        contract='Three names · '+d.mask.length+' step positions';h='Which comparison menus close?';
        why='Digits identify the seven available steps. A prime advances one date. The AC pair at all lags and both remaining local comparisons are included.';
        price=ok?'Period 12 suffices':'Outside the table';
        fine=ok?'Use template '+d.code+' with sign and index symmetries.':'This projection argument leaves the menu open for arbitrary amplitudes.';
        showWord();
        let prod=(i,j)=>sign(w[i][idx])===sign(w[j][(idx+1)%n])?'+':'−';
        let v=[[2,2],[0,0],[1,1],[0,2],[1,2],[2,0],[2,1]];
        seq(7).forEach(i=>{
            let yes=d.mask.includes(String(3+i)),x=44+65*i;
            s+=tag(x,156,(i+3)+' '+names[i+3],yes?teal:ink)+badge(x,189,prod(...v[i]),yes,'#e4e9eb',52)
        });
        stage('Which products are requested?','Gold marks the selected steps on a fixed example. A single tick shows one possible answer table from Q.',
          'Phase '+idx+' → '+((idx+1)%n)+' · '+(z?'zero tail':'arbitrary tail'),
          'The period claim applies to feasible inputs in the selected class. The example uses zero tail in either class.',s,209);
        head='Covered subsets by number of steps';theory='Counts out of 35, 21, 7 and 1 possible subsets respectively. Change the tail section to compare.';
        bars('diagram',['Four','Five','Six','Seven'],[4,5,6,7].map(j=>Object.values(all[(z?'1-':'0-')+j]).filter(Boolean).length),[teal,purple,red,ink]);
        res=ok?info.vertices+' vertices · '+info.facets+' facets':'No general classification';
        note='Two four-step patterns need a whole-orbit constraint when k can vary. Those are 3468 and 3579.';
        machine='Count the positions';scope='Letters are reusable commands. Testing another ordered pair consumes a row in the contract.';
        bars('resources',['Names','Step tests','Cross tails'],[3,d.mask.length,1],[teal,purple,red])
    }else{
        let gap=d.hi!==d.lo;
        contract='Full menu · one magnitude';h='How much correlation fits?';
        why='Choose a sign pattern. Increase all ten absolute correlations together. The first row gives a witness and the second gives a necessary bound.';
        price=gap?'One open interval':'Exact limit '+d.lo;
        fine='Achieved '+d.lo+' · upper bound '+d.hi+'. This direction has '+d.count+' labeled variants under symmetry.';
        showWord();
        names.forEach((y,i)=>{let x=26+i*47.5;s+=tag(x,157,y)+badge(x,188,d.direction[i],false,d.direction[i]==='+'?'#cae6de':'#e9e5f7',42)});
        stage(title,'The bottom strip is the target sign pattern. The top is one component of the achieving mixture, shown before phase averaging.',
        'Date '+t+' · component mass '+d.weight,'The plan includes every offset modulo its period. A single word need not have the ensemble correlations.',s,210);
        head='Achievable and excluded regions';theory='Starting from zero, every magnitude through the first bound is feasible. Above the second is impossible.';
        bars('diagram',['Achieved','Upper bound','Universal cube'],[Q(d.lo),Q(d.hi),.2],[teal,red,purple]);
        res=gap?'Unresolved above 63/227 through 7/25':'Matching bounds at '+d.lo;
        note='Any ten entries in [−1/5, 1/5] fit a common four-date plan. The sign-ray result goes further under a common absolute magnitude.';
        machine='1,024 labeled sign patterns';scope='Eight examples cover the eight classes of results. The remaining interval occurs in a single symmetry orbit.';
        bars('resources',['Determined','Open'],[1008,16],[teal,red])
    }
 }else
