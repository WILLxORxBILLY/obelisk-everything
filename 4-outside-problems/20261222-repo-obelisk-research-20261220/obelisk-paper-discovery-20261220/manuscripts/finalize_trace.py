from collections import Counter
from pathlib import Path
import csv
import re


def read(path, separator=','):
 with open(path,encoding='utf-8') as f:
  reader=csv.DictReader((line.replace('\x00','') for line in f),delimiter=separator)
  return [row for row in reader if all(x is not None for x in row.values())]


def write(path, records, fields, delimiter=','):
 with open(path,'w',encoding='utf-8',newline='') as f:
  writer=csv.DictWriter(f,fieldnames=fields,extrasaction='ignore',delimiter=delimiter)
  writer.writeheader();writer.writerows(records)


inventory=read('inventory.csv')
tex=read('tex-titles.tsv','\t')
versions=read('tex-versions.tsv','\t')
pdf=read('pdf-heads.tsv','\t')
curated=read('findings.csv')
pre=read('comparison.csv')
paths={x[k] for x in curated for k in ('source','companion') if x[k]}
strong=re.compile(r'/(?:Developer/obelisk[^/]*|ArkenOS/obelisk[^/]*|\.codex/visualizations/|Documents/Archives/Obelisk/|YES/|Downloads/Obelisk[-_V])',re.I)
meaningful=[r for r in inventory if r['source'] in paths or strong.search(r['source']) and (r['signal'] in ('title-marker','paper-path') or r['register_path']=='1' or r['typeset_path']=='1')]
write('inventory.csv',meaningful,('source','extension','bytes','sha256','register_path','typeset_path','typeset_hash','signal','line','sections','direct_match','research_path'))
write('tex-titles.tsv',tex,('source','title','line','signal_rank','bytes','sha256','paths','versions'),'\t')
write('pdf-heads.tsv',[{'source':r['source'],'pages':r['pages'],'metadata_title':r['metadata_title'] if r['source'] in paths or strong.search(r['source']) else '', 'sha256':r['sha256']} for r in pdf],('source','pages','metadata_title','sha256'),'\t')

locations=Counter(x['source'].split('/')[3] if x['source'].startswith('/Users/will/') else '/private/tmp' for x in curated)
with open('scan-trace.md','w',encoding='utf-8') as f:
 f.write('# Direct-file search trace\n\n')
 f.write('A broad no-follow traversal enumerated **293,353 document-extension paths** before the content screen. Traversal covered user-owned material under `/Users/will`, including Developer, ArkenOS, Desktop, Downloads, Documents and its Recovery Collection, Zotero, YES, open-probs, hidden Codex visualizations and worktrees, Claude and local research directories. It included `/private/tmp` and `/Users/Shared` when present. Application data traversal targeted Autosave Information and Obsidian/Zotero directories when present. This pass excluded Git object stores, chat streams, mounted external volumes, application bundles and dependency/build caches where identified. The archive and session passes have their own coverage.\n\n')
 f.write(f'The broad text and binary-read pass stopped after recording **{len(inventory):,} positive or path-relevant screen rows**. It reached additional root-level open-problem folders in its ordered text pass. The {len(meaningful):,} retained screening rows omit excerpts and unrelated leads. The positive counts are outputs of a screen, and the partially processed 293,353 paths are the enumeration denominator.\n\n')
 f.write(f'A complete separate path sweep of the named Developer, ArkenOS, visualizations/worktrees, Desktop, Downloads, Documents and temp roots collected **{len(Path("tex-paths.txt").read_text().splitlines()):,} TeX-family paths**, yielding **{len(tex)} title-marker groups** and **{len(versions):,} title-bearing file occurrences** in its title and version tables. The rules test ordinary `\\title`, title macros, `pdftitle`, headlines and document structure. The PDF pass selected **{len(Path("pdf-paths.txt").read_text().splitlines()):,} files** from Downloads, visualizations, ArkenOS, both v6/v7 trees and temp and retained **{len(pdf):,} decoded first-page and metadata rows**. It filters named references, verification copies, fixtures and ordinary numeric research-library filenames. Manual inspection added Word, RTF, Markdown, JSON and TXT evidence.\n\n')
 f.write('The reader checks document titles, openings and file links. Whole-volume proof checking, external verification of publication, exhaustive application database crawling, proprietary document decode without an exposed preview, and OCR of image-only PDFs are outside this file pass. No artifact contents, partial sessions, or exact proof states can be inferred from path enumeration alone.\n\n')
 f.write('## Curated primary paths\n\n')
 for k,n in locations.most_common():f.write(f'- `{k}` · {n}\n')
 f.write('\n## Retained audit files\n\n')
 for p,blurb in [('inventory.csv','Text-screen and known-path matches with hashes, without excerpts'),('tex-paths.txt','Raw TeX-family path sweep'),('tex-titles.tsv','Normalized TeX titles and representative paths'),('tex-versions.tsv','Hash and path for each title-marked TeX occurrence'),('pdf-heads.tsv','First-page readability, relevant metadata titles and hashes'),('comparison.csv','Source hashes and matches in the earlier register or typeset inventory'),('findings.csv','Curated title, precise source, location, companion and status')]:f.write(f'- {blurb}. [{p}]({p})\n')
 print(len(inventory),len(meaningful),len(tex),len(versions),len(pdf),len(curated),len(pre))
