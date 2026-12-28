# Using the backend

Run from this directory with Python 3.10 or newer. No external Python packages or server are required. All commands write JSON to standard output. Python callers can import the same functions from `backend.py`.

## Source text

```sh
python3 backend.py axioms
python3 backend.py sources
python3 backend.py exchanges
python3 backend.py show P4
python3 backend.py show invariant.4
```

The [version 2 response](data/basis.json) from `axioms` separates proof systems, additional inputs and locked invariants. `universalBasis: null` means unverified. Treat it as unknown, distinct from an empty list of assumptions. `sources` returns the earlier flat list. [Source entries](data/axioms.json) contain a verbatim `quote`, a repository-relative `anchor`, inclusive lines, a Git revision and a pinned `url`. The `role` field summarizes scope. The `invariant.N` keys index the four numbered items in the locked file. The other IDs follow [the theory's notation](AXIOMS.md). Each theorem's `axioms` field continues to report Lean dependencies.

`exchanges` enumerates the four truth tables in input order false, true. Reversing the input, input and output together, or only the output computes the two exchanges and their composition. See the [assumptions and proof](EVIDENCE.md). This command requires no signed records.

## Pairing experiment and signed actions

```sh
python3 backend.py polarity
python3 backend.py words
```

The `polarity()` response is also stored in [polarity.json](data/polarity.json). `names` is the index order for rows and columns, with no preference attached. `mate`, `onIs` and `onBoth` act directly on names. `reflection[x][y]` fixes the pair of the row and exchanges the opposite pair. For the braid return the reflected column name together with the original row name.

An entry of `words` is the existing `Word` triple of Boolean flags, in the order $s,i,j$. Read it as $N^sX^iZ^j$, applying $Z$ first. The product table returns the zero-based index of each product. For a row $u$ and column $v$, apply $v$ then $u$.

- `matchingSymmetries[word][name]` gives the resulting name for the action on the matching. The original exchanges have word indices for $Z$ and $XZX$.
- `records` lists the eight possible pairs of visible name and retained name. `liftedAction[word][record]` returns the new pair. Here $X$ and $Z$ project directly to the original exchanges. For example, on `["is","is"]` the word $XZ$ gives `["isNot","is"]`, and $ZX$ gives `["isNot","isNot"]`.
- `words()` supplies the Boolean encoding used to enumerate the matching symmetries. `flags` are indexed by which pair and which member within it. For the separate ordered-edge model the bits indicate loser first and loser marked.

The two actions implement the same multiplication. Their generator interpretations differ. The record states do not impose a field, a metric or a probability law.

## Query a proof or corollary

```sh
python3 backend.py summary
python3 backend.py show C25
python3 backend.py show ObeliskV6.Bridges.DistinctionGroup.exchange_matches
python3 backend.py show ObeliskV6.Analysis.Memory.IntrinsicBoundaryMemory.split_additivity
python3 backend.py uses ObeliskV6.Forms.HarmonicQuadruple.Word.mul
```

`lookup(id)` accepts a corollary number, a live guarded name or an archived theorem name. `uses(id)` returns other live theorem names reaching that exact symbol through statement or body references. Local evidence paths in the inventory are relative to the v6 checkout at the revision in `data/summary.json`. Source line numbers can start at the declaration's documentation comment.

| Field | Meaning |
|---|---|
| `kind`, `id`, `source`, `wall` | A live declaration's kind, Lean name and anchors. The wall link applies to theorem records. |
| `statement`, `binders` | Guarded statement and compiled outer parameters in order. Types are pretty-printed. The original statement is authoritative for binder context. |
| `occursUnderLambda` | Syntactic occurrence under the matching proof lambda, including later domains. A null indicates no matching lambda was exposed. |
| `typeDeps`, `bodyDeps` | Nearest guarded project names in the type and proof or definition body, respectively. The sets may overlap. Unlisted imported library internals are outside this graph. |
| `axioms`, `external` | Lean's axiom dependencies and the project's named external hypotheses in the statement. These have different meanings. A dependency can be discharged in a later proof. |
| `reaches` | Selected exact symbols reached transitively. The dictionary of roots appears in the summary. An empty list does not establish a mathematical independence theorem. |
| `replay` | When present, contains zero-based indices of deleted premises, the checked type and axiom list. An empty deletion list records the protected dependent-type control. |
| `typeRepresentative`, `sameTypeFewerAxioms` | Representative of the compiled-expression equality group and matches in that group using a strict subset of Lean axioms. No claim of complete semantic equivalence search. |

The archive is limited to guarded theorem records. The theory crosswalk keeps unmatched backticked strings, including expressions and abbreviations, in `unresolved`. A citation in prose creates no dependency edge.

## Optional bounded cell model

```sh
python3 backend.py table < example.json
```

`solve(obj)` accepts distinct string `labels` and either a square Boolean matrix `cells` or a square matrix `pick` of winning labels. Input listing order is used only for indexing. A complete table includes the apex label. If both matrices are given they must agree. Responses give the inferred order, the two endpoints, the two tables and the field of every position. This adapter assumes a finite full bounded domain. Partial observations and extra sites beyond the cutoff are not valid inputs. A rejected table reports the failed condition and witness indices where applicable.

## Verification

```sh
python3 -B test_backend.py
./check.sh --proofs-only
./check.sh
```

The last two commands require Lean 4.36.0 and a built v6 checkout. The default paths are `../../obelisk-v6` and `../one-law`. Set `OBELISK_REPO` and `OBELISK_FRONT` to override them. The ZIP includes the six imported standalone front-end Lean files. The full inventory run checks the project's recorded build revision, the locked digest, and consistency of both walls before reading the compiled environment. It regenerates the inventory files in `data` and uses a temporary directory for compiled intermediates. Run `python3 backend.py polarity > data/polarity.json` to regenerate the action table. Use the same source revision to reproduce the counts. All results in the package are standalone and have not been added to v6's guarded wall.
