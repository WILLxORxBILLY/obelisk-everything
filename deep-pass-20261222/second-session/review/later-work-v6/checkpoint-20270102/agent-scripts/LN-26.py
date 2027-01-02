import json
B='scratch/lw/files/12d742df741161a5c1774fd6742157a0b5c2fd62/'
P='new/fork-beal/after/'
F='force29/';S='shared28/'
R=[] 
def r(path,start,end,claim,kind,sp='report of a study'):
    t=open(B+P+path,encoding='utf-8').read()
    i=t.find(start)
    assert i>=0,(path,start)
    j=t.find(end,i)
    assert j>=0,(path,end)
    q=t[i:j+len(end)]
    R.append(dict(id='LN-26-%03d'%(len(R)+1),quote=q,file='later/12d742df74/'+P+path,line=t[:i].count('\n')+1,date='not stated in the file',speaker=sp,claim=claim,study=P+path.split('/')[0],kind=kind))
a=F+'REPORT.md'
r(a,'**One more retained bit','every future answer.**','Report 29 headline: an extra retained bit can save two paid products although the narrow record already fixes all future answers. Model: two-arm CNF cut, product counting.','result')
r(a,'Take a ≥ b ≥ 2','to equal x.','Source model: prefix blocks u,v,z; cross clauses forbid both arms nonzero; copy clauses force suffix y = x; all suffix acceptance bits are asked jointly.','definition')
r(a,'* The record “a completion exists”','separate refusal.','Keeping only "a completion exists" fails the test: two prefixes with that record disagree at suffix 0. An empty fibre is a separate refusal.','countermodel')
r(a,'* Every live prefix has','common rejected label.','By the report the least continuation-closed repair is the partition: each live prefix its own row, all dead prefixes one class.','forced')
r(a,'Charge one for each binary','do not cross the boundary.','Cost contract: one per binary change (product); other (XOR), constants and reuse free; temporaries do not cross the boundary.','definition')
r(a,'For any nonempty chain','exactly this partition.' if False else 'at each hop.','For a chain of boundaries of minimum width w: impossible if w<m=a+c+1, else total exactly s+h+e(min(w,s)). Written proof by the report.','result')
r(a,'Splitting rejected rows','changes the problem.','Condition: splitting dead rows, keeping error histories, side information or single-output requests are different problems.','status-or-limit')
r(a,'Pruning the present SAT question','simple uniform decision.','Pruning present existence needs only two labels at every depth, while literal continuation output is expensive.','result')
r(a,'No all-formula selector','conclusion follows.','The report draws no all-formula selector, Beal witness or P versus NP conclusion.','status-or-limit')
r(a,'Append j independent payload bits','affine wiring.','Receiver theorem on 231 live ten-pin keys: with 8+j bits and at least 6+j affine outputs on the promise, least decoder degree is four and product depth two. Proof includes an external finite scan.','result')
r(a,'[ReturnKey.obl](ReturnKey.obl) realizes','peer circuit.','An attained decoder uses 13 products and 36 XORs (peer 33 and 102); an upper bound, not a proved minimum.','result')
r(a,'For two independent fives','**4,453 or 4,454**.','The two-fives (forty-bit Fork) product price stays open between 4,453 and 4,454.','open')
r(a,'Each coefficient' if False else 'Here each coefficient is read','f flagged erasures is d≥2e+f+1.','Signed-read prices assume each coefficient read once, fresh paths, exact ternary symbols; correcting e substitutions and f erasures needs distance d≥2e+f+1.','definition')
r(a,'Exact preparation, simultaneous access','distance one.','Preparation, simultaneous access, acquisition and a physical event occurring are supplied premises; on all normalized real density operators the full map has distance one.','supplied')
r(a,'This report reuses the original operations.','extra foundational rule is assumed.','force, derive and expression checks are judgments; a decoder must be built and run; no oracle, policy, probability or new rule is assumed.','definition')
a=F+'Saturation.md'
r(a,'In Report 28 H2–H4 take c=0','all dead inputs.','With c=0, a≥b≥2, free affine binary product model: the exact partition code of any width with free decoding costs 2a+b-2 products (one dead label required when a>b). Closes an interval left open in Report 28.','correction')
r(a,'With a≥3 form T=[A]','the first pivot varying there, not a local parity rule for F.','A local parity argument fails: a shortcut gives independent balanced U,F; the real obstruction is the first pivot varying on the other arm.','countermodel')
r(a,'**General decoder lemma.**','m−1−r.','Receiver lemma: on m distinct messages of affine dimension r, spanning all functions by affine readout costs exactly m-1-r products.','result')
r(a,'the induction on flats' if False else 'The induction on flats,','written proofs.','The induction on flats and gate accounting are written proofs, not Lean.','status-or-limit')
a=F+'Free.md'
r(a,'The lower endpoint holds exactly when','forces the upper endpoint.','With c common free coordinates the optimum is 2a+b+c-2 exactly when a>b, c=0 or (a,b,c)=(2,2,1), else 2a+b+c-1; exact partition, free decoding.','result')
r(a,'In fact the exceptional saving','five output bits.','At (2,2,1) the five-product sender needs five output bits; every four-bit affine projection of it collides, so minimum width costs six.','result')
r(a,'**Repeated handoffs.**','the transmitted bits and constants.','Chain model: each boundary keeps the exact partition and each next stage sees only sent bits and constants.','definition')
r(a,'This counts logical products.','change the problem.','Transport reliability is not included; fresh measurement, common hidden state or another continuing request change the problem.','status-or-limit')
r(a,'A tempting padding shortcut','the first cylinder.','A padding shortcut at a>b fails because it merges two required distinctions.','countermodel')
a=F+'Return.md'
r(a,'Let I be the 231','on unattained words.','Theorem: live promise, 8+h bits, at least 6+h affine output combinations: minimum decoder degree is four even with free completion off the attained words.','result')
r(a,'The input promise is essential','collide in the implementation.','The live promise is required: raw 1 and live 645 collide.','countermodel')
r(a,'Replacing the eight command actions','would lose this pair.','Present answers do not suffice as a continuing record: keys 278 and 284 agree now and differ in later commands.','countermodel')
r(a,'Each failed evaluation is a certificate','proves no existence.','The kernel test is one-way: failure certifies a collision; passing proves no decoder exists.','status-or-limit')
a=F+'Spectral.md'
r(a,'In the price-4,453 hypothesis','It does not exclude eleven or twelve.','On any six-label line where the first post-five product has hard coefficient one, the twelve raw operand parts span at least eleven directions; eleven and twelve are not excluded.','result')
a=F+'DEFECT.md'
r(a,'**Theorem.** If a successful reading','arbitrary decoding.','On six-label restrictions: a successful reading of rank 2k+1 can be linearly coarsened to a successful rank 2k one. Information only.','result')
r(a,'The theorem concerns information.','need not preserve product cost.','The coarsening need not preserve product cost.','status-or-limit')
r(a,'This establishes sharpness','would itself extend by the theorem.','Countermodel: at k>=3 two excess directions give a successful reading with no linear coarsening to any smaller successful rank, so the one-excess theorem is sharp (information claim only).','countermodel')
a=F+'Eleven.md'
r(a,'Let k=p+2 sites','up to free correction.','With one coupled pair and h varying on at least two singleton blocks, no k+1 products on a rank 2k+1 layout recover the sign.','result')
r(a,'**Survivors with one coupled block.**','follows here.','Not classified: two coupled blocks, zero coupled blocks, rank 2k+2.','open')
G=F+'geometry/README.md'
r(G,'Use the supplied **ten cancellation cases**','finite projector family of the peer proof.','Inputs are supplied: ten cancellation cases, signed multiplication convention, eight actors and a finite projector family.','supplied')
r(G,'Without access to the actual coefficient','returns no answer.','Pulling a question back along moves answers nothing without access to the actual coefficient.','status-or-limit')
r(G,'A fixed set P of exact coefficient reads','minimum ternary Hamming distance exactly','For equal-dimensional supports with all character signings, the panel distance is a minimum over character halves (formula follows).','result')
r(G,'Once the identity is recovered','must separate them.','Once the signed state is identified every future deterministic move is forced; conversely any sufficient continuing record must separate states that some future distinguishes.','forced')
r(G,'One arbitrary bit can label' if False else 'Their 24 split fibres require just one bit','Locations 125 and 190 do suffice','At depth two one bit of arbitrary label would split the 24 fibres, but none of 50 single coefficients does; two locations 125 and 190 do. Checked by native refusals.','countermodel')
r(G,'Several turns on one accumulating state','different physical operations.','Turns on one state, reset, copy, preparation and exact reading are distinct physical operations.','status-or-limit')
r(G,'Finite-state error correction depends','identify the continuous family.','Error tolerance depends on the actual state family; a finite-bit record does not identify the continuous family.','status-or-limit')
D=F+'geometry/Direct.md'
r(D,'**Theorem.** For d>2e+f','witness selection oracle.','For d>2e+f a receiver recovers every coefficient from installed pairing, sign law, positions, symbols, r, e, with no state list; supports self-perpendicular, one shared state.','result')
r(D,'**Then x belongs to the true L','N(x)≤e.**','Membership rule: x is in the true support exactly when the count of conflicting received grades is at most e.','result')
r(D,'For d≤2e+f no receiver','full signed target.','Converse: at d≤2e+f no receiver always recovers the whole signed state; only for the full signed target.','result')
r(D,'A wrong sign can survive','on trust.','Received pivot signs may be wrong; the sign is chosen by scoring all characters.','forced')
r(D,'**Sharp scope.** If L is strictly smaller','despite lying outside L' if False else 'can pass for the wrong state.','Scope reversals: non-self-perpendicular L, unconstrained signs, unshared state or excess errors break the receiver; the final check can pass for a wrong state.','countermodel')
a=S+'REPORT.md'
r(a,'**A single extra product cannot','to determine that output by some decoder.','One extra product theorem: fixed panel with single-read flips, receiver with at most w+1 products implies w linear clean readings already determine the output.','result')
r(a,'**Raw recovery has a different exact law.**','to the clean minimum.','Raw recovery: if demanded answers affinely include all pins on an affinely spanning promise, one-error protection adds exactly n products.','result')
r(a,'Arbitrary compatibility masks, installation','supplies them.','The report says source installation, compatibility masks and a bounded fault budget are premises not supplied by positive otherness or sign conservation.','supplied')
r(a,'Start with mutual, self-silent otherness','anchored comparisons.','The stated start used: mutual self-silent otherness, a positive pair, anchored comparisons.','definition')
r(a,'A forced answer means','kept distinct.','A forced answer means all admitted matches agree; no matches is kept distinct.','definition')
r(a,'Finite rank and gate obstructions','remain different bills.','Finite obstructions settle neither P versus NP nor Beal; running, preparing, occurrence and output are separate costs.','status-or-limit')
a=S+'PROTECTED.md'
r(a,'The receiver sees only y, the installed','are a function of R.','Error model: each x may have zero or one flipped read; the record must be the same on all of them; no probability or scheduler.','definition')
r(a,'**Theorem 1 (one extra product).**','affine source bits cannot be sufficient.' if False else 'then $r\\le w$.','Theorem 1: products k≥w, and k≤w+1 forces w linear readings to suffice.','result')
r(a,'With two exceptional wires','outside this proof.','The proof does not cover two extra wires.','status-or-limit')
r(a,'The rank n−1 case attains','smaller length.','The read lower bound is only for fixed linear panels; adaptive or nonlinear panels are not excluded.','status-or-limit')
r(a,'Neither the assumption that a hidden key','successful .obl replay.','A successful .obl replay does not supply that a key is installed as its square class or a one-error guarantee.','supplied')
a=S+'historical/README.md'
r(a,'For one fixed formula in this family, L itself','at every depth.','Present existence on the same formula has a two-label uniform test at every depth.','result')
r(a,'For every a,b,c of H2','shared products.','The literal continuation bank costs exactly |S|+a+b-4 shared products; written induction.','result')
r(a,'For c=0 a code realizing exactly','2a+b−2 products.','Report 28 left the exact-partition code between 2a+b-3 and 2a+b-2 (closed later by Report 29).','open')
r(a,'Here set c=0.','**Proof.**' if False else 'minimum products = N − floor(log₂ p).','With m copies and at most p labels, minimum products are N - floor(log2 p) when 2^m≤p≤2^N, else impossible below 2^m.','result')
r(a,'We generate all completions','then retest.','The procedure as applied: generate all allowed completions, find first conflicting prefixes, refine by the requested continuations, retest.','definition')
r(a,'Neither an entropy law nor a probability distribution','this reduction.','No entropy law or probability distribution enters.','status-or-limit')
a=S+'PREFIX.md'
r(a,'Here is a stronger consequence','given in advance.','Moving the anchor excludes every uncoupled ten-direction six-prefix on a line where the sixth product first gives a sign (full-bank programs).','result')
a=S+'QUADRATIC.md'
r(a,'**Theorem.** On the full $2k$-bit cube','rank at most one.','If k+1 products compute a nonsingular quadratic on the full 2k cube, every live gate has mask rank at most one.','result')
a=S+'Isotropic.md'
r(a,'In the formal model where f varies','for their attainable rows.','The cut test is exact only in the formal model; no necessity inferred for attainable rows.','status-or-limit')
a=S+'HANDOFF.md'
r(a,'The corrected packet difference set omits','is withdrawn.','Withdraws earlier wording that limited the missing words to zero command differences; the set omits 832 words.','correction')
json.dumps(R)
open('scratch/lw/cards/LN-26.evidence.jsonl','w').write(''.join(json.dumps(x,ensure_ascii=False)+'\n' for x in R))
print(len(R))
for x in R: 
    if len(x['quote'])>600 or x['id'] in('LN-26-032',): print(x['id'],len(x['quote']),x['quote'][:900])
