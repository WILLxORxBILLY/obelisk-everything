# Blueprint 13 · Lean checks

Run `bash lean/verify.sh` in the study directory with Lean 4.36.0 on PATH, or set `LEAN` to its executable. The only external Lean module is Init. The verifier builds Routing.olean in a temporary directory for the identification proof, then removes it. Warnings fail the build. [Dependency output](axioms.txt) records each printed declaration and its transitive axiom set. The only dependencies beyond the kernel in those lists are the standard Lean axioms `propext`, `Quot.sound` and `Classical.choice`. No proof uses native evaluation, an external oracle or a postulated compiler correspondence.

## A physical contact

[Routing.lean](Routing.lean) uses six Boolean coordinates and adjacent pairing. `Route.diameterUpper` constructs a common hitting intermediate for any two nonzero points. `oneTurn` gives the exact one-turn criterion, and `diameterLower` excludes one turn even on the explicit pair of labels 2 and 8. Inverting the two actual hidden actors takes their reverse order. The existence proof does not give an issuer a route for free.

In the extended plane, `Dock.seven` recovers e under the disclosed odd calibration constraint on the first seven tag bits. Every individual site bit can vary, but those seven cannot vary independently together. `quotient` characterizes exactly the equality seen by the six fixed probes of an incoming reference. Handles j and j+e agree there. A comparison with f is outside this restricted probe family and can distinguish them.

`pulseBit` and `lane` prove the mask, change, restoration, reply and acknowledgement at one site. They permit any private bit there. `twoIngress` and `dualMasked` cover the two ingress variants, including a rejection with both pulses off. The second form gates each reply again with the measured acknowledgement. `noneActive` and `oneActive` justify folding a zero or one-site response over a nonrepeated list. `decode` recovers the two historical bits and the pure reference from the retained receipt. `feedback` shows that the first answer can address either the same site or its successor by straight-line dataflow.

`Fibres.routes` counts ordered hidden actor pairs for any nonzero input and nonzero endpoint. `cube` constructs the actual unit-counting sum on all 64 words, including zero. `first` transports any test function through one turn. Its measure has mass 32 on the initial point and one on each hit. `jointly` counts the 16 simultaneous hits of two distinct nonzero points. Applying the first-turn formula twice gives 1,056 on the diagonal, 80 on a hit and 16 elsewhere. These are fibre sizes, with no probabilistic assumption on issuer choices.

`Bridge.typed` verifies the four-leaf typed witness ((1,2),(1,15)). `Bridge.noRoutedPath` excludes even the first and third literal requirements at every start, after *any* common two-turn relabeling. Its obstruction uses a preserved comparison of the first two actors. An interface for selecting an installed name cannot supply the missing start.

## Names and information

[Nominal.lean](Nominal.lean) models installed names, separate allocation tokens, aliases, guards, named lines and noncollapsing composition. `rigid` and `cannotBind` fix the nominal endpoint on every success. `staticBound` counts how many distinct statically compiled lines are needed to cover a prescribed family of first endpoints, even when guards may fail. `driver` expresses the coverage condition for a hypothetical value-dependent issuer. It is a relation, without a construction of an issuer in the language.

[Sharp.lean](Sharp.lean) establishes the exact storage test on any consecutively indexed information fibre. `slot` checks packing and decoding 253 histories. Zero denotes off, and each of 63 sites has four cases for reply and ingress. `widths` evaluates the corresponding six and eight bit bounds, the three route-fibre costs, and the nine bits needed if all 424 candidate laws must be resolved. Such bounds apply under the indicated side information and separation demand. A repeated response in a frozen bank can have a smaller fibre.

`missing` proves that a required distinction cannot be inferred from two coincident visible records. `copyCannotAuthenticate` excludes simultaneous acceptance and rejection of byte-identical public input by one verifier. `liveOneBit` checks the conditional minimum when the authority supplies an actual protected live/spent distinction. An accepted operation swaps the live bit into a prepared output. Its inverse is possible, so anti-rollback requires an additional trust boundary. A reversible circuit alone supplies no such boundary.

## Exact scalar indicator cost

The one-hot price counts one newly available binary value per nonlinear product and permits free XOR and constants. Given the input bits and the individual product outputs, each remaining tap is affine by composition. Subtract the all-off row to obtain linear taps on centered rows. `Fan.indicators` forms the XOR of an arbitrary subset of rows. If all nonzero-address singleton taps are present, the subset can be read back. Therefore the row space must have at least as many dimensions as nonzero addresses. `need57` applies this to 63 rows on six input bits. `halfOK`, `row` and `oneHot` check the consumer's two 3-bit blocks, interior and edge recovery with 4 + 4 + 49 products.

For two ingress lines per site, allow both source bits on the off request. The 126 exposed indicators plus the source bit yield the remaining singleton, off on ingress one, by XORing the source with all ingress-one site indicators. `need120` verifies this elimination for every centered row. Thus 127 dimensions are needed from seven inputs. Forming the 57 address products and 63 further source products attains 120, with the other arms recovered by XOR. `both` checks the two formulas. This counts only scalar indicator formation. It excludes all subsequent response masking, and gives no corresponding lower bound on arbitrary profile turns.

The proofs apply to the stated data and access models. Native and Rust replay check their implementation separately. They do not formalize parsing, the full linker, controller hardware, or cryptographic origin authentication.

## Identifying the two-turn action

[Identification.lean](Identification.lean) distinguishes recovery of the function on profiles from recovery of an ordered actor pair. It uses the same six-dimensional model as the routing checks.

For a changed endpoint j silent to its initial x, `silentClass` proves both hits and the commuting relation. A probe w hitting d = x + j exists by `legalProbe`. Its observed change s = w + U(w) is one of the actors, and `recover` gives the entire action by issuing s followed by d + s. `silentAgreement` proves this single further response suffices to test equality of two candidate actions. `orderOnly` shows the exact residual ambiguity. Two actor lists realizing that same function coincide up to reversal, and the two orders are distinct. No number of profile queries of the composite function can resolve that ambiguity.

For an endpoint hitting its initial point, `hitClass` proves that the composite issues an actor h silent to x and then d. `hitConverse` verifies every such h fits this observation. `hitUnique` proves the residual actor is uniquely determined by the entire function. `strip` shows that undoing the last known turn on a reply leaves a test of h returning either zero change or h itself. The proofs assume an actual query interface for the composite. They do not create an issuer, provide an unqueried second reply, or certify the origin of the actor inputs.
