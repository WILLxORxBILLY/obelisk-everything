# Critical binomial exponent and the exchange search

The original critical-binomial calculation fixes the differences that must remain observable. Write V for the binary input space and W for the required nonzero differences. A linear encoder may discard a subspace K exactly when K is disjoint from W. The minimum binary width d* is dim V minus the largest dimension of such a K. Its binary alphabet has size 2^d*. For partial reachability, count the occupied records separately from the size of the binary alphabet.

## Eight names

These requests use the reachable charges given by the original binomial construction, the masks of weight at most 2h+2, capped at eight. They check compact decoding on those sets.

| Composite uses h | Reachable charges | Nonzero differences | Minimum fixed binary width |
|---:|---:|---:|---:|
| 0 | 37 | 162 | 6 |
| 1 | 163 | 255 | 8 |
| 2 | 247 | 255 | 8 |
| 3 | 256 | 255 | 8 |

At h=0, the enumerated differences are exactly the masks of weight one through four. The replay uses a two-dimensional kernel with nonzero words of weights 5, 5 and 6. The quotient distinguishes all 37 inputs. Since 37 exceeds 32, six bits are minimal even among arbitrary fixed-width encoders. At h=1, every nonzero binary difference occurs. Any nonzero kernel loses a required distinction and eight bits are necessary. The same six-bit quotient now collides. This is the binomial threshold before full occupancy. The replay generates the input sets from the proven weight bound. It checks the resulting recovery questions and differences. It does not independently execute the charge dynamics.

## The solver observation

With n prefix bits xᵢ, the pair constraints T(xᵢ,xᵢ,yᵢ) force each yᵢ to be the complement of xᵢ. If the record has to answer all the possible suffix questions, asking whether the pin yᵢ=0 can be extended reads xᵢ. Hence every two distinct x prefixes have a separating suffix. The minimum is n bits and exactly 2ⁿ record classes on the full prefix space. The native replay explicitly constructs all 256 eight-bit prefixes and checks that the eight pinning probes are jointly sufficient and all necessary.

For the fixed unsatisfiable instance in the preceding [decision audit](../decision-audit/README.md), an odd cycle is mandatory. Every allowed completion fails, so the entire fixed-instance decision function has one semantic class. The earlier 12,289 was a count of memoized residual states visited by one implementation through its search, with all depths included. The critical exponent describes the minimum information needed under the declared continuation semantics. That bound on a reusable record gives a bound for an algorithm that explicitly lists every class. To extend it to all decision procedures would require proving that they must bear that cost.

From the Obelisk Core directory, replay and compare every response.

```sh
for request in replay/critical-binomial/*.request.json; do
  ./obelisk run < "$request" | cmp - "${request%.request.json}.result.json" || exit
done
```

The frozen requests include the expected SHA-256 receipts. The generator uses Node only to prepare the inputs and assert the native results. The replay itself uses the native executable.
