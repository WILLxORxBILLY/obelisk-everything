# Retrieval frontmatter and the ex ante ontology

Topical question recorded 2026-08-28. Source: archived decision
[line 167](../../../../../os/archived/history/DECISIONS-2026-08.md).

The question remains parked. This record preserves what was known and what
was merely proposed; it does not select fields or authorize an implementation.

## Epistemic accounting

- VERIFIED — intake writes canonical JSON frontmatter for projections. At the
  source date its relevant contents included `document_id`, authors (then
  unknown), `canonical_url`, governance hashes, rights, and exposure. The
  current serializer is
  [`projection_frontmatter`](../../../../../product/canonicle/source_capture/substack.py).
- VERIFIED — topic, entity, and stance retrieval fields did not exist at the
  source date. They were distinct from the provenance and governance
  frontmatter already present.
- CONJECTURE — the per-writer ex ante ontology is candidate content for those
  retrieval fields. Candidate does not mean selected schema.
- REPORTED — the founder parked the question verbatim: "let me think on this
  i'm tired right now."

No conclusion here promotes the conjectured fields into current architecture.
