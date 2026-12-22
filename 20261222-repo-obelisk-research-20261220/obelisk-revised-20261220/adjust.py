from pathlib import Path as P
p=P('build.py');s=p.read_text()
s=s.replace('for j,x in enumerate(rest,1):',"""for x in updates:
 if x['id'].startswith('X') or x['id'].startswith('H'):
  x['wave']='A' if not x['id'].startswith('H') and x['id']!='X16' else '2'
  if x['id'] in ('X09','X10','X11','X14'): x['decision']='Preserve the counterexample and exclude the failed claim from release.'
  if x['id'].startswith('H'):x['decision']='Research question. Do not count as a proved theorem.'
for j,x in enumerate(rest,1):""")
s=s.replace('The 58 units include','The 58 units include')
p.write_text(s)
s=P('book.md').read_text()
s=s.replace('**Page 158 of the research register**','**The first register, page 158,**').replace('**Page 195**','**Its page 195**').replace('The 50 rankings assessed publication prospects. They missed part of the mathematical argument.', 'The revised ranking adds eight entries. F07 is a synthesis. F08 gives a quantitative cost for nonlinear encoding.')
s=s.replace('The 50 rankings','The earlier 50 rankings').replace('The 50','The original 50')
s=s.replace('Lead with the sharp information bounds.', 'Lead with the sharp information and gate bounds.')
s=s.replace('Every fixed word still asks a linear question. The exponential is a cost of reuse.','Each fixed word asks a linear question. The exponential is a cost of reuse.')
s=s.replace('The same proof works for optimal unrestricted fixed width.', 'The result also holds for optimal unrestricted fixed width.')
s=s.replace('The strongest','The strongest').replace('The SAT runtime argument and entropy extrema are written proofs.', 'SAT runtime and the entropy extrema have written proofs.').replace('New Lean proofs verify the representative algorithm’s size and survival invariant.', 'Lean also checks pruning, the scaled entropy threshold, the seven-bit encoder and the missing-word sum identity.')
s=s.replace('External priority for the two extensions has not been established.', 'External priority for the extensions remains unconfirmed.')
s=s.replace('Research Register pp. 158 and 195','Original Register pp. 158 and 195')
s=s.replace('@entropy|',P('gates.md').read_text()+'\n@entropy|')
s=s.replace('@pnp|','''@equality|When the correction vanishes|Which outputs preserve the sum?
# The equality case

For independent full-support binary inputs, equality between entropy and weighted sensitivity holds **exactly when every occupied fibre is a subcube**. Each output fixes some coordinates, leaving the others unrestricted.

Expand conditional joint entropy by the chain rule. Each term is at least its version conditioned on every other coordinate. Equality forces equality term by term. Put each coordinate first in turn. Given the output, each is independent of all the others jointly. Factor off coordinates one at a time.

The resulting product distribution has rectangular support. Full support makes that rectangle the entire fibre. Conversely, conditioning a product law on such a rectangle retains independence.

For Boolean output, two nonempty proper subcubes covering the cube must be opposite halves along one coordinate. Only constants, coordinates and their negations attain equality.

<div class="accent">All 65,536 fair four-bit truth tables were checked. Exactly ten give equality. The proof above allows biased full-support inputs.</div>

@pnp|''')
s+='''

@comparison|External comparison|How much is actually new?
# The priority test

**Circuit cost.** [Find and Boyar](https://arxiv.org/abs/1407.6169) study vector-valued multiplicative complexity. [Braulov et al., 14 December 2026](https://arxiv.org/abs/2612.22834) obtain a lower bound of 1.5n minus a logarithmic term for an explicit scalar family in P. The problem here instead minimizes over all injective encoders on a promised union, at a fixed number of outputs. Neither result by itself implies the balanced optimum.

**Entropy.** The uniform subcube boundary has classical edge-isoperimetric antecedents. See [Ellis, Keller and Lifshitz](https://arxiv.org/abs/1702.01675). Treat the equality calculation as supporting material. The promising paper compares fixed width, fair activations and exact nonlinear cost together.

**Open check.** Search by injective Boolean extensions, almost bijections, partial functions and compression of unions of subspaces before claiming priority. The present searches found no exact match for those joint constraints.

<div class="accent">No inference from this encoder bound to a lower bound for deciding SAT is valid without an additional reduction that preserves costs.</div>
'''
P('Foundations.md').write_text(s)
