"""Others hold each other (CHAIN step 266). Agent-written, Dec 31, 2026.
At each place of the net of triangles one thing at most: 1 x, 2 y, 3 x + y. Two are other if both are there and are not the same. A link changes over what is at its two ends if the number of links with two others at their ends stays. The links act one after another, in an order drawn by chance.
1. Few things on a net without end, 400 rounds: with the count kept, and with every change allowed. 2. The bodies of steps 258 and 262, hit by one thing: into what do they part? 3. A lump of 127 things with the greatest count, on a ring net of 48 by 48, with a gas: 8,000 rounds. 4. The same with every change allowed. 5. Triples far apart, with some single things: do lumps come about? A round: each link once."""
import numpy as np, itertools, collections
from multiprocessing import Pool
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
oth=lambda a,b:a!=0 and b!=0 and a!=b
