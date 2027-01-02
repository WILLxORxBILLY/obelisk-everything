"""Count of all doubly even self-dual codes of length 48 with labelled places: prod_{i=0}^{22} (2^i + 1)  [the standard mass
formula, quoted from memory, unchecked here].  Dividing by 48! (the place orders) gives a lower bound for the number of codes
up to reordering (all codes, not only these two patterns)."""
import math
N=math.prod(2**i+1 for i in range(23)); f=math.factorial(48)
print('labelled codes: about 10^%.1f;  48! about 10^%.1f;  codes up to reordering: at least about 10^%.1f'%(math.log10(N),math.log10(f),math.log10(N)-math.log10(f)))
print('expected matches if every code of length 48 were in one of the two patterns: at most about 10^%.1f'%(2*(math.log10(N)-math.log10(f))-33.0))
