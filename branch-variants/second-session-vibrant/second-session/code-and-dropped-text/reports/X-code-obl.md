# X-code-obl · The .obl language

70 claims, all exact. Brackets are claim ids. All code is AI-written.

## What this code is and its dates

One Rust program, `obelisk-lang`, in `fundamental-9d56c052/rust/src` (about 11,600 lines). It is the only `.obl` parser in the collection [001]. Around it: four Lean files, five examples, saved receipts, and about 430 `.obl` files that study scripts wrote and ran through it.

The archive is the session of 20 December 2026 [040]. The Lean log matches a copy dated 19 December. The Rust files carry no date; the 20 December studies pin their hashes, and they match.

Two dossier zips dated 21 December hold designs and stand-alone Python checkers.

## What it takes in and gives out

In: a text file. It must open with `model Name { ... }` holding `port`, `case`, `compare` [006]. Then a flat list of `name = expression` lines and `prove` / `refute` lines [007]. No loops, no functions.

Out: a JSON receipt with every named value, one result per prove/refute line, an `all_satisfied` flag and a hash of the source [003]. A wrong expectation makes the run fail [004][005].

Entry points: `main.rs:14`, `lib.rs:27` `compile_and_run`, `engine.rs:3495` `execute_program`. Other commands: `check`, `certify`, `emit`, `dict`, `force`.

A complete program, `obl-unified/Four.obl` [008][009]:

```
model Four { case [ff, ft, tf, tt] }
read a = [0,0,1,1]
read b = [0,1,0,1]
read difference = other(a,b)
read joint = change(a,b)
prove force(difference,1,joint,0)
refute covers(difference,joint)
prove covers([difference,a],joint)
```

## General or fixed

General, for finite tables. A file supplies its own cases and bit columns; nothing is preset. `covers`, `force`, `derive`, `compile` work on any aligned columns. Limit: 64 ports [030].

Two words are narrower than described. `decide` runs a machine on test strings listed in the file [032]. `perp_inf` checks listed pairs. Neither covers all lengths.

The surrounding Python studies are fixed scenarios [054].

## The six steps and four questions in the code

| Item | Where | Note |
|---|---|---|
| 1 Admissible | `model { case [...] }`; `parse_model` parser.rs:427, `check_program` checker.rs:47 | Written by hand in the file. |
| 2 What survives | `read` lines; the first argument of `covers` / `force` | A named column or list of columns. |
| 3 Find a collision | `eval_covers` dictionary.rs:1045 [022] | All pairs, first hit wins. |
| 4 Disagree on something required | same line: same record, different target [022] | Steps 3 and 4 are one test. |
| 5 Least extra distinction | `supplement_labels` in the collision [023] | A count only. No probe is built. The repair is written by hand as a second `covers` line [009]. |
| 6 Repeat after composition | not in this code | Lines run once, in order [029]. `compile` refines a partition under listed transforms [027]; that is the nearest thing. |
| What is forced? | `eval_force` dictionary.rs:1020 [024][025] | Four values, per record value. |
| What is supplied? | not computed | The model block and literal columns are the supplied part. |
| What is the minimum repair? | partly: the label count [023]; `eval_shared_build` dictionary.rs:1299 for fewest AND gates [028] | Minimum is stated as "prove at k, refute at k−1". |
| Next irreducible reduction? | not in this code | Prose only, in a copied `CANON.md` [062]. |

## Other machinery

- **Algebra words.** `turn`, `braid`, `produce`, `compose`, `witness`, `word`, `enact`: exact arithmetic on ports, lines and signed words.
- **Cost.** `change`, `branch`, `compose` cost 1; all else 0 [019].
- **Certificates.** `certify` writes a Lean file and runs Lean on it [035].
- **Circuits.** `emit` writes quantum and logic circuit files [037].
- **Memory.** In `house-29203/network/sovereign`, an owner's memory is its growing `.obl` text; each observation appends one `change` line [050][051].
- **Choice.** `obl-settlement-20261220/runtime/exchange.py` is a separate Python model of what may happen and which is chosen [052][053].
- **Lean.** `Recovery.lean` is the 19-line theorem behind `covers` [063].

## Versions

- **D7 grammar** (author register): `input | other | change`, plus external `recover` [010][011]. Text only.
- **32 words**: the Rust enum [015]; package version 0.1.0 [039]. One copy in the collection.
- **31 words** (21 December): the 32 minus `model` [065]. A plan [066].
- The repo guide itself calls the 32 words "a particular implementation" [042]. The register README says the dictionary items came from a Codex export, not the author [014].

## Could it run

Not from this collection. The crate needs `obelisk-core` from `obelisk-v8`, which is not here [043]. Scripts point at folders on the original Mac [044]. The binary every study calls is absent [045][046]. Seven Rust tests exist [047]; saved receipts show earlier runs.

## What its own text says the algorithm is

The README says it anchors `.obl` "directly on the closed 32-word computationally deterministic semantic dictionary" [056]. The in-repo audit says: "The 32-word compiler is an executable candidate surface" [057], and that the full mission "still needs an inhabited execution law, a specified selector and a canonical trace" [058].

## Conflicts

1. **`recover` and `input` are not in the built language.** The parser rejects `recover` as a retired word [017]. There is no `input` word; leaves are `bit` and `read` [016]. The account merges the D7 grammar (specified) with the 32 words (built). `covers` and `force` do recover's job.
2. **No loop.** Nothing runs the six steps in a cycle [029].
3. **"Minimum probe that repairs it"** is a sentence from the Core README [064]. Core's source is not in this scope. The Rust gives a label count, not a probe [023].
4. **The register README says each item holds Lean and tests.** All 29 status files list none [013].
5. **Five statuses against four.** F16 asks for "unknown" [061]; the code has four values [025].
6. **`decide`** is described as "across all lengths" [033]; it checks listed tests [032].
7. **Classical.choice.** The README says zero; a generated proof uses it [036].
8. **Hardware.** Example 04's rule file is comments only [038]; the audit agrees [059].
9. **Witness order.** Two Obelisk programs return different collision pairs for one table [060].
10. **Determinism check** compares two runs in one process, values only [034].
11. **A second ".obl".** One dossier uses the name for another notation [069], with no parser [070].

## What I did not read

The conversation folder. Dossier prose beyond the harness chapter. `codegen.rs`, `lean_cert.rs` and the algebra words in `engine.rs` beyond entry points. Lean proofs line by line. The large generated `.obl` and Lean files. `participation-trace`, `shared-probe`, reader scripts, databases. I ran nothing.
