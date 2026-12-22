"""Read one pair of raw mixer powers from stdin. No challenge data or labels."""
from decimal import Decimal as D
import sys

p, m = map(D, sys.stdin.read().split())
coefficient = (p-m)/D('0.0002')
clipped = min(D('1.85149884'), max(D('-1.85149884'), coefficient))
print(clipped**2/D(972))
