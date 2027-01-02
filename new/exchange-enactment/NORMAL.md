# Can any profile answer require a turn?

Put P(a,x) = produce(a,x), T(a,x) = turn(a,x), and write + for native other on profiles. On a positive contact P and T coincide. This already removes the last turn in [the cube experiment](SINGLE.md) using only produce. The exchange of a hot pair a,b by actor a+b gives b at a, a value available before any operation.

More strongly, without testing contact first,

    T(a,x) = other(x, produce(x, other(a,x)))
    P(a,x) = other(x, turn(other(a,x), x))

Indeed B(x,a+x)=B(a+x,x)=B(a,x). On a cold input the first outer sum returns x and the second gives zero. On a hot input both give a+x. All additions here are local calls to other. No increments of different acts are summed.

By structural induction every acyclic profile expression built from other, produce and turn has a turn-free expression with identical value, hence identical results under any downstream tests of that value. The converse elimination works for produce. With shared subexpressions, any subset of k designated turn sites may be replaced independently at a cost of two extra other calls per replaced site. The 2ᵏ choices of which original sites to retain have identical extensional answers. This says nothing about run time, source inspection, logging, or side effects. Calling produce may itself involve physical work.

## Sharp minimum

Take inputs a,x and free zero only, with two independent inputs available on both a cold and a hot test. Every term stays in their span. Encode a by 1, x by 2 and a+x by 3. The function is exactly a pair (cold coefficient, hot coefficient), coded as four times the first plus the second. All terms with the same code agree even on dependent inputs by substitution. Independent pairs detect distinct codes.

[normal.py](normal.py) obtains the operations on each span by asking [192 native bit questions](data/Gates.obl) in a symplectic frame with dual probes. Starting at the bank {0,5,10}, append every new output from every ordered pair of available functions, deduplicating banks at equal cost. Deleting gates that repeat an available function cannot hurt a shortest plan. Thus breadth first search gives exact minima including sharing. [Every shortest cost and one witness per function](data/cost.json) · [Direct identities and a cold counterexample](data/Rewrite.obl).

| Menu | Functions of 16 | Cost for turn, code 11 | Cost for produce, code 3 |
|---|---:|---:|---:|
| other | 4 | impossible | impossible |
| produce | 6 | impossible | 1 |
| turn | 7 | 1 | impossible |
| turn and produce | 10 | 1 | 1 |
| other and produce | 16 | 3 | 1 |
| other and turn | 16 | 1 | 3 |
| all three | 16 | 1 | 1 |

Consequently an **externally required** computation of the unrestricted turn map in at most two such gates must use a turn. At three this necessity disappears. With only produce any non-leaf vanishes on independent cold inputs. A bare leaf cannot be the required map either. On hot inputs only, one produce suffices. This separates a tight implementation obligation from an unconditional occurrence.

[Signed.obl](data/Signed.obl) checks that native signed enact really can recover the order of X and Z from their product sign. A duplicated test family with identical ordered operands and opposite stipulated issue flags fails covers. These flags describe two possible interpretations, never measured events. The signed product query concerns a word value. The profile compiler makes no claim of eliminating signed operations.
