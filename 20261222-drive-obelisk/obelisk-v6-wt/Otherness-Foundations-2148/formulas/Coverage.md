# Mathematical expressions in the indexed messages

The source is the v2, v3, v5 and v6 subset of **public.tsv** through December 12, 2026 at 21:48:29 Chicago time. The last interval starts strictly after 21:00. It is included in v6. Every listed message passed its timestamp, role, character length and SHA-256 checks. The source inventory excludes the compiling family. Unrelated and reference groups are outside this index.

| Workspace | Messages | Excluded wrappers | Other messages without a retained expression | Messages represented | Marked retained | Marked rejected | Other retained | Other rejected | All retained | Simple atoms | Distinct normalized strings |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| v2 | 2,219 | 205 | 1,779 | 235 | 1,753 | 82 | 65 | 450 | 1,818 | 482 | 1,250 |
| v3 | 2,202 | 55 | 1,524 | 623 | 9,381 | 119 | 36 | 842 | 9,417 | 2,381 | 1,933 |
| v5 | 1,939 | 177 | 1,414 | 348 | 2,629 | 102 | 4 | 246 | 2,633 | 575 | 1,598 |
| v6 | 5,275 | 36 | 4,039 | 1,200 | 7,028 | 509 | 11 | 544 | 7,039 | 1,855 | 2,928 |
| all | 11,635 | 473 | 8,756 | 2,406 | 20,791 | 812 | 116 | 2,082 | 20,907 | 5,293 | 7,150 |
| latest | 458 | 0 | 356 | 102 | 739 | 47 | 0 | 78 | 739 | 160 | 498 |

562 of the 587 inventory segments supplied messages. Of those supplying messages, 280 were listed as Zstandard compressed and 26 in the archived directory. The legacy duplicate adds no dialogue. The extractor screened 23,801 candidate spans. It removed fenced material from 51 scanned messages before detection.

**What counts.** Marked expressions use TeX math brackets, parentheses, dollar delimiters or selected equation environments. Other candidates are standalone lines and backtick spans with mathematical relations or symbols. The lexical filter allows a restricted set of math commands, labels and characters. It discards suspected paths, contact details, serialized content, source code and unsupported notation. Whole messages with context wrappers or tool-like text are skipped. File annotations in answers and memory citations are removed. The filter does not infer formulas from prose, extract attachments or treat every code block as mathematics. Unbalanced delimiters, unfamiliar notation, surrounding prose, equations embedded in tables and symbols in code can be missed. Counts of rejected candidates include nonmathematical fragments.

Each row is one occurrence. A simple number, single letter or isolated TeX command can be a marked atom. Repeated and inherited messages retain their separate locators. A distinct spelling need not represent a distinct mathematical object. This index includes hypotheses, counterexamples and corrected claims. A match confers no proof status.

**Locating a row.** Join thread, segment_first and line to the public inventory. Line and local_line count from one in the rollout and the trimmed message respectively. Start and end form a zero-based, half-open Unicode character range in that message. The message digest covers the original trimmed body. The expression digest covers UTF-8 text after removing delimiters, collapsing whitespace and converting a leading ASCII hyphen to a mathematical minus. For notation ending in _escaped, one layer of doubled backslashes is removed. The resulting strings are data and should be read as plain text.

**Replay.** Run python3 -B replay.py from this directory on the original machine. Python 3.9 or later and zstd are required. The script looks beside itself and in the neighboring history directory for the two source inventories. Use --history DIR to select another location and --codex DIR to select the local rollout root. The default run reconstructs both files in memory and compares bytes. Only --write writes formulas.tsv and Coverage.md here.

SHA-256 of formulas.tsv is **25b8e01333f5a22245a920c140cb8bf0f3121231c26ea3aa12168a50c4d631de**.
