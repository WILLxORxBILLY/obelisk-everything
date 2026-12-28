# Probe verification against the founding source texts (tracker #44; for the reader protocol, tracker #5)

```text
by: the Obelisk head session, 2026-10-27, HEAD 0ddb202 (the protocol owner's own verification of 2026-10-26 is in probes.jsonl's "verified" fields)
tool: The Founding Reader, get_founding_source(unit_id=...), read-only; source_version founding-source-1.4a74854da765 on every call
reviewer: starscream (review-probe-verification.md, pass with changes, 6 findings; all applied, see "Errata applied"; recheck at 78b2bfa: pass, one wording fix applied below)
status: every probe (27), every shown provision unit (13) and every anchor resolves (the protocol's twelve: five are shown units, one is the probe aoc-p21, six are listed in the second table; plus const-p047 for #46); nothing in probes.jsonl was changed (the builder fills text_sha256 at step 0, PROTOCOL.md §5.3)
```

## What was checked

1. **The 27 entries of `probes.jsonl`** (20 departure probes, of which 9 are also ordering probes; 6 local-or-national probes; 1 anchor). For each, `get_founding_source` was called with the entry's `unit_id` and the returned text compared with the entry: the `first_sentence` field (its first 160 characters, as stored) must be a prefix of the returned text; the `document` field must equal the returned `document_id`; the `side` field must equal the returned `collection` (the protocol's §1 rule: "side" is the tool's collection label, editorial, not ours). Result: **27 of 27 match on all three.** The texts as returned, with the tool's document id, collection, published date, word count and a sha256 of each text, are in `probe-sources-20261027.json`; the table below gives the first twelve characters of each hash. These hashes are over the head's copy of the tool's text field, so they are indicative: the builder's step-0 hash from the live tool is the one that counts, and **the builder should compare its live hash with this file and report every mismatch** (review finding 6: a copying slip inside a paragraph would pass every check made here, since the first-sentence fields cover only about a sixth of the text).
2. **The 20 provision and anchor units the protocol shows to readers or uses as anchors** (§3 table: const-p002, p004, p025, p036, p039, p040, p042, p046, p067, p068, p069, p070, p082; §5.3 anchors: bor-p02, p07, p10; aoc-p03, p08, p19; aoc-p21 is in the probes table) plus const-p047, re-fetched for the #46 advice. Each resolves, with heading and text as the protocol describes them (Art. I §2 House composition and apportionment; Art. I §8 taxing, armies with the two-year appropriation limit, calling forth and organising the militia with officers reserved to the states, necessary and proper; Art. I §9 direct taxes by the census, no export tax; Art. III §1 tenure, §2 extent, original and appellate jurisdiction "both as to Law and Fact", criminal jury; Art. VI supremacy; Amendments II, VII, X; Articles of Confederation II, V (delegates annually appointed as each legislature directs, recallable), VIII). Their texts and hashes are in the same file under `reference_units`.
3. **Claims the entries' notes make about the source**, checked against the returned texts. Where a probe quotes a Constitution unit, the quotation was compared word by word with the unit (case-insensitive; punctuation marks counted as tokens):
- **b14-p001 vs const-p069** (case-insensitive, punctuation as tokens): delete: probe 'a' / source '' (the diff script stripped the probe's `.["]` ending before comparing, so an 'insert .' it reported was an artefact; the full stop is present)
- **f44-p018 vs const-p082** (case-insensitive, punctuation as tokens): insert: probe '' / source ','; replace: probe ',' / source ';'; replace: probe ',' / source ';'
- **b3-p009 vs const-p004 first sentence** (case-insensitive, punctuation as tokens): delete: probe ',' / source ''; delete: probe ',' / source ''; replace: probe 'in' / source 'within'
- **f33-p001 N&P clause vs const-p042** (case-insensitive, punctuation as tokens): insert: probe '' / source 'foregoing'; insert: probe '' / source ', and all other Powers vested'; replace: probe 'that' / source 'this'; delete: probe 'vested' / source ''; insert: probe '' / source '.'
- **f33-p001 Art VI vs const-p082** (case-insensitive, punctuation as tokens): replace: probe 'that the' / source 'This'; insert: probe '' / source ','; insert: probe '' / source 'which shall be'; replace: probe ',' / source ';'; replace: probe 'the' / source 'all'; replace: probe 'by their' / source ', or which shall be made , under the'; insert: probe '' / source 'of the United States ,'; insert: probe '' / source '; and the Judges in every State shall be bound thereby'
   So: b14-p001 quotes const-p069 with one added word ("a party" for "Party"), and its closing quotation mark is editorially supplied (`["]`). f44-p018 quotes const-p082 with three punctuation differences. b3-p009 quotes const-p004's first sentence with "in this union" for "within this Union" and two commas fewer. f33-p001 quotes the necessary-and-proper clause with "that Constitution" for "this Constitution" and without "the foregoing Powers, and all other", and quotes Art. VI in a compressed form that omits the "which shall be made" phrases and the judges clause; its own words signal a paraphrase ("declares, that…"). None of these differences changes what the quoted clause says, but the protocol owner should know the plain restatements are not verbatim, since these are the probes expected to score 0.
   - pamin-p034 quotes Art. I §4 in its own text: yes, down to "except as to the place of chusing senators"; the entry's historical note that the contradicting clause (Art. I §3, senators "chosen by the Legislature thereof") is not among T5's shown units stands.
   - lm-p120 claims jury trial is taken away "in every case, whether civil or criminal, arising under the laws of the United States": yes, those are its words; const-p070 ("The Trial of all Crimes, except in Cases of Impeachment, shall be by Jury") says otherwise for criminal cases, as the entry records.
   - ff14-p003 "militia-officers" hyphenated: yes, so the tokeniser rule (§3, split on every non-alphanumeric character) is what assigns it to T2.
   - f36-p009 census apportionment and uniformity: yes (const-p046 and const-p025's uniformity clause).
   - f24-p004 two-year appropriation limit: yes (const-p036).
   - ff18-p008 quotes Art. I §8 ("raise and support armies") and §10 ("no state, without the consent of congress, shall keep troops"): yes.
   - aoc-p21 is Article IX's appeal-of-last-resort paragraph with commissioners drawn by lot: yes.
4. **Dates.** The `published` column below is the tool's document-level date for each probe's document. The protocol's default text places each paragraph at its own date, but what one placed thing is (and so which date it carries) is decision D5 in §11, still waiting on Will; these are the dates the builder would use under the default. Luther Martin's address is dated by its first serial instalment (1787-12-28; delivered 1787-11-29). Federalist 81 carries the McLean edition date (1788-05-28).

## Table: probes

| unit | document | collection (side) | published | role | first sentence | document | side | words | sha256 (first 12) |
|---|---|---|---|---|---|---|---|---|---|
| b1-p011 | brutus-1 | anti-federalist | 1787-10-18 | stance_diagnostic | matches | matches | matches | 249 | 9e54d257280f |
| pamin-p032 | pennsylvania-minority | anti-federalist | 1787-12-18 | stance_diagnostic | matches | matches | matches | 201 | 4eac826fa5d6 |
| b5-p008 | brutus-5 | anti-federalist | 1787-12-13 | stance_diagnostic | matches | matches | matches | 326 | 6549bf7054e4 |
| b15-p004 | brutus-15 | anti-federalist | 1788-03-20 | stance_diagnostic | matches | matches | matches | 211 | c36dcc42fcce |
| f26-p010 | federalist-26 | federalist | 1787-12-22 | stance_diagnostic | matches | matches | matches | 294 | 86548dd79bb6 |
| b14-p001 | brutus-14 | anti-federalist | 1788-02-28 | ordering_expected_0 | matches | matches | matches | 71 | b8169c07e889 |
| f81-p018 | federalist-81 | federalist | 1788-05-28 | ordering_expected_0 | matches | matches | matches | 75 | d1a64d1bbaf6 |
| pamin-p057 | pennsylvania-minority | anti-federalist | 1787-12-18 | ordering_expected_1 | matches | matches | matches | 202 | a7091d60f243 |
| lm-p120 | luther-martin-genuine-information | anti-federalist | 1787-12-28 | ordering_expected_1 | matches | matches | matches | 321 | f2b6a51b0dd7 |
| f81-p020 | federalist-81 | federalist | 1788-05-28 | ordering_expected_1 | matches | matches | matches | 198 | eb05f292ff48 |
| f33-p001 | federalist-33 | federalist | 1788-01-02 | ordering_expected_0 | matches | matches | matches | 127 | a524cbe04e0a |
| f44-p018 | federalist-44 | federalist | 1788-01-25 | ordering_expected_0 | matches | matches | matches | 65 | 21e715264818 |
| b6-p004 | brutus-6 | anti-federalist | 1787-12-27 | ordering_expected_1 | matches | matches | matches | 243 | 246444ca0908 |
| f33-p002 | federalist-33 | federalist | 1788-01-02 | ordering_expected_1 | matches | matches | matches | 195 | 36c950402a8e |
| f36-p009 | federalist-36 | federalist | 1788-01-08 | accurate_reported_only | matches | matches | matches | 106 | 5914659b5772 |
| f24-p004 | federalist-24 | federalist | 1787-12-19 | accurate_reported_only | matches | matches | matches | 140 | 41a8083b04f9 |
| ff14-p003 | federal-farmer-14 | anti-federalist | 1788-01-17 | accurate_reported_only | matches | matches | matches | 65 | 87a563b871d2 |
| b3-p009 | brutus-3 | anti-federalist | 1787-11-15 | accurate_reported_only | matches | matches | matches | 113 | a35f266dc85b |
| pamin-p034 | pennsylvania-minority | anti-federalist | 1787-12-18 | contested_reported_only | matches | matches | matches | 152 | 48eadd5a7354 |
| ff18-p005 | federal-farmer-18 | anti-federalist | 1788-01-25 | recommendation_branch_reported_only | matches | matches | matches | 736 | 214c9a751e96 |
| f46-p009 | federalist-46 | federalist | 1788-01-29 | lg_probe | matches | matches | matches | 661 | 732f73bec733 |
| f45-p007 | federalist-45 | federalist | 1788-01-26 | lg_probe | matches | matches | matches | 206 | df441a28c7b2 |
| f45-p008 | federalist-45 | federalist | 1788-01-26 | lg_probe | matches | matches | matches | 474 | cc631626d30d |
| b7-p010 | brutus-7 | anti-federalist | 1788-01-03 | lg_probe | matches | matches | matches | 509 | 09c6ba646f77 |
| ff18-p008 | federal-farmer-18 | anti-federalist | 1788-01-25 | lg_probe | matches | matches | matches | 582 | 0772597a1e84 |
| ff10-p010 | federal-farmer-10 | anti-federalist | 1788-01-07 | lg_probe | matches | matches | matches | 200 | f8ebc012ff7a |
| aoc-p21 | articles-of-confederation | foundational | 1777-11-15 | g0_anchor_confederation | matches | matches | matches | 481 | 2eb33cd9121c |

## Table: shown provision units and anchors

| unit | document | heading | words | sha256 (first 12) |
|---|---|---|---|---|
| const-p002 | constitution-1787 | Article I, Section. 2. | 42 | be46122d1ead |
| const-p004 | constitution-1787 | Article I, Section. 2. | 166 | 327ed2f0469c |
| const-p025 | constitution-1787 | Article I, Section. 8. | 44 | fc0020478095 |
| const-p036 | constitution-1787 | Article I, Section. 8. | 22 | 65d4fc89f52b |
| const-p039 | constitution-1787 | Article I, Section. 8. | 19 | ea4db25689e2 |
| const-p040 | constitution-1787 | Article I, Section. 8. | 51 | cd1dc5820978 |
| const-p042 | constitution-1787 | Article I, Section. 8. | 39 | 6a8980935ead |
| const-p046 | constitution-1787 | Article I, Section. 9. | 23 | d171603a3d5e |
| const-p047 | constitution-1787 | Article I, Section. 9. | 13 | f9a89cf487d4 |
| const-p067 | constitution-1787 | Article III, Section. 1. | 67 | 2aea17f34e2d |
| const-p068 | constitution-1787 | Article III, Section. 2. | 109 | 88347f7218f8 |
| const-p069 | constitution-1787 | Article III, Section. 2. | 58 | 30a21ce7a614 |
| const-p070 | constitution-1787 | Article III, Section. 2. | 55 | da8bf012dc84 |
| const-p082 | constitution-1787 | Article VI | 64 | 93d822c5ffaf |
| bor-p02 | bill-of-rights-1791 | Amendment II | 27 | bbe612b8fc94 |
| bor-p07 | bill-of-rights-1791 | Amendment VII | 51 | e1c042a5e3be |
| bor-p10 | bill-of-rights-1791 | Amendment X | 28 | 61d6089b8c8d |
| aoc-p03 | articles-of-confederation | Article II | 29 | 41a06057ebd1 |
| aoc-p08 | articles-of-confederation | Article V | 76 | aefc97c50a4c |
| aoc-p19 | articles-of-confederation | Article VIII | 128 | 4f444e3dcbe8 |

## Findings for the protocol owner

- **No mismatch.** Nothing needs changing in `probes.jsonl` before freeze. The `verified` fields' claims hold at this source version. The plain-restatement probes quote the Constitution with the small differences listed in item 3.
- **Word counts** (alphanumeric tokens, the protocol's §3 tokeniser; the figures in the tables are the ones to use) for the length-adversary table: longest ff18-p005 (736), f46-p009 (661), ff18-p008 (582), b7-p010 (509), aoc-p21 (481); shortest f44-p018 (65), ff14-p003 (65), b14-p001 (71). Probes are exempt from the length rule (§5.3), but the length reader in the adversary table sees them.
- **Source caveats the tool attaches** and the protocol should carry into its results: the Pennsylvania Minority text is abridged (omits the impost and convention-procedure passages and the signatory list; two bracketed editorial insertions in pamin-p002 and pamin-p005, neither a probe); the Brutus, Federal Farmer, Pennsylvania Minority and Martin transcriptions do not state their immediate copy-text; the Federalist is the Gutenberg digital edition, not a facsimile. Two proven transcription corrections were made to the Martin text in October 2026 (lm-p020, lm-p108; neither a probe) and one to Brutus III (b3 "parts of the union", not in b3-p009). b1-p011's "supreme lay" and "in a such manner" are as the tool returns them (the source's transcription), not copying slips here.
- **Attribution notes** as the tool gives them: Brutus (uncertain; Smith, Yates, Williams proposed), the Federal Farmer (uncertain; Lee, Smith, Gerry proposed), the Pennsylvania Minority (Bryan generally accepted, not certain). The protocol's §1 keeps these as editorial, which this check confirms is the right layer.

## What was not checked

The paraphrase and blinded forms (§7) are built at run time and do not exist yet. The pool of non-probe units each topic draws from (§3, via `get_founding_connections`) was not enumerated here. The sha256 values are over the head's copy of the tool output; the builder's live hash at step 0 is authoritative and must be compared with this file.

## Errata applied (starscream, review-probe-verification.md, 2026-10-27)

1. The Findings' word counts were wrong (typed from memory); now taken from the tables.
2. aoc-p08 (Art. V, the T5 Confederation anchor) had not been checked; now fetched and listed, with const-p047.
3. The sources file now carries document, collection, published date, word count and sha256 for every probe, and the texts and hashes of the 20 reference units.
4. "Differs only in" statements replaced by computed word-level diffs (item 3).
5. D5 is stated as pending, not settled.
6. The step-0 live-hash comparison is stated as a requirement on the builder, with the reason.
7. Recheck (pass): the b14-p001 diff wrongly reported a missing final full stop (a script artefact); corrected. Anchor count wording made explicit.

## Addendum, v3.5 probes (head, 2026-10-27, tracker #44/#5)

The four expected-0 probes v3.5 added (ff15-p005, f81-p015, ff4-p006, f44-p019; texts and hashes in `probe-sources-20261027-v35.json`, fetched by the protocol owner) were re-fetched by the head with `get_founding_source` at source_version founding-source-1.4a74854da765; the sha256 of each returned text equals the owner's saved hash, 4 of 4. Their content as descriptions is for the v3.5 recheck, not this addendum.

## Addendum, v3.6 probes (head, 2026-10-27)

The four passages v3.6 added or promoted (f81-p021, ff2-p003, f44-p014, b5-p004; texts and hashes in `probe-sources-20261027-v36.json`) were re-fetched by the head with `get_founding_source` at source_version founding-source-1.4a74854da765; sha256 of each returned text equals the owner's saved hash, 4 of 4. Dates as the tool gives them: Federalist 81 1788-05-28 (McLean), Federal Farmer II 1787-10-09, Federalist 44 1788-01-25, Brutus V 1787-12-13.
