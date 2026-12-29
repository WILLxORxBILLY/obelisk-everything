# Four independent local tests after cyclic return

**Every pattern of passes and failures occurs.** A table with just one failure needs at least four states per meaning. Twelve states suffice, generated from the two tested starts. Here we assume cyclic return and recovery on both sides, with opposite orders always distinct. We impose no symmetry on the table.

## How to read the tests

Use two Latin squares with disjoint entries at corresponding positions. Define $x_i*y_j=z_{P(i,j)}$ and $y_j*x_i=z_{Q(i,j)}$. Rotate each equation $a*b=c$ to $b*c=a$ and $c*a=b$. This defines all six operations uniquely by the Latin property. It gives cyclic return $b*(a*b)=a$ everywhere and recovers either input. Opposite orders differ on every active pair since an equality would rotate to $P(i,j)=Q(i,j)$.

Take $x=x_0$, $y=y_0$ and $R_b a=a*b$ when active, with silent turns fixing their targets. Read the four tests in this order.

1. $R_y^4 x=x$.
2. $R_x^4 y=y$.
3. $R_{x*y}^4 y=y$.
4. $R_{y*x}^4 x=x$.

Put $p=P(0,0)$ and $q=Q(0,0)$. Choose the unique nonzero indices satisfying
$$Q(c,0)=p,\qquad P(0,d)=q,\qquad Q(0,e)=p,\qquad P(f,0)=q.$$

| Test | After two turns | Exact pass condition |
|---:|---|---|
| 1 | $x_c$ | $c=f$ |
| 2 | $y_d$ | $d=e$ |
| 3 | $y_e$ | $P(c,e)=p$ |
| 4 | $x_f$ | $Q(f,d)=q$ |

For instance, in test 3 the next turn sends $y_e$ to the $x_i$ with $P(i,e)=p$. One more gives $y_0$ exactly when $Q(i,0)=p$, hence $i=c$. Test 4 uses the same lookup with the other square.

When all tests pass, rows $0,f$ and columns $0,d$ give two opposite Latin squares on $p,q$. These six states close under all firings. Conversely, a six-state closure forces these two subsquares, so all four tests pass.

## Four minimal witnesses

On indices $0,1,2,3$ write $A=i+j\bmod4$ and $B=i\mathbin{\mathrm{xor}}j$ using the two binary digits of the indices. All additions and subtractions in the table are modulo four.

| Only failed test | $P(i,j)$ | $Q(i,j)$ | Final indices in test order |
|---:|---|---|---|
| 1 | $A$ | $1+i-j$ | $2,0,0,0$ |
| 2 | $A$ | $1-i+j$ | $0,2,0,0$ |
| 3 | $A$ | $1\mathbin{\mathrm{xor}}B$ | $0,0,2,0$ |
| 4 | $B$ | $1-i-j$ | $0,0,0,2$ |

Each operation permutes the outputs when either input is varied. The two answers always have different parity. Here $p=0$ and $q=1$, so each row can be checked directly using the four lookups.

For minimality, $R_b^2$ permutes each outside fibre without fixed points. Indeed $R_b^2 a=a$ would give $(a*b)*b=a$ as well as $b*(a*b)=a$, violating the distinction between opposite orders. Size one is impossible. At size two a fixed-point-free permutation squares to the identity. At size three it is a three-cycle. Hence all tests pass at size two and all fail at size three.

The closure of the two starts has equal sizes in the three fibres by recovery and gives Latin subsquares. A proper subsquare has at most half the side length, since a row outside it must use distinct outside symbols in all its columns. At size four, any failure therefore forces all twelve states into the closure.

## Enumeration

Run `python3 -IB probes.py` here for [the results](logs/probes.txt). The [script](probes.py) fills all six products and iterates the actual turns. It checks the generated closure separately. To normalize $P$ without moving either start, rename symbols so $P(i,0)=i$, then permute the nonzero column indices so $P(0,j)=j$. Thus each normalized pair represents $n!(n-1)!$ labelled tables of side $n$ at these starts.

At side four there are 132 normalized pairs and 19,008 labelled pairs. Each of the 16 patterns occurs. With zero, one, two, three or four passes the normalized counts **per specific pattern** are respectively 18, 12, 6, 6 and 6. The all-pass pattern necessarily generates just the six-state subsystem. Every other pattern generates all twelve.
