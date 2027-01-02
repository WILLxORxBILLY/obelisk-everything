"""Second count via the previous implementation, without the width cutoff."""
from previous.lift import counters
from audit import read
from collections import Counter

if __name__=='__main__':
    assert __debug__
    forms=counters(read()[0],6)
    hist=Counter()
    for (k,r,w),count in forms.items():
        assert w==10
        hist[k]+=count
    assert min(hist)==5 and sum(hist.values())==524288
    print('Full enumeration of 2^19 forms on the ten-dimensional active presentation')
    print('qubits, rank, presentation dimension -> count')
    for key in sorted(forms):print(key,'->',forms[key])
    print('Totals by cost',sorted(hist.items()))
