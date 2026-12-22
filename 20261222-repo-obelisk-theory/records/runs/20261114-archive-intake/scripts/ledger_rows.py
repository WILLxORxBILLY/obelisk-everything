"""Build the ledger rows for tracker #238 (Will's messages in turns 49-62 of the cold chat and in the investigator chat).
Every quote is checked as a verbatim substring of the file named in source_path. Usage: ledger_rows.py SCRATCH STAGE OUT.jsonl"""
import json,sys,datetime,hashlib,re
S,STAGE,OUT=sys.argv[1:4]
TZ=datetime.timezone(datetime.timedelta(hours=-6))
handle=open(S+'/handle.txt').read().strip()
TH='research/handoffs/thread-archive-20261114/THREAD_ARCHIVE/'
IV='research/handoffs/investigator-archive-20261114/INVESTIGATOR_ARCHIVE/'
WHO='agent-written 2026-11-14 by Skyfire, a helper of the head session d1e4e452, tracker #238'
def ts(x): return datetime.datetime.fromtimestamp(x,TZ).isoformat()
def sha(s): return hashlib.sha256(s.encode('utf-8')).hexdigest()
def locate(path_rel, quote, base):
    p = STAGE+'/'+path_rel if base=='stage' else base
    d=open(p,encoding='utf-8').read()
    i=d.find(quote); assert i>=0,(path_rel,quote[:60]); return d.count('\n',0,i)+1
turns=json.load(open(S+'/x/THREAD_ARCHIVE/THREAD_ARCHIVE/nav/turns.json'))
num={t['user_node']:t['turn'] for t in turns}
n2t={n:t['turn'] for t in turns for n in t['nodes']}
T053_SRC=S+'/x/THREAD_ARCHIVE/THREAD_ARCHIVE/record/turns/turn_053.md'
T053_SHA=hashlib.sha256(open(T053_SRC,'rb').read()).hexdigest()
ATT=lambda r: '; with attachment(s) whose bytes are not in the share: '+', '.join('"%s"'%a['name'] for a in r['attachments']) if r['attachments'] else ''
def entry_mark(r,kind):
    m={'typed':'typed (read as typed: it is in his own voice; the share does not record how a message was entered)',
       'paste':'paste','lead-in':'typed lead-in to a paste'}[kind]
    return m
ev=[]; listed=[]
for r in json.load(open(S+'/payload_49_62.json')):
    t=r['text']; turn=n2t[r['node']]; tag=('turn %d'%num[r['node']]) if r['node'] in num else ('unnumbered, in the file of turn %d'%turn)
    if not t.strip():
        listed.append('%s (%s, %s): %s'%(r['node'],tag,ts(r['create_time'])[:16],
            ('image(s) %d'%r['images'] if r['images'] else 'no image')+'; attachments: '+', '.join('"%s"'%a['name'] for a in r['attachments'])))
        continue
    node=r['node']; kind='typed'; note=''
    if node.startswith('b277f24b'):
        q=t.split('## My request:\n',1)[1]; kind='typed'
        note='; the message opens with "# Selected text:" and the other assistant\'s words quoted by the app\'s reply feature, then "## My request:"; only what follows that line is quoted here'
    elif node.startswith('ab58d8fd'):
        q=t.split('\n',1)[0]; kind='paste'
        note='; NOT HIS WORDS: the whole message (%d characters, sha256 %s of its text) is a pasted report headed as above, in another assistant\'s voice (117 of its 353 120-character windows, whitespace and markup normalised, are found in the assistant replies of the investigator chat, research/handoffs/investigator-archive-20261114/); only its first line is quoted here; there are no typed words of his in it'%(len(t),sha(t))
    elif node.startswith('6c32a340'):
        q=t.split('\n',1)[0]; kind='lead-in'
        rest=t[len(q):]
        note='; the rest of the message (%d characters, sha256 %s) is pasted text in another assistant\'s voice reporting on tracker #225 (a Claude Code session\'s report, read from its content; not checked against that session), not his words and not quoted here'%(len(rest),sha(rest))
    else:
        q=t
    if handle in q: q=q.replace(handle,'[omitted: account handle]')
    if turn==53:
        line=locate(None,q,T053_SRC)
        src='THREAD_ARCHIVE/record/turns/turn_053.md inside ~/Downloads/THREAD_ARCHIVE.zip (sha256 of the file %s), not committed because the assistant reply in it holds contact addresses of published authors; see research/handoffs/thread-archive-20261114/PROVENANCE.md (%s)'%(T053_SHA,tag)
        ver='verbatim substring of that file and of the share payload\'s text for this node (machine-checked 2026-11-14)'
    else:
        rel=TH+'record/turns/turn_%03d.md'%turn
        line=locate(rel,q,'stage'); src=rel+' ('+tag+')'
        ver='verbatim substring of the filed turn file and of the share payload\'s text for this node (machine-checked 2026-11-14)'
    assert q in t or q.replace('[omitted: account handle]',handle) in t
    ev.append(dict(session_id='chatgpt-share-6af8ea08-f7f4-83ea-a3f8-c6fc62a5665d',message_id=node,line=line,quote=q,timestamp=ts(r['create_time']),
        source_path=src,quote_verified=entry_mark(r,kind)+'; '+ver+note+ATT(r)+(('; image(s) attached: %d, not in the archive or not committed'%r['images']) if r['images'] else '')))
n_words=len(ev); n_list=len(listed)
st1=('NOT RULINGS on Obelisk\'s theory text. Will\'s own messages in turns 49 to 62 of the ChatGPT conversation "Gauge field theory definition" (the "cold chat", the steering chat; updated public share 6af8ea08-f7f4-83ea-a3f8-c6fc62a5665d, backing conversation 6af58c58-1b78-83e9-801c-712d0cd2b889), 2026-11-14 11:14 to 17:07 America/Chicago, after the cutoff node 8214f493-2d77-47f6-9aec-1a79e20d00a9 that ends the earlier filing research/handoffs/founding-archive-continuation-20261114/. Filed as held sources research/handoffs/founding-archive-turns-49-62-20261114/ and research/handoffs/thread-archive-20261114/ (tracker #238). Agent-written summary (%s); his words are the quotes in the evidence, in order (timestamps are the share\'s, America/Chicago). '
 'The share holds %d messages of his after the cutoff, not the 14 the archive numbers: one evidence entry for each of the %d with words (the 14 numbered turns and 8 unnumbered messages that the thread archive shows inside the files of turns 49 to 61), each machine-checked as a verbatim substring of its filed turn file (turn 53\'s file is not committed; its two entries are checked against the uncommitted file, named by sha256); the %d without words are listed, not quoted: %s. '
 'Each entry is marked typed, paste or typed lead-in to a paste, and names its attachments. Turn 51 opens with a passage the app\'s reply feature quoted, not his wording, and only what follows "## My request:" is quoted; turn 58 is a pasted report headed "# Minimum Predictive Dimension — Investigation VII" with no words of his, and only its heading is quoted; the unnumbered message of 16:28 is the typed lead-in "and then from 225:" followed by a pasted report, and only the lead-in is quoted. The bytes of every attached pasted file and document (Pasted text files, BREAKTHROUGH_RESULT.md, review.md, REPORT.md, FOLD-INFORMATION-MAP.md) and of his screenshots are not in the share. No slur was found; his word "fuck." (turn 52) is kept. '
 'In his words, in outline: whether to follow up in the same chat or a new one (49); what to tell a Claude session that is way behind; other math sessions, two, and the investigator still running; the follow-ups for each of the three idle sessions (50); that information is not infinitely abundant and cheap to observe, and whether he is thinking about it the wrong way (51); whether it is the fold itself that is expensive (52); which human deep expert to reach out to, "Freed?" (53), and what a screenshot has to do with his words on cylinder; that he never imagined the fold perfect with respect to information travelling through it, only that the fold itself was clean, and what markov-esque properties travel across it (54); "hysterics (?)" (55); a request to think deeply and connect the dots on next steps, his highest priority being that Obelisk explains something not explained before or not as elegantly; whether a pasted item was seen (56, 57); whether that session ever worked on Stokes (59, 60); whether to send the 225 report on (61); and whether to send nothing back to II (62). Nothing in it is adopted, read as a ruling or acted on by this row.')%(WHO,n_words+n_list,n_words,n_list,'; '.join(listed))
row1=dict(id='dec-20261114-cold-chat-turns-49-62-his-messages',kind='owner_statements_held_source',event_date='2026-11-14',statement=st1,evidence=ev,supersedes=[],disposition='recorded_here',
 current_paths=[TH+'record/turns/INDEX.md','research/handoffs/thread-archive-20261114/PROVENANCE.md','research/handoffs/founding-archive-turns-49-62-20261114/PROVENANCE.md'],
 open_work='None of this is in the approved text or in Lean, and none of it is a ruling. The readings in the archives (reading/, 01_WHAT_THE_CONTINUATION_SAYS/) are another assistant\'s and are not checked. Turn 53\'s file and the three transcript files of the 49-62 archive are not committed (they hold published authors\' contact addresses); filing them with those addresses blanked needs the head\'s word.')
# investigator chat
inv=json.load(open(S+'/payload_investigator.json'))
src_turn={2:47,64:49,107:49,149:49,189:49,231:50,256:51,292:58,328:60,361:60,386:61}
win={2:(93,93),64:(7,7),107:(15,15),149:(22,23),189:(21,23),231:(46,46),256:(55,66),292:(47,47),328:(43,43),361:(47,49),386:(29,29)}
ev2=[]; k=0
iturns=json.load(open(S+'/x/INVESTIGATOR_ARCHIVE/INVESTIGATOR_ARCHIVE/nav/turns.json'))
inum={t['user_node']:t['turn'] for t in iturns}
for r in inv:
    if r['hidden']: continue
    t=r['text']; turn=inum[r['node']]; rel=IV+'record/turns/turn_%03d.md'%turn
    if r['index'] in src_turn:
        q=t.split('\n',1)[0]; a,b=win[r['index']]
        mark=('paste; NOT HIS WORDS: an assignment drafted by the other assistant in the steering chat (cold chat): %d of the %d 120-character windows of its text, whitespace and markup normalised, are found in that chat\'s assistant reply in its turn %d (research/handoffs/thread-archive-20261114/THREAD_ARCHIVE/record/turns/turn_%03d.md); the whole message is %d characters, sha256 %s of its text; only its first line is quoted here; any words of his inside it are not separated by this check'%(a,b,src_turn[r['index']],src_turn[r['index']],len(t),sha(t)))
    else:
        q=t; mark='typed (read as typed: it is in his own voice; the share does not record how a message was entered)'
    line=locate(rel,q,'stage')
    ev2.append(dict(session_id='chatgpt-share-6af8f57f-6644-83e9-8d61-64639b739225',message_id=r['node'],line=line,quote=q,timestamp=ts(r['create_time']),source_path=rel+' (turn %d)'%turn,
        quote_verified=mark+'; verbatim substring of the filed turn file and of the share payload\'s text for this node (machine-checked 2026-11-14)'+ATT(r)))
st2=('NOT RULINGS on Obelisk\'s theory text. Will\'s own messages in the ChatGPT conversation "Independent Mathematical Investigation" (the investigator chat; public share 6af8f57f-6644-83e9-8d61-64639b739225, backing conversation 6af89269-9364-83e9-ae13-f349dfc61bab), 2026-11-14 10:55 to 17:47 America/Chicago, filed as the held source research/handoffs/investigator-archive-20261114/ (tracker #238). Agent-written summary (%s). The share holds 12 visible messages of his, the 12 turns the archive numbers, and one hidden record ("Original custom instructions no longer available"), which is not his message and is not recorded. '
 'Turns 1 to 11 are pastes of assignments that the other assistant in the steering chat drafted (checked by script: for each, most or all of its text is found in one of that chat\'s assistant replies, turns 47 to 61; counts in the evidence); they are not his words, and each is recorded by its first line, length and sha256 only. Turn 1 also carries an attached pasted file, "Pasted markdown (2).md", whose bytes are not in the share. Turn 12 is typed and quoted whole: "go ahead and save everything you produced in this session to the obelisk project in chatgpt." The archive\'s own missing-material note says the save could not be confirmed and no project file is in the share. Nothing in it is adopted, read as a ruling or acted on by this row.')%WHO
row2=dict(id='dec-20261114-investigator-chat-his-messages',kind='owner_statements_held_source',event_date='2026-11-14',statement=st2,evidence=ev2,supersedes=[],disposition='recorded_here',
 current_paths=[IV+'record/turns/INDEX.md','research/handoffs/investigator-archive-20261114/PROVENANCE.md'],
 open_work='None of this is in the approved text or in Lean, and none of it is a ruling. The investigator\'s reports (the assistant messages of turns 1 to 11) and the archive\'s reading/ are another assistant\'s and are not checked here.')
with open(OUT,'w') as f:
    for r in (row1,row2): f.write(json.dumps(r,ensure_ascii=False)+'\n')
print(n_words,n_list,len(ev2))
