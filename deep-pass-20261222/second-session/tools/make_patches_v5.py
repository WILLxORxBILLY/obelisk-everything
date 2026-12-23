# Builds v5/manual-patches.json (changes by hand to the main page) and v5/digests-by-hand.json. Run before t_apply5.py.
import json
S='/tmp/claude-0/s/359679107335/scratchpad'; V=S+'/bw/t/v5'
P=[]
def patch(part, old, new): P.append(dict(part=part, old=old, new=new))
def add(part, old, extra): P.append(dict(part=part, old=old, new=old+extra))
try: EX=json.load(open(V+'/late-texts.json',encoding='utf8'))      # texts that depend on the agents' results
except Exception: EX={}
import re, os
ROLE={}
if os.path.exists(V+'/B6.md'):
    b6=open(V+'/B6.md',encoding='utf8').read()
    m=re.search(r'The table has (\d+) exact results', b6); ROLE['n']=m.group(1) if m else ''
    for r in ('requirement','admissible','context','differ','record'):
        m=re.search(r'\*'+r+r'\* in (\d+)', b6); ROLE[r]=m.group(1) if m else ''
ROLE_OK=all(ROLE.get(k) for k in ('n','requirement','admissible','context'))

# --- header and how to read
patch('A1', "Agent-written, 2026-12-23, second deep-pass session. **Version 4.** Five independent readers tried to break version 3.",
 "Agent-written, 2026-12-23, second deep-pass session. **Version 5.** Version 5 folds in the live Google Drive folder in full: twelve notes of 22 and 23 December with their archives, and the program files and Lean files that those notes name as their exact sources. No reader had read those files. The changes: one new point in the short form of section 1, steps 3.17 and 3.18, additions in most steps, and sections 2, 4, 7 and 8. **Version 4** came from this: five independent readers tried to break version 3.")
patch('A1', "`tools/thread_math_check.py`: 70 lines, all pass.", "`tools/thread_math_check.py`: 76 lines, all pass.")
add('A1', "Each family of studies also has a summary in the order of its logic, in `studies/lines/`.",
 "\n- Ids that start with `OB-` come from the cards of program files and Lean files, in `studies/programs/`. Ids that start with `DN-` come from the notes of the live Drive folder. Those notes are not in the repository. This file describes and quotes them.")

patch('A1', "The table at the end gives the file, the line, the date and the exact words.", "The table of sources gives the file, the line, the date and the exact words. From version 5 it is a file of its own, `THE-THREAD-SOURCES.md`.")
# --- section 1, short form: the answer of 18 December, 20:05 UTC
add('A1', "it is the recovery test read backwards, and the recovery test is the base of the other bodies too (row 8, and the six layers of table B).",
 " Another answer of the same day names a foundation from the other side, the start: \"Witnessed otherness, recursively applied to open comparisons.\" [T-status-02]. It adds that even this carries commitments, and that the port axiom of 12 December is a rival start: it is not established that each can be derived from the other [T-status-02, T-status-08]. The two statements of 18 December are not rivals (**my reading**): one says what there is to compare (table A), the other what must be kept (table B).")
patch('A1', "- **The open point: does the start force its own contract?** The newest notes say what would have to be shown:",
 "- **The open point: does the start force its own contract?** The record asks it on 18 December, from the side of the start: \"The decisive unresolved question is whether recursive comparison itself forces the formation, availability, selection and retention of its own subsequent comparisons.\" [T-status-01]. If the answer is yes: \"Execution, histories, memory and potentially the distinction between program and data become derived structures.\" [T-status-03]. The same answer gives the status of fifteen constructs, from assumed to still open (section 4). The newest notes say what would have to be shown:")
add('A1', "An earlier study keeps four other claims apart: that an operation exists, that it is permitted, that a trigger selects it, that its output lasts [ST-B068-004].",
 " They match the four words of 18 December one to one: formation, availability, selection, retention (**my reading**).")
# --- section 1, short form: the new point
add('A1', "The answer just before it lists as unfinished how interactions start and the choice among equally compatible continuations [O-13-028].",
 "\n- **One finite model shows the shape of the open point exactly (new in version 5).** Two studies, from a session that began on 19 December, take one fixed graph of contacts at one receiver, in two wirings. First demand: the current record must itself enact one send that can go on for ever. That forces one coarsest record, with 29 classes over the 97 preparations that can go on. \"No preferred sender, observable, comparator output, minimum size, turn order, geometry or clock enters the lower bound.\" [T-sel-16]. In 24 classes the send is then fixed; in five it is one of two [T-sel-14]. A reversible record of any size cannot settle the five, because every branch updates it in the same way: \"Neither result picks a sender.\" [T-sel-01, T-sel-05]. One added demand settles all five, by set inclusion, with no weights [T-sel-09]: \"If at least one allowed send from x makes the source recoverable from its result, retain that ability.\" [T-sel-07]. This is the test of row 8 once more, \"with the source as the query\" [T-sel-06]. The report says that the demand is added: \"Applying D4 to a query and demanding that the query be preserved wherever possible are logically different.\" [T-sel-08]. (D4 is the entry of the register that states the test.) It is also not one demand. Count the sources over all allowed sends or over the selected sends only, or fix the length of the path, and the answer changes [T-sel-10, T-sel-13]. A second study asks for the least extension that works in both directions. It picks another policy, and the two demands clash: \"If the earlier rule and the new least two-way extension rule are both required as hard conditions, no policy qualifies.\" [DN-GAMMA-61, DN-GAMMA-62]. The report of the first says what is missing: \"a law making that reverse question operative, including which histories may rival an answer and whether the controller is required to keep every available return\" [DN-GAMMA-59]. One duty does come out without being asked: if a live record must take every request, the record alone fixes which sends go on [DN-GAMMA-40]. The result does not choose a wiring [T-sel-11]. Its scope is the records at one receiver [T-sel-12]. One program states the selection in the language: with the 32 policies as cases, the empty record forces none of the five choices, and the product of the certificates forces each [OB-GAMMA-3-020, OB-GAMMA-3-021]. Its certificate columns are typed in. **My check** N33 to N38 computes them, and every count above, from the definitions in the two reports, in both wirings. No program judges the count of 29 (card `studies/programs/OB-GAMMA-6.md`). The register leaves both laws open: which actions may extend a trace, and which one is enacted [T-reg-15]. **My reading:** in this model the open point has an exact shape. The rule of contact and the wiring are given. Under them the test gives the least record for each declared requirement. Which requirement holds is not derived." + (" The table in 3.17 puts the same question to " + ROLE['n'] + " exact results of the newest notes. What a result takes as given is most often what is *admissible*, that is a rule, a guard, a wiring or a list of participants (" + ROLE['admissible'] + " rows); then the *context* (" + ROLE['context'] + "); then the *requirement* (" + ROLE['requirement'] + ")." if ROLE_OK else ""))
add('A1', "One heading: \"Observation does not choose action\" [T-traj-06].",
 " Seven more notes came on 23 December, from 18:19 to 19:52 UTC (3.17). Each takes studies of 19 and 20 December as the exact sources under the results of the night [T-note-11]. Each says, result by result, what is forced and what is supplied. Four of their lines on the open point: \"selection follows only after declaring the criterion\" [T-note-01]. \"A roster supplied by the compiler is not a derivation of enlistment.\" [T-note-02]. \"The exact reusable program is a partial map, not just its current output.\" [T-note-04]. \"A lossless stored code cannot create a missing permitted contact.\" [T-note-06].")

# --- section 2
patch('A1', "**From version 3 to version 4.** Five readers tried to break version 3. The last family of studies was read. These points changed.",
 "**From version 4 to version 5.** Billy said that the Google Drive was not folded in. He was right. These points changed.\n\n"
 "1. **A Drive note points to sources, and I had read only the note.** Each note of 23 December takes studies of the collection, with their program files and Lean files, as the exact sources under the results of the night [T-note-11]. I had read the notes that had come by 03:49 UTC, and had opened none of the files that they point to. Seven more notes came later that day, and I had not seen them. All are read now. Readers went through the program files and Lean files that the notes name: 558 programs and 202 Lean files, counted by distinct content (3.17, 3.18).\n"
 "2. **The open point is not only a list.** Version 4 stated it as things that are still to be shown. The record has more. In one finite model it has an exact account of what each demand forces, and the sentence that the last demand is added [T-sel-08]. Both studies were in the collection. Version 4 had one line from one of them (3.11). I first read that model as if only the requirement were supplied. The table of 3.17 corrected that: over its rows the supplied thing is most often what is admissible, and the requirement comes third.\n"
 "3. **How much stands in a program.** I had not asked this of any result. An order of 20 December in the record asks it: \"Ground everything in .obl.\" [S-sessions-042-024]. For the studies that the notes name, section 4 and step 3.18 now say what a program or a Lean file states and what stands only in the report.\n"
 "4. **The collection already holds what the recovery still looks for.** The newest map of the recovery counts 6,524 source files as unmatched in the custody that it examined [T-cust-06]. By checksum, all 6,524 are in this repository (section 8). I had not compared.\n\n"
 "**From version 3 to version 4.** Five readers tried to break version 3. The last family of studies was read. These points changed.")

# --- section 4
add('C1', "So the loop can feed itself in a model. It does not yet choose its own law.",
 " One finite model of the session that began on 19 December has the exact form of this (section 1). To ask the record to act fixes 29 classes and all but five choices [T-sel-16, T-sel-14]. A demand of the form of the test, with the source as the query, settles the five, and the report says that this demand is added [T-sel-07, T-sel-08]. One program states the selection in the language [OB-GAMMA-3-020].")
add('C1', "The three tiers match rows 8, 9 and 10 of section 1.",
 "\n\n**A status table of 18 December** (20:05 UTC) stands in another answer. It says what that answer takes as assumed, what as a rule of structure, what as derived, and what as open [T-status-04, T-status-05].\n\n"
 "| Construct | Its status in that answer |\n|---|---|\n"
 "| A distinction exists | assumed |\n"
 "| Symmetric comparison that is silent on itself | assumed in the current reduction |\n"
 "| A comparison left open as a question; a common probe used again; questions identified by their answers | three rules of structure |\n"
 "| XOR; the four local profiles; fusion; the alternating pairing | derived |\n"
 "| The turn | derived as a transformation |\n"
 "| The crossing | derived under the requirement to preserve factors |\n"
 "| To carry out a crossing | needs authorization |\n"
 "| The order of execution | not fixed by static comparison |\n"
 "| The least sufficient memory | derived, once the required consequences are given |\n"
 "| Histories that generate themselves | still need a selection law or a further derivation |\n\n"
 "The answer shows what the requirement does with one test. It keeps the comparison and the kept record the same and changes only the required consequence. The least added memory changes from 0 bits to 1 bit [T-status-09]: \"The mathematical comparison structure was identical. The computational requirement changed.\" [T-status-06]. It shows the same for order, with two turns in two orders: \"Same comparison. Same available transformations. Different histories and outcomes.\" [T-status-07]. Then it states the open question in one sentence with four parts (section 1) and says: \"That is the theorem we need before declaring the language foundationally complete.\" [T-status-03]. The newest notes of the Drive carry this answer in an archive, as one of the texts from before the night (3.17).")
if EX.get('programs_section_4'):
    add('C1', "Rows 2, 3, 5, 6, 7, 9 and 10 rest on such supplied items, and so do the demands and marks of rows 11 to 13 and the questions and weights of row 18 (sections 1 and 7).",
        "\n- **How much of this stands in programs.** " + EX['programs_section_4'])

# --- section 7
add('C3', "Open: what happens among sufficient alternatives that cannot be told apart [T-main-27], and whether the construction forces which admitted interaction comes next [WRITE-UP-Q22].",
 " One finite model has exact counts for this gap (section 1). The demand that the record acts leaves five choices of two. A reversible record cannot settle them. A demand to keep the source recoverable settles them, and it is an added demand [T-sel-14, T-sel-05, T-sel-08].")
add('C3', "The smallest open form of the frontier is therefore this: the same model with the law not supplied.",
 " One earlier model already has a sharper form (section 1). Under a given rule of contact, what is open there is a requirement: which answers must stay recoverable, the next one only or the source too. The candidates give different policies [T-sel-10, T-sel-13].")

# --- section 8
add('C4', "They are not in the repository; this file describes and quotes them.",
 "\n- **New in version 5: the live Drive folder in full.** The folder was listed by time of creation on 23 December at 19:40 UTC and again at 20:08 UTC. 52 items were made in it after the copy in the repository was taken: 37 small files and the 15 parts of the version 11 master. All 37 are read: twelve notes on the work, four notes on custody, seventeen archives and four files of receipts (3.17; `drive-live-20261222/`, `drive-live-20261223/`). None is in the repository. This file describes and quotes them. The archives of 23 December hold exact copies of source files of the research repository. By checksum, every one of those copies is in this repository already. What no reader had read are the program files and the Lean files among them: 558 programs and 202 Lean files, counted by distinct content, read now in 35 lists, with 1,172 quotes, all exact by script (`studies/programs/`). An hourly check of the folder is set." + EX.get('section_8_programs', ''))
patch('C4', "Program files, Lean files and data files, except single lines that a text points to.",
 "Program files, Lean files and data files, except single lines that a text points to, and except the 558 program files and 202 Lean files that the notes of the live Drive name (new in version 5; 3.18)." + EX.get('section_8_program_pass', ''))
patch('C4', "Two archives that reached the Drive on 23 December (about 1.3 MB and 1.4 MB) were not opened; by their notes they hold copies of files of the research repository, with receipts.",
 "The map of sources of the recovery names 28 files that are not in the repository by checksum: one study folder (`weave-3e80-1220`, ten files), ten transcripts of older sessions and eight other files. The map marks them as index only: the recovery has their names and checksums, not their bytes. 210 more rows of the map give no checksum; 113 of them are session transcripts (`drive-live-20261223/SOURCE-MAP-FILES-NOT-IN-THE-REPO.tsv`).")
patch('C4', "A newer rebuild, version 11, leaves 121 by its own note [SCOPE-01]. Version 11 is about 11 GB in the live Drive. It is not in the collection and was not read.",
 "A newer rebuild, version 11, leaves 121 by its own note [SCOPE-01, T-cust-04]. Version 11 is one archive of 11,284,035,411 bytes, in 15 parts in the live Drive [T-cust-07]. The connector does not download a file of more than 10 MB, so parts 1 to 14 were not read. Part 15 was: its checksum is the one in the manifest, and the table at its end lists the 51 files of the archive (`drive-live-20261223/V11-MASTER-CONTENTS.tsv`). The largest of the 51 is a rebuild of version 10 with 18,343 files [T-cust-05]. By the receipts and by checksum, every one of the 18,343 is in this repository. Not in the repository and not read: 21 packages of images from the screen recordings, three of original media and four volumes of rebuilt frames (6.83 GB together), eight packages of later recovery sprints (0.88 GB), and two versions of a searchable catalog (0.35 GB). The newest map of the recovery still counts 6,524 source files as unmatched in the custody that it examined [T-cust-06]. By checksum, all 6,524 are in this repository.")
patch('C4', "My checks: 70 lines, all pass.", "My checks: 76 lines, all pass.")
if EX.get('section_8_checks'):
    add('C4', "Nobody checked the corrections of this last round.", " " + EX['section_8_checks'])
json.dump(P, open(V+'/manual-patches.json','w'), indent=1, ensure_ascii=False)

# --- digests by hand: the custody notes
D=[
 dict(note='V11-RECOVERY-SCOPE-AND-VERSIONS.md, V11-SPLIT-README.md, V11-DRIVE-DELIVERY-COMPLETE.md', drive_time_utc='2026-12-22 23:08 to 2026-12-23 02:52',
      text="Three notes on custody. They hold no mathematics. They keep three counts apart: the 177 gaps of the older version 10, the 121 gaps of the current rebuild (Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0), and the 18,343 files of version 10 that were rebuilt and checked with no mismatch [T-cust-04, T-cust-05]. They say how to join the 15 parts of the version 11 master, and that its delivery to the Drive does not make the original transcripts complete [T-cust-03]. Section 8 says what of that archive is in the repository."),
 dict(note='RECEIVER-HANDOFF-20261223.md', drive_time_utc='2026-12-23 11:20',
      text="A note on custody, with a small archive. A receiver fetched two of the small archives again and replayed the index of evidence: checksums of members, 18,342 receipt rows, 99 source documents, 13,495 blocks of evidence, every nonblank source line covered [T-cust-01]. It states two traps for a reader of the data files. It says that the Mac mini is out of play until 3 January and that 121 boundaries stay open [T-cust-02]. Nobody put the version 11 master together again from the Drive [T-cust-07]. It changes nothing for the open point."),
]
json.dump(D, open(V+'/digests-by-hand.json','w'), indent=1, ensure_ascii=False)
print('patches', len(P), '| digests by hand', len(D))
