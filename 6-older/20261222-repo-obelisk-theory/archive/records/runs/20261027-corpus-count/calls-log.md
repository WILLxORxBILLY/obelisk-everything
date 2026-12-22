# Tool call log (tracker #81)

source_version: founding-source-1.4a74854da765 (every Founding Reader response carried this value)
fetch date: 2026-10-27; worktree HEAD at fetch 4cb016f (predictions.md committed there, sha256 b10fe6bb...)
order: as frozen in predictions.md §1.5 (catalogue, debates, document first pages, connections)
cap: 400 Founding Reader calls; used 188; no stop rule fired (0 of 136 documents failed to fetch)

| # | phase | tool | calls | note |
|---|---|---|---|---|
| 0 | setup | ToolSearch | 1 | loaded the four tools; no data |
| 1 | catalogue | get_founding_source (no reference) | 1 | 4 + 85 + 44 + 3 = 136 documents |
| 2 | debates | get_founding_debate (no id) | 1 | 15 debates with document lists |
| 3 | debates | get_founding_debate (each id) | 15 | provisions and documents per debate; passages not stored |
| 4 | documents | get_founding_source (document id, offset 0) | 136 | first page of every document, catalogue order: foundational (4), federalist-1..85, brutus-1..16, federal-farmer-1..18, cato-1..7, george-mason-objections, luther-martin-genuine-information, pennsylvania-minority, boston-black-petition-1788, pas-memorial-1790, rush-address-slave-keeping-1773 |
| 5 | provisions | get_founding_connections (Constitution section, type addresses-provision, limit 25) | 25 | Art I s1-s10 (s8 two pages), Art II s1-s4, Art III s1-s3, Art IV s1-s4, Art V, VI, VII |
| 6 | provisions | get_founding_connections ("Constitution Preamble") | 1 | refused: invalid_reference |
| 7 | provisions | get_founding_connections (unit_id const-preamble) | 1 | 1 connection |
| 8 | reconciliation | get_founding_connections (constitution-1787 whole document, addresses-provision) | 8 | one probe (limit 1) and seven pages of 25: 174 connections = 151 anchored to provisions (all found in rows 5-7, unit sets identical) + 23 to the document as a whole |
| | total Founding Reader calls | | 188 | |

Document-side pulls (predictions.md §1.2 fallback): not needed. The whole-document listing accounts for every
addresses-provision connection; none was missing from the section pulls.

Large responses were saved by the harness to the session's tool-results folder and parsed with Python; smaller
ones were transcribed by the owner (document id, anchored unit ids, omitted unit ids only). Check of the
transcription: for the 114 essays that appear as the "from" side of a machine-parsed connection, the published
date and attribution in corpus-metadata.json match the tool's own fields exactly (0 mismatches). The 15 debate
listings match the documents' own appears_in_debates fields exactly (0 mismatches).

tracker #81
