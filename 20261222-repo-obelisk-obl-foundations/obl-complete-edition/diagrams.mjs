const charts={
10:[
 ['Source occurrence','A person states a question. Keep the exact version and speaker.'],
 ['Interpretation','A reader proposes what it means. Several readings may coexist.'],
 ['Formulation','Domain · supplies · target · legal actions · cost · required equality'],
 ['Construction','Bind the ordered inputs, including repeated uses.'],
 ['Execution','Record the result, trace, price and assumptions.'],
 ['Claim and evidence','A proof or obstruction addresses one exact claim.'],
 ['Review and revision','An authority rules on a scope. Old evidence keeps its original meaning.'],
 ['Next formulation','A new participant can now ask a different question.']
],
11:[
 ['Participants','Each live expression has an owner, a private history and a set of grants.'],
 ['Formulation and duty','Name the required result and the promises that must survive.'],
 ['The .obl program','Queries, named constructions and judgments'],
 ['Rust evaluator','Parse, check types, preserve occurrences and evaluate exactly.'],
 ['Independent checks','Lean checks the proposition. The correspondence review checks which question was proved.'],
 ['External actions','A separate interface handles authorization, observation and delivery.'],
 ['State and evidence','Commit the event, licensed evidence and successor heads.'],
 ['Derived views','Observatory · laboratory · treatise · programmatic access']
],
15:[
 ['Assume a comparison','Items, one positive pair, self-silence and reciprocity'],
 ['Fix a reference','A query returns a bit for each possible argument.'],
 ['Combine answers','Recursive disagreement gives fusion, cancellation and linear profiles.'],
 ['Supply nonlinear control','One product lets a reading condition another. A unit completes the finite Boolean bank.'],
 ['Check preservation','Can one retained value require two different answers?'],
 ['Admit an encounter','A1 constrains transition. A2 tests viable choices. A mandate makes progress a duty.'],
 ['Keep the history','A trace becomes a query on possible continuations.'],
 ['Identify state','Merge histories only where no promised future can separate them.'],
 ['Continue','Transfer sufficient state, authority and evidence. Ask the next question.']
]}
for(const [g,steps] of Object.entries(charts)){
 const id='<article class="guide" id="g'+g+'"'
 const a=preface.indexOf(id),b=preface.indexOf('</article>',a)
 const sub=preface.slice(a,b)
 const m=/<pre><code[^>]*>[^]*?<\/code><\/pre>/
 const diagram='<div class="pathway">'+steps.map(([name,x],i)=>'<div><b>'+String(i+1).padStart(2,'0')+'</b><span><strong>'+name+'</strong>'+x+'</span></div>').join('')+'</div>'
 if(!m.test(sub))throw Error('no diagram '+g)
 preface=preface.slice(0,a)+sub.replace(m,diagram)+preface.slice(b)
}
