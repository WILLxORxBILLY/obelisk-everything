#!/usr/bin/env python3
"""Write the two new steps of version 5 (B6.md = 3.17, B7.md = 3.18) and the file PROGRAMS.md, from the checked results of the agents.
usage: t_b67.py   (after t_apply5.py; before t_assemble5.py)"""
import json, os, re, glob, subprocess, sys, collections
S='/tmp/claude-0/s/359679107335/scratchpad'; V=S+'/bw/t/v5'; O=S+'/bw/dr/out'; R='/home/user/obelisk-everything/deep-pass-20261222/second-session'
D=json.load(open(V+'/drive-digests-rows.json',encoding='utf8'))
def nice_time(t):
    m=re.match(r'(\d{4})-(\d\d)-(\d\d)[ T](\d\d):(\d\d)', t)
    return f"{int(m.group(3))} December, {m.group(4)}:{m.group(5)} UTC" if m else t
def journal(wfdir):
    out=[]; j=os.path.join(wfdir,'journal.jsonl')
    if os.path.exists(j):
        for line in open(j,encoding='utf8'):
            try: o=json.loads(line)
            except Exception: continue
            if isinstance(o,dict) and isinstance(o.get('result'),dict): out.append(o['result'])
    return out
# ---------- 3.17
L=['', '### 3.17 The notes of the live Drive, one by one', '',
 "The live Drive folder `obelisk` is not in the repository. A recovery session writes to it. From 22 December, 21:15 UTC, to 23 December, 21:15 UTC, it wrote fifteen notes on the work and four on custody, with twenty archives (section 8; `drive-live-20261222/`, `drive-live-20261223/`). A note is a reading of sources by that session. It names exact source files, gives its own replays of finite counts, and says how the sources join to the work of the night of 20 to 21 December. Three things hold for all the notes. The exact source files that a note names are in the collection, with the same bytes. A count that a note replayed is the note's own account; nobody here ran its scripts. And where a note calls an older result an *antecedent* of a result of the night, or a part of a *chain*, that is the note's reading: no source proves that the later result follows from the earlier one. One writer took each note apart against this file, and a second agent tried to refute each change (`review/drive-fold-v5/`). The notes stand here in the order of time.", '']
seen=set()
for t,note,key,text in D['digests']:
    if (note,text[:60]) in seen: continue
    seen.add((note,text[:60]))
    if re.match(r'\*\*[^*]+\*\*', text.strip()): L.append('- ' + text.strip())
    else: L.append(f"- **`{note}`** ({nice_time(t)}). {text.strip()}")
fr=[]
for f in sorted(glob.glob(O+'/FRONTIER-*.final.md')): fr += [l.rstrip() for l in open(f,encoding='utf8') if l.strip().startswith('|')]
rows=[l for l in fr if not re.match(r'\|\s*(Kind|-+|:?-+:?)\s*\|', l) and not set(l.replace('|','').strip())<=set('-: ')]
if rows:
    roles=collections.Counter()
    for l in rows:
        cells=[c.strip() for c in l.strip().strip('|').split('|')]
        if len(cells)>=4:
            for r in ('admissible','differ','record','context','requirement'):
                if re.search(r'\*'+r+r'\*', cells[3]): roles[r]+=1
    L += ['', f"**What each result forces, and what it takes as given.** The table has {len(rows)} exact results of these notes. Each row gives the demand that forces the result and the thing that its source takes as supplied. The supplied thing is named by the one of the five roles of section 1 that it fills: what is *admissible*, which things *differ*, the *record*, the *context*, the *requirement*. The rows are not steps of one run: each holds in its own model. Two agents wrote the table from the notes and their source reports, and two others checked it.", '',
          '| Kind | The result | Forced by | Taken as given | The least that must be added | Status | Ids |', '|---|---|---|---|---|---|---|'] + rows
    order=['requirement','admissible','context','differ','record']
    L += ['', "In these rows the supplied thing is " + ', '.join(f"the *{r}* in {roles[r]}" if r in ('requirement','record','context') else (f"what is *admissible* in {roles[r]}" if r=='admissible' else f"which things *differ* in {roles[r]}") for r in order if roles[r]) + " (a row can name two). This count is of the rows of this table, not of the record as a whole."]
open(V+'/B6.md','w',encoding='utf8').write('\n'.join(L)+'\n')
# ---------- the audit of programs against reports
aud=[]; joined={}; chk=[]
WF='/root/.claude/projects/-home-user-obelisk-everything/0fc4ba0e-0779-5cca-a716-d5c54c505705/subagents/workflows/'
for wf in ('wf_547a1d94-88d','wf_e2770877-070'):
    for r in journal(WF+wf):
        if 'rows' in r and 'half' in r: aud.append(r)
        if 'paragraph_for_section_4' in r: joined=r
        if 'faults' in r and 'half' in r: chk.append(r)
if os.path.exists(V+'/programs-join.json'): joined=json.load(open(V+'/programs-join.json',encoding='utf8'))     # the last join, over all three halves
arow={}                                                   # keyed by (half, study): two halves can hold one folder with different files
for a in aud:
    for r in a['rows']: arow[(a['half'], r['study'])]=dict(r, half=a['half'])
nf=0; nskip=[]
ALLOWED=['less, and some judgments are empty or typed in','less than the report','more than the report','same as the report','no report found']
FIELD={'files':'files','files read':'files','only in the report':'only_in_the_report','empty or typed-in judgments':'empty_or_typed_in_judgments','carried by programs or lean':'carried_by_programs_or_lean','verdict':'verdict','ids':'ids'}
def norm_verdict(txt):
    low=txt.lower()
    for a in ALLOWED:
        if a in low: return a
    return None
def find_row(half, name):
    if (half,name) in arow: return arow[(half,name)]
    c=[k for k in arow if k[0]==half and (k[1].endswith(name) or name.endswith(k[1]) or name in k[1])]
    return arow[c[0]] if len(c)==1 else None
for c in chk:
    c['half']=c['half'].strip()[:1]                     # one checker gave its half with a long name
    for f in c['faults']:
        r=find_row(c['half'], f['study']); txt=f.get('corrected_text') or ''
        names=[x.strip().lower() for x in f.get('field','').split(';')]
        if r is None or not all(n in FIELD for n in names): nskip.append((c['half'], f['study'][-60:], f.get('field','')[:40])); continue
        if len(names)==1:
            k=FIELD[names[0]]
            if k=='verdict':
                v=norm_verdict(txt)
                if v: r[k]=v; nf+=1
                else: nskip.append((c['half'], f['study'][-60:], 'verdict not one of the five'))
            else: r[k]=txt; nf+=1
        else:                                             # one fault for two fields: the text has a label before each part
            pos=[]
            for n in names:
                m=re.search(re.escape(n)+r'\s*:', txt, flags=re.I)
                if m: pos.append((m.start(), m.end(), n))
            pos.sort()
            if len(pos)!=len(names): nskip.append((c['half'], f['study'][-60:], 'two fields, labels not found')); continue
            for j,(a_,b_,n) in enumerate(pos):
                seg=txt[b_:(pos[j+1][0] if j+1<len(pos) else len(txt))].strip().rstrip(';').strip(); k=FIELD[n]
                if k=='verdict':
                    v=norm_verdict(seg)
                    if v: r[k]=v
                else: r[k]=seg
            nf+=1
for r in arow.values(): r['verdict']=norm_verdict(r.get('verdict','')) or r.get('verdict','')
# settled by hand, from the list of rows that the last agent found wrong (PROGRAMS-JOIN.json)
hand=[]
def row_like(sub, half=None):
    c=[r for (h,s),r in arow.items() if sub in s and (half is None or h==half)]
    return c
for r in row_like('Storage.lean','C'):
    r['verdict']='less than the report'; r['only_in_the_report']='The sampler of fair bits is a written construction, by the README itself.'; hand.append('Storage.lean: the verdict is now less than the report (the checker of this half said so; its fault did not find the row by name)')
for r in row_like('continuation-readout/erased','C'):
    r['verdict']='no report found'; hand.append('continuation-readout/erased: the folder has no report; the verdict is now no report found')
for (h,s) in [k for k in arow if k[0]=='B' and k[1].endswith('hc4-obl-compose')]:
    del arow[(h,s)]; hand.append('hc4-obl-compose stood in two halves under two names; the row of the half that read one Lean file only is left out')
names=collections.Counter(s for (h,s) in arow)
for (h,s),r in arow.items():
    r['study_shown']=s + (' (the files of a second reading list)' if names[s]>1 and h=='B' else '')
print('audit faults applied', nf, '| notes on the whole table, not applied:', len(nskip), '| settled by hand:', len(hand))
json.dump(dict(rows=list(arow.values()), joined=joined, faults_applied=nf, settled_by_hand=hand, not_applied=nskip), open(V+'/programs-audit.json','w'), indent=1, ensure_ascii=False)
verd=collections.Counter(r.get('verdict','') for r in arow.values())
# ---------- 3.18
KEYS=['gamma-reciprocal','gamma-necessity','concord-29159','concordance-full-29078','witness-29078','seed-return-29159','gamma-growth','overlap-order','reciprocity-01a290db','five-01a290db','wiring-01a290db','frame-query','compose-contact','axiom-return','context-1220','frontier-01a290db']
picked=[]; used=set()
for k in KEYS:
    for key,row in D['rows']:
        if key.startswith('PG'): continue          # step 3.18 keeps the rows of the Drive notes; the other programs are in PROGRAMS.md, part 3
        if k in row and row not in used: picked.append(row); used.add(row); break
B=['', '### 3.18 Where the results stand in programs', '']
if joined.get('paragraph_for_step_3_18'): B += [' '.join(joined['paragraph_for_step_3_18'].split()), '']
B += [f"The table below has one row for each of {len(picked)} studies that sections 1 and 4 and step 3.17 rest on. The file `PROGRAMS.md`, beside this file, has all {len(D['rows'])} rows, result by result, and a table of {len(arow)} rows, each a study or a part of a study with its own files, with what their program files and Lean files state against what their reports say.", '',
      '| Result | Study | Program files | The judgment that carries it | Lean beside it | Status, by the sources | Ids |', '|---|---|---|---|---|---|---|'] + picked
open(V+'/B7.md','w',encoding='utf8').write('\n'.join(B)+'\n')
# ---------- PROGRAMS.md
P=['# Obelisk in programs: what the program files and Lean files state', '',
   'Agent-written, 2026-12-23, second deep-pass session. It goes with `THE-THREAD.md` (sections 4 and 8, steps 3.17 and 3.18).', '',
   '## How to read this file', '']
if joined.get('paragraph_for_step_3_18'): P += [' '.join(joined['paragraph_for_step_3_18'].split()), '']
P += ["- Readers on a smaller model read each file in full, by one brief (`briefs/OBL-READ-BRIEF.md`), and wrote a card for each study: `studies/programs/`. The quotes of the cards are exact by script.",
      "- Nobody ran a program or a proof checker. A status is the file's own, or the report's.",
      "- The studies of part 1 and part 2 are the ones that the notes of the live Drive folder name as exact sources (558 program files and 796 Lean files, counted by distinct content; the 28 programs of the note of 21:15 UTC were read in the second pass, part 3). The table of part 1 covers the studies of the twelve notes to 19:52 UTC; the studies of the three notes after that have rows in part 2 only. Part 3 says what was done with the other programs of the collection.", '']
P += ['## 1. Programs against reports, study by study', '']
if joined.get('paragraph_for_section_4'): P += [' '.join(joined['paragraph_for_section_4'].split()), '']
P += ['| Study | Files read | What a program or a Lean file states | What stands only in the report | Judgments that are empty or typed in | Verdict | Ids |', '|---|---|---|---|---|---|---|']
cl=lambda s: ' '.join(str(s or '').replace('|','/').split())
for r in sorted(arow.values(), key=lambda r:(r['study'], r['half'])):
    P.append(f"| `{cl(r.get('study_shown') or r['study'])}` | {cl(r.get('files'))} | {cl(r.get('carried_by_programs_or_lean'))} | {cl(r.get('only_in_the_report'))} | {cl(r.get('empty_or_typed_in_judgments')) or '-'} | {cl(r.get('verdict'))} | {cl(r.get('ids'))} |")
P += ['', '## 2. Result by result', '', 'One row for each result that a program file or a Lean file carries, by the note of the live Drive that names its study. The writers of the notes wrote the rows, and a second agent checked each row in the file itself.', '']
NAMES={'MAP':'The reading map and the register of passages (22 December)','SPINE':'The operational spine, and how the results became possible (22 to 23 December)','EXEC':'Execution settlement, and the two addenda of exact sources (23 December)','TRAJ':'Research trajectory and recursive contact (23 December, 02:52 UTC)','BANK':'Proof bank and memory law (23 December, 03:49 UTC)','WITN':'Witness, autonomy and cost (23 December, 18:19 UTC)','CROSS':'Crossings, continuity and admission (23 December, 18:42 UTC)','GAMMA':'Gamma: from retention to selection (23 December, 18:56 UTC)','FIVE':'Five contacts and contextual reuse (23 December, 19:23 UTC)','OVER':'Overlap, order, reciprocity and composition (23 December, 19:30 UTC)','RECUR':'Recursive memory and observation (23 December, 19:52 UTC)','MULTI':'Multi-cut complexity and admission (23 December, 20:24 UTC)','ROUT':'Routing and the relational quotient (23 December, 20:52 UTC)','PUB':'Public record and invariant recovery (23 December, 21:15 UTC)'}
for key in NAMES:
    rr=[row for k,row in D['rows'] if k==key]
    if not rr: continue
    P += [f'### {NAMES[key]}', '', '| Result | Study | Program files | The judgment that carries it | Lean beside it | Status, by the sources | Ids |', '|---|---|---|---|---|---|---|'] + rr + ['']
pg=sorted(glob.glob(S+'/bw/dr/cards/PG-*.md'))
PGN={'PGLA':"The language's own repository (cards PG-001 to PG-003)",'PGCO':'Computation, exchange and witnesses, memory and records (cards PG-004 to PG-010)','PGLB':'Studies of the language (cards PG-011 to PG-018)','PGOA':'The folder `observatory-NOT-AUTHORITATIVE` of the studies, first third (cards PG-019 to PG-031)','PGOB':'The same folder, middle third (cards PG-032 to PG-044)','PGOC':'The same folder, last third (cards PG-045 to PG-057)','PGOU':'Otherness and the outside problems (cards PG-057 to PG-061)','PGRE':'The research snapshot of 21 December, reviews and background (cards PG-062 to PG-073)'}
PG3=[]
aud=D.get('audit',[])
if aud:
    PG3 += ['### Programs against reports, for these studies', '', 'One row for a study, or for a family of small folders with one answer. The writers who joined the cards wrote the rows, and a second agent checked each one.', '', '| Study | Verdict | What the programs state | What only the report states, or what is empty or typed in | Ids |', '|---|---|---|---|---|'] + [row for k,row in aud] + ['']
for key in PGN:
    rr=[row for k,row in D['rows'] if k==key]
    if not rr: continue
    PG3 += [f'### {PGN[key]}', '', '| Result | Study | Program files | The judgment that carries it | Lean beside it | Status, by the sources | Ids |', '|---|---|---|---|---|---|---|'] + rr + ['']
PGTXT=json.load(open(V+'/late-texts.json',encoding='utf8')).get('programs_part_3','')
P += ['## 3. The other programs of the collection', ''] + ([PGTXT, ''] if PGTXT else []) + PG3 + ['### How the second pass was made', '',
      f"The collection has 6,454 program files with the ending `.obl`; 3,271 have distinct content. The files of parts 1 and 2 hold 558 of them. A second pass read the others: 2,849 files in 73 reading lists, by the same brief (136 of them are also in parts 1 and 2). All {len(pg)} lists have their card in `studies/programs/` (the files `PG-*.md`). So every program file of the collection has been through one reader. The tables above hold what the writers took from those cards. The Lean files of the collection (5,660 with distinct content) were read only where a note of the live Drive names them: 796 files.", '']
body='\n'.join(P)+'\n'
tmp=S+'/bw/t/PROGRAMS-body.md'; open(tmp,'w',encoding='utf8').write(body)
r=subprocess.run(['python3','-I',S+'/tools/e_check_doc.py',tmp,'--sources',S+'/bw/t/PROGRAMS-sources.md'],capture_output=True,text=True)
print(r.stdout[-900:]); print(r.stderr[-300:])
src=open(S+'/bw/t/PROGRAMS-sources.md',encoding='utf8').read() if os.path.exists(S+'/bw/t/PROGRAMS-sources.md') else ''
open(R+'/PROGRAMS.md','w',encoding='utf8').write(body.rstrip()+'\n\n'+src)
print('3.17 digests', len(seen), '| frontier rows', len(rows), '| audit rows', len(arow), dict(verd), '| faults applied to the audit', nf, '| 3.18 rows picked', len(picked), 'of', len(D['rows']), '| PROGRAMS.md bytes', os.path.getsize(R+'/PROGRAMS.md'))
