# Obelisk research register · 20 December 2026

Open [the local reader](index.html). The **Review shortlist** tab selects 57 records in [16 topics](Guide.md). **Selected** opens the 151-entry [reading edition](Results.md). Search covers the 10,225 records. Use a collection filter to disambiguate reused IDs.

| Read | Contents |
|---|---|
| [Priority review](Priority.md) and [historical tags](Candidates.md) | Prior searches, downgraded novelty claims and conditional results |
| [Origins](Origins.md) and [guide](Heritage.md) | Early models, critiques, conjectures, observation and closure |
| [Third](Third.md) | All 139 entries from the v3 index, its limits and three audit excerpts |
| [Acquisition](Acquisition.md) | The threshold, the finite comparison and an independent calculation |
| [Return](Return.md) | Seven, nine and eleven in the 28-operator problem |
| [Blueprint](Blueprint.md) | 273 labeled statements from the six blueprint chapters |
| [Evidence](Evidence.md) and [coverage](Coverage.md) | Search scope, what was checked and what remains uncertain |
| [Register](register.csv) and [source manifest](sources.csv) | Records, source locations, line or page counts and hashes |

This is a private local research aid. Some entries describe overlapping work. Others are background, counterexamples or open questions. Local transcripts can contain personal information. The HTML embeds the statements and excerpts. Following source links requires the original paths and, for some, the mounted Mini-Dump backup.

The current snapshot has 1,119 cited paths, 1,010 file hashes and 109 session counts. The last pass added 1,279 records. To reproduce its extraction from the same inputs use `python3 -B heritage.py`. To regenerate the guide, reader and historical editions from the retained tables use `python3 -B overview.py`, `python3 -B reader.py` and `python3 -B editions.py`. Run `python3 -B verify.py`, `python3 -B final_check.py` and `node verify.cjs` for the provenance and display checks. A successful check covers the index and its locations. Proof checks are identified separately in the linked notes.
