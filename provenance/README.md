# Provenance of consolidated checkout
Initial snapshot of nine repo heads at approximately 2026-12-28 15:09 UTC. [Forward refresh at 15:21 UTC](REFRESH-20261228-1521.md) gives subsequent pins and changes; BRANCH-PINS.json is now current. The original main and eight Claude branches are direct parents of the initial consolidation commit; no ref was moved or deleted. This is a curated union of source trees, not a claim that all premises or proofs have been reconciled.

| Branch | Commit | Treatment |
|---|---|---|
| claude/charming-lamport-jwhw0a | [d5db814c3fba](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d5db814c3fba7244e09a0b856e2c6ce5ab3b1da7) | Exact beal subtree and conversation synthesis |
| claude/great-clarke-ndze9b | [0b49eb63260b](https://github.com/WILLxORxBILLY/obelisk-everything/tree/0b49eb63260b413613f7b46c55c70ae35fd457d9) | Organized topic layout, exact shared subtree objects |
| claude/modest-ramanujan-xt1cwm | [7fa98f201c8f](https://github.com/WILLxORxBILLY/obelisk-everything/tree/7fa98f201c8fe41fe4245416cbfb798d4783885b) | Exact deep-pass primary audit lane |
| claude/obelisk-algorithm-walkthrough | [86a34974a5cd](https://github.com/WILLxORxBILLY/obelisk-everything/tree/86a34974a5cddb3441fa18ebd03d2399a2d624b8) | Exact algorithm subtree, merged conversation directory, shared older deep-pass variant |
| claude/obelisk-framework-walkthrough | [b72d15c88678](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b72d15c886786aa9f856e1f567b777aa6c9d44a8) | Exact framework tree except one explicitly added Turok file |
| claude/obl-language-walkthrough | [6598762c628c](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6598762c628c6bd8f236426c5037494fb8a458ba) | Exact .obl walkthrough subtree |
| claude/turok-files | [de71ca825027](https://github.com/WILLxORxBILLY/obelisk-everything/tree/de71ca825027c68ec1de9d87dbfd086c998cdf89) | One new nonconflicting .obl file overlay; prior work already in framework |
| claude/vibrant-mccarthy-nh87j8 | [a05821e6f8f8](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a05821e6f8f8ae3a91f13b50fdab879ec0693452) | Exact separate second-session deep-pass subtree |
| main | [243185caaf5a](https://github.com/WILLxORxBILLY/obelisk-everything/tree/243185caaf5a09a96cb0eba3c5782907bdcf5c40) | Original flat archive; retained as parent, accessible by original paths |

The organized collection uses the relocation table at [inventory-20261222/where-things-moved.csv](../inventory-20261222/where-things-moved.csv). A historical link using an original flat path can be resolved against the pinned main commit with `git show 243185caaf5a09a96cb0eba3c5782907bdcf5c40:path/to/file`; substitute a path from the source. No need to modify archived documents just to repair their file links.

Deep-pass branches diverged. The modest branch's premise ledger and v88 note are the primary audit lane; the older shared copy is `branch-variants/algorithm-framework-language-shared/`. Vibrant's second-session program review is `branch-variants/second-session-vibrant/` with its own tools and reader brief. Do not merge prose by date or pick a winning premise automatically. The one Turok addition is `framework-20261223/checks/turok/obl/Why_1_Parts.obl` Git blob 55c07e2a7fdd093e34539aa2c833739c445d2590. Its exact bytes were added without running or altering the source. All original branch tips remain inspectable.

Other custody:
- [Research session archive](https://github.com/WILLxORxBILLY/obelisk-research-20261220/tree/9eed5b7df6c1671d54a2aa519ee54ca25883cee5).
- [Original recording mirror, nine recordings](https://github.com/WILLxORxBILLY/obelisk-research-20261220/blob/6173af25ebc6f41b1e102afda6ea5c6789431779/recovery-handoff/original-media/ORIGINAL-MEDIA-MIRROR.md).
- [Observatory context archive](https://github.com/WILLxORxBILLY/obelisk-observatory-context/tree/8ea4f859e64a16667fcc2433e91c791af9d86094), context not authority.
- [Language foundations archive](https://github.com/WILLxORxBILLY/obelisk-obl-foundations/tree/1f8ecf3d1ff15afabab3995205295d5f676c64f0).
- [Dot recovery bank](../recovery-20261228/README.md) gives exact bytes of 133 files and a catalog for older/larger editions; Git tree is not a native account export, not full Drive delivery.

Verification status: direct existing tree object reuse; new payload blob hashes verified by GitHub and recursive tree SHA/size enumeration, not a fresh build of every study. Historical claims, missing artifacts and native gaps stay qualified.
