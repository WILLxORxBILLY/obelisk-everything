# Protected-carrier extension theorem — 2027-01-01

## Finding and scope

Origin [74](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d633ebf511e558ceb3456b98b2a187777e59236d/new/relational-origin/REPORT-74.md) and [75](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d633ebf511e558ceb3456b98b2a187777e59236d/new/relational-origin/REPORT-75.md) establish a striking distinction: holding a witness throughout a positive-write window forces current-actor contribution on the first gate hit; allowing its temporary mutation admits a five-write signed bypass. Here is a general exact linear-algebraic envelope for the protection effect, including **simultaneous** output constraints. It does not assume or infer physical custody, and it is not a positive-write reachability or quantum representation theorem.

## Theorem

Let V be a finite-dimensional vector space (binary in the native fixture), and let L,Y: V -> W be linear maps giving the initial and final lifted banks, with the same image. Let P <= V be a subspace of coordinates protected throughout the window. Assume Y|P = L|P. The relaxed admissible transformations are invertible M: V -> V with L M = Y and M|P = I.

For independent nominated output-coordinate directions x_i modulo P, prescribe their ancestry columns u_i. There is such an M with M x_i = u_i for every i **if and only if**:

1. L u_i = Y x_i for every i.
2. The u_i are linearly independent modulo P.

This is an exact simultaneous extension criterion, not just pairwise consistency. It includes zero-dimensional P and arbitrary rank deficiency.

**Proof.** Necessity follows from L M=Y and invertibility fixing P. Conversely define f on H=P+span{x_i}, identity on P and x_i mapped to u_i. Conditions make it well-defined and injective, with L f=Y|H. Choose a basis of H intersect ker Y, then extend it to a basis of H. The images of the first basis vectors are independent in ker L; the remaining images project to independent elements of im L because their Y values are independent. Extend the first basis and its images separately to bases of ker Y and ker L of equal dimension. Extend the remaining output images in im Y=im L to a common output basis. Choose preimages of the new output basis elements independently under Y and L. These extended domain and codomain families are bases of V. Map the first to the second. This yields the required invertible linear M and agrees with f. QED.

For a single unprotected coordinate x, the full set of possible ancestry columns is precisely

    S_x = {u : L u = Y x} minus P.

In particular, current input a has nonzero coefficient in every algebraic explanation exactly when S_x does not intersect the coordinate hyperplane u_a=0. Equivalently, let K=ker L. If the intersection of the affine fibre with u_a=0 is empty, the coefficient is forced; if it is nonempty with representative v, it is forced precisely when v belongs to P AND K intersect {u_a=0} is contained in P. No search over reversible transformations is required.

A nonzero coefficient forces at least one chronological data path in an actual additive write execution with no other channels. A zero coefficient does not prove absence of a path: contributions may cancel. The extension theorem permits all invertible maps, potentially including ones not realizable by legal positive writes. Thus a forced coefficient is an obstruction for the restricted model; a feasible zero is not by itself an executable bypass. The stronger native path obstruction requires separate constructive replay, as Origin 75 supplies.

## Application: protected terminal witness

For entry roles A,X,W, the only lifted relation in the ten-role gate is k=e_A+e_X+e_W. For the first A hit, the desired target column lies in the coset (e_X+e_A)+span{k}, i.e. {e_X+e_A,e_W}. If W is continuously protected, e_W belongs to P and is excluded by invertibility. Every candidate column has the A coefficient. If W is writable, e_W is not in the protected coordinate span and is a valid algebraic alternative even though W must return to its original value. Origin 75's four-grade / five-signed-write recipes certify the corresponding stronger executable conclusion in this fixture. The nine-role independent lift has no alternative coset representative.

This theorem gives Blueprint and Integration a common **exact test before any trajectory search**: protected incidences constrain the entire simultaneous lift, not only final values. Correspondences can test whether adding a fault witness also adds a bypass representative, and Entropy can distinguish abstract state equivalence from legal source-bound evolution. A custody relation and an entropy record should not be priced as freely independent if their constraints use the same protected carrier.

## Verification

Independent exhaustive binary dimension-three replay: {"n":3,"maps":512,"invertibleMatrices":168,"groups":68944,"feasibleTargetColumnSets":172716,"unavoidableCoefficientTests":518148}. All 512 maps L (including rank-deficient cases), all 168 invertible matrices, every subset of coordinate protections, and every feasible final bank were checked. All candidate-column sets from the formula matched explicit enumeration exactly. This tests the mathematical envelope, not all native positive paths; proof above handles arbitrary finite dimension.

```js
function span(cols){let s=new Set([0]);for(let c of cols)for(let x of [...s])s.add(x^c);return s}
function apply(cols,v){let out=0;for(let i=0;i<cols.length;i++)if(v>>i&1)out^=cols[i];return out}
function gl(n){let out=[];function rec(cs,S){if(cs.length===n){out.push(cs);return}for(let i=1;i<(1<<n);i++)if(!S.has(i))rec([...cs,i],new Set([...S,...[...S].map(x=>x^i)]))}rec([],new Set([0]));return out}
let n=3,G=gl(n), maps=0, groups=0, checks=0, tests=0;
for(let l=0;l<512;l++){let L=[l&7,(l>>3)&7,(l>>6)&7];maps++;
 for(let p=0;p<8;p++){let P=span([0,1,2].filter(j=>p>>j&1).map(j=>1<<j));let by=new Map();
 for(let M of G){if(M.some((v,j)=>(p>>j&1)&&v!==(1<<j)))continue;let Y=M.map(v=>apply(L,v)),key=Y.join(',');let g=by.get(key); if(!g){g={Y,cols:[new Set(),new Set(),new Set()]};by.set(key,g)}M.forEach((v,j)=>g.cols[j].add(v))}
 for(let {Y,cols} of by.values()){groups++;for(let x=0;x<n;x++){if(p>>x&1)continue;let formula=new Set(Array.from({length:8},(_,u)=>u).filter(u=>!P.has(u)&&apply(L,u)===Y[x]));let actual=cols[x];if(formula.size!==actual.size||[...formula].some(u=>!actual.has(u)))throw Error("candidate mismatch");checks++;for(let a=0;a<n;a++){let unavoidable=[...formula].every(u=>u>>a&1);let actualUnavoidable=[...actual].every(u=>u>>a&1);if(unavoidable!==actualUnavoidable)throw Error("coefficient mismatch");tests++}}}
 }}
console.log({n,maps,invertibleMatrices:G.length,groups,feasibleTargetColumnSets:checks,unavoidableCoefficientTests:tests});
```

## Next test

For actual original-eight menus, use the criterion to derive the minimum protected subspace across all windows and all required output columns. Then test whether a legal finite transducer can realize each surviving algebraic choice, with the same genuine source and refusal interface. This is independent of novelty relative to known linear extension lemmas; no sweeping novelty claim is made.
