"""Rebuild or verify the offline mathematical index from its public locators.
Uses standard Python, zstd and the local, original Codex segments. No network calls.
Reads only segment headers and the user/assistant messages named in the inventory.
"""
import argparse, collections, csv, hashlib, json, re, subprocess
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from bisect import bisect_right
HERE=Path(__file__).resolve().parent
def sha(s): return hashlib.sha256(s.encode('utf-8')).hexdigest()
def table(p):
    with p.open(encoding='utf-8',newline='') as f: return list(csv.DictReader(f,delimiter='\t'))
def check(v):
    if not v: raise RuntimeError('Source or replay mismatch')
def corpus(history,base):
    groups={'v2','v3','v5','v6'}
    messages=[m for m in table(history/'public.tsv') if m['group'] in groups]
    index=collections.defaultdict(dict)
    seg={(s['thread'],s['first']):s for s in table(history/'segments.tsv') if s['group'] in groups}
    for m in messages:
        k=(m['thread'],m['segment_first']); i=int(m['line'])
        check(k in seg and m['utc']<='2026-12-13T05:07:25.314Z' and i not in index[k])
        index[k][i]=m
    times={k[1] for k in index}
    def load(p):
        proc=None
        if p.suffix=='.zst':
            proc=subprocess.Popen(['zstd','-qdc',str(p)],stdout=subprocess.PIPE); f=proc.stdout
        else: f=p.open('rb')
        out=[]
        with f:
            first=f.readline()
            if first.startswith(b'{"timestamp":"') and first[14:38].decode('ascii','replace') in times:
                meta=json.loads(first)
                k=(meta['payload']['id'],meta['timestamp'])
                if k in index:
                    check(meta['type']=='session_meta')
                    for i,line in enumerate(f,2):
                        if i not in index[k]:continue
                        m=index[k][i]; j=json.loads(line); b=j['payload']
                        check(j['type']=='response_item' and b['type']=='message' and b['role'] in ('user','assistant'))
                        role='user' if b['role']=='user' else b.get('phase') or 'assistant'
                        check(role==m['role'] and m['utc']==j['timestamp'])
                        body='\n'.join(o.get('text','') for o in b['content'] if isinstance(o,dict) and o.get('type') in ('input_text','output_text')).strip()
                        check(len(body)==int(m['characters']) and sha(body)==m['sha256'])
                        out.append((m,body))
            if proc:
                while f.read(1<<20):pass
        if proc:check(proc.wait()==0)
        return out
    paths=[p for d in ('sessions','archived_sessions') for p in (base/d).rglob('*.jsonl*') if p.name.endswith(('.jsonl','.jsonl.zst'))]
    with ThreadPoolExecutor(5) as ex: records=[r for batch in ex.map(load,sorted(paths)) for r in batch]
    def key(m):return (m['thread'],m['segment_first'],int(m['line']))
    check(sorted(key(m)for m,s in records)==sorted(map(key,messages)))
    return sorted(records,key=lambda r:(r[0]['utc'],key(r[0]))),seg

# Only an allow-list of symbols and mathematical labels. No TeX execution.
commands=set("""
boxed frac sqrt le qquad text theta rho mathrm alpha times mathcal color operatorname quad ge begin end sum pi eta Delta left right log rangle Phi oplus varepsilon lambda mid cos in rm mathbb ell kappa iff tfrac mu ne psi min partial longrightarrow pm max infty circ tau delta epsilon to ldots gamma dot beta int chi ln langle top phi leftrightarrow Gamma perp dagger bigl bigr nu nabla approx varphi underbrace cdot hbar mapsto longmapsto sigma exists neq forall geq longleftrightarrow leq sin downarrow Pr det Lambda varnothing big subseteq sim widehat equiv mathbf cap dim omega ker Downarrow prod Longleftrightarrow binom otimes setminus cosh Pi overline Omega bar zeta displaystyle Longrightarrow xrightarrow land liminf lor mathsf Vert rightarrow Sigma implies propto pmod lceil rceil square cdots lvert rvert sinh lfloor rfloor lim tag neg succeq xi exp arccos Theta substack sup Psi cup preceq Re mathrel tilde tanh widetilde ddot cong hline star simeq pr hat lVert rVert Rightarrow bmod Im tan subset bigoplus vdash limsup ll Updownarrow dfrac inf uparrow odot notin triangle varLambda subsetneq arctan succ deg sqcup ni mathfrak arcsin supsetneq gtrsim leftarrow bigcup arg hfill dots mathbin varpi aleph mathscr atop rightharpoonup dotsb nabla iff lbrace rbrace rmid times perp vphantom colon Vert vert xmapsto sim parallel nparallel S umul vareta implies iff partial neg prec thinspace div cdots equiv doteq uparrow emptyset mapsto wp iint iiint hom Hom chi zeta Big Bigl Bigr bigg biggl biggr Bigg Biggl Biggr underline overbrace vdots ddots cdots wedge vee Rightarrow Leftarrow Leftrightarrow hookrightarrow mathop over mathbin bot Box prime pmatrix circledast lnot sqsubseteq therefore because ddots overrightarrow vec pm mp xleftarrow sqcap intercal circledcirc bigotimes bigcap setminus mathbbm textstyle operatorname bf widecheck mathit stackrel clubsuit ni oiint oint mathring Hodge varTheta longleftarrow varepsilon upsilon Upsilon Xi mathnormal Gamma Delta Phi Omega Theta Psi varsigma check angle varkappa models diag rank iff tensor ket bra braket norm mathbf bigm mathord bmatrix smallmatrix aligned cases enspace
""".split())
words=set("""
aligned pmatrix bmatrix smallmatrix matrix vmatrix cases array align equation gather multline split rank diag for and the or if iff otherwise else true false span ker coker dim codim range null image graph min max inf sup lim arg det log sin cos tan arccos arcsin arctan exp mod gcd lcm lcm abs sum prod support supp tr trace Ric Ricci Sym Alt Im Re End Aut Hom Ext Gal Lie dist det grad curl div real argmax argmin minmax tanh cosh sinh var cov logit sgn sign prob sqrt round floor ceil rot diag diag rank floor map inv xor and ord mod cardinality card max min id ext int odd even even odd total bits bit width length cost source sink out cell mask key address phase offset shift cycle state pair triple label error strength term swap edge path cut boundary power response eigenvalue rate distance time step time copy noise memory baseline ratio loss gain charge binary otherness both neither isn field closure entropy cone overlap return kernel dual upper lower left right bulk fold receiver point mass radius angle parity order symmetry invariant contrast count number score ref norm partial delta gamma alpha beta epsilon lambda theta phi sigma omega kappa operator amplitude initial final unit unital time size qubit qubits spin bell pauli clifford schmidt hilbert bloch choi weyl majorana hadamard ising isometric orthogonal unitary type rank active inactive trace inner outer full fixed sum ideal actual linear signed unsigned high low new old all any nonzero zero minimum maximum effective eff avg mean frac const const opp raw fit abs cap pos neg obs pred base in out input output rest density sqrt floor independent inverse forward backward adj joint error norm min max test local global diff near far rep index top bottom dim nullity red blue bias mean std real imag geometric expected observed one two three four five six seven eight nine ten success fail failure pri priority str optimum opt gap set add mult shift new old set gain gap nats capacity projected projection steps qutrit qutrits nearest distinct pooled charges sign phase symmetry rectangle every optimal subject achievable uvab JIR itX ATP rev units recover change pmol versus identifiable rotations ninth measurement prediction unpaired inventory priority active inactive signed cone sign label channel input output usable winner actions loop keep pool scalar products polar radical detector effective rotations number exact perfect total threshold nonzero fraction joint physical stable trigonometric edge basis direction initial paths closure Hist Obs pH electric conductance pde ode cov var odd even pos neg mat vec bra ket row col lin exp aff res sum avg ret binary ternary scalar rate update separation energy sample weights weight scale axis rank parity bits target hidden visible true false add mix inf sup dot path cardinality max min zero finite loss max min form nonempty core closed ratio gain pure mixed constant exact sign char log dim dim vector matrix zero equal sat id split return kernel time cut admissible dependent divergence definite field right left fixed common normal positive negative tensor product pair square real complex positive extension residual survival conditional classical quantum equilibrium joint symmetric independent difference component rank affine partial unique null space basis block interaction movement CNOT NAND CHSH SO SU Sp GL PGL SVD MSE RMSE KL TV LHS RHS CP CPTP POVM GHZ QFT OR AND FPR TPR ID XOR EPR ZXX XYZ ZXY ABC bbs CDE xxy XXZX zzx XYX
""".lower().split())
# Only explicit mathematical environments, delimited expressions and short
# standalone relation lines. Offsets refer to the original message.
marked=re.compile(r'\\\[(?P<display>.*?)\\\]|\\\((?P<inline>.*?)\\\)|\$\$(?P<dollars>.*?)\$\$|(?<![\w\\$])\$(?P<dollar>[^\n$]{1,600})\$(?![\w$])|(?P<env>\\begin\{(?:align|equation|multline|gather)\*?\}.*?\\end\{(?:align|equation|multline|gather)\*?\})',re.S)
rel=re.compile(r'(?:[=≤≥≠≡≈∝∼≃≅≲≳⇔⇒↔→↦⊂⊃⊆⊇∈∉∋⊢∣⊥⊕⊗∑∏∫√⊙∧∨⊻∀∃∆∂∇∪∩]|[<>±×÷]|\bXOR\b|\\(?:frac|sqrt|leq?|geq?|neq?|equiv|approx|otimes|oplus|times|cdot|sum|prod|in|to|iff|implies|mapsto)\b)')
fenced=re.compile(r'(?ms)^[ \t]*(?:\x60{3,}|~{3,})[^\n]*\n.*?(?:^[ \t]*(?:\x60{3,}|~{3,})[^\n]*|\Z)')
ticks=re.compile(r'\x60([^\x60\n]{1,350})\x60')
skip=re.compile(r'(?i)(?:<\w[^>\n]{1,60}>|</\w|@\w|://|/Users/|/tmp/|/home/|/opt/|\.com\b|\.org\b|\.net\b|\b(?:token|credentials?|password|secret|bearer|oauth|api[_ -]?key|git|curl|sudo|python3?|node|cargo|import|returncode|exec_command|def|let|const|class|function|await)\b|(?:sk|ghp|github)[-_]\w{8,}|[A-Za-z0-9_-]{42,}|[0-9a-f]{20,}|(?:\d{1,3}\.){3}\d+|(?:\d{3}[-. ]?){2}\d{4}\b)')
rawcode=re.compile(r'(?i)(?:\b(?:tool_call|developer_message|user_message|function_call|call_id|tool_output|output_text|agent_turn|exec_command|apply_patch|response_item|system_prompt)\b|<subagent_|<environment_context|<permissions instructions|# AGENTS\.md|^<[^>]+>|^# Files mentioned|^# Context from my IDE|^# What governs|^These AGENTS|^# Obelisk v5|\{["\x27]\w+["\x27]:)')
mathchars=re.compile(r'''[A-Za-z0-9_\s+*/.,:;!?&()\[\]{}^~%|\\=<>−'°"{}'-]|[\u0370-\u03ff\u1d00-\u1dbf\u2070-\u209f\u2100-\u214f\u2190-\u22ff\u27c0-\u27ff\u2a00-\u2aff\U0001d400-\U0001d7ff²³¹½¼¾±×÷∞·⋆…′″‴∥‖⌊⌋⌈⌉⟨⟩−∘‾]''')
def safe(q,kind):
    if kind in ('tick','plain') and (q.count('|')>=3 or '**' in q or ' and ' in q or q.startswith('| ') or q.endswith(' |')):return False
    if q.endswith(chr(92)) or q.startswith('\\text{') and not rel.search(q):return False
    if not q or len(q)>1300 or q[0] in '=+@' or q.startswith(('--','-cmd')):return False
    if skip.search(q) or re.search(r'(?:[#\x60$]|\\\\[nt][a-zA-Z]+|//|/\*|/\.|\.[A-Za-z]{2,8}\b|\w+/\w+/\w+/\w+|(?:\w+-){3,}\w+|[A-Za-z0-9_-]{29,}|(?:\d{4}[- /]){2}\d{4}|[\[\{]\s*")',q):return False
    if mathchars.sub('',q):return False
    if q.count('{')!=q.count('}'):return False
    if any(c not in commands for c in re.findall(r'\\([A-Za-z]+)',q)):return False
    rest=re.sub(r'\\[A-Za-z]+',' ',q)
    if any(t.lower() not in words and not re.fullmatch(r'[IXYZ]{3,8}|[clr]{3,10}',t) for t in re.findall(r'[A-Za-z]{3,}',rest)):return False
    if not re.search(r'[a-zA-Zα-ωΑ-Ω0-9ℕℤℂℝ𝔽𝒫]',q):return False
    if re.fullmatch(r'[A-Za-z]{3,}',q) and not re.fullmatch('[IXYZ]{3,8}|JIR|uvab|bbs',q):return False
    if kind in ('plain','tick','dollar'):
        if not rel.search(q) or q.endswith(('=','=>',';','<','>')):return False
        if re.search(r'(?i)(?:!=|===|[a-zA-Z]{2,}_[a-zA-Z]{2,}_|^[-+] |(?:^| )(?:(?:if|the|at|on|by|and|as|an|to|in|is|of|or|so|for|it|no) )(?:[a-zA-Z] |[a-z]{2,}))',q): return False
        if re.fullmatch(r'[\d\s<>≤≥≈≠×+-]+',q) and not re.search(r'\d\s*[<>≤≥≈≠×]\s*\d',q):return False
        if '<' in q and '>' in q and re.search(r'<[a-z]+>',q):return False
    return True


def candidates(s):
    mask=list(s)
    def blank(a,b):
        mask[a:b]=['\n' if c=='\n' else ' ' for c in mask[a:b]]
    for x in fenced.finditer(s):blank(*x.span())
    for x in marked.finditer(''.join(mask)):
        yield x.lastgroup,*x.span(x.lastgroup)
        blank(*x.span())
    for x in ticks.finditer(''.join(mask)):
        if rel.search(x[1]):yield 'tick',*x.span(1)
        blank(*x.span())
    for x in re.finditer(r'(?m)^[^\n]+',''.join(mask)):
        t=x[0]
        if rel.search(t):
            text=t.strip(' \r\t*')
            if text and text in s[x.start():x.end()]:
                a=x.start()+t.index(text)
                yield 'plain',a,a+len(text)
def build(records,segments):
    stats=collections.defaultdict(collections.Counter)
    out=[]
    for m,s in records:
        g=m['group']; groups=[g,'all']
        if g=='v6' and m['utc']>'2026-12-13T03:48:29.000Z':groups+=['latest']
        def inc(key):
            for k in groups: stats[k][key]+=1
        inc('messages')
        original=s
        if m['role']=='final_answer':
            s=re.sub(r'(?m)^[^\n]*\{["\x27]path["\x27]:[^\n]*',lambda a:' '*len(a[0]),s)
        if rawcode.search(s):
            inc('wrapped'); continue
        s=s.split('<oai-mem-citation>')[0]
        if fenced.search(s): inc('fenced')
        lines=[-1]+[x.start() for x in re.finditer(r'\n',s)]
        here=0
        for kind,a,b in sorted(candidates(s),key=lambda x:x[1]):
            inc('candidates')
            typ='other' if kind in ('tick','plain') else 'marked'
            inc(typ)
            escaped=(kind in ('display','inline') and s[max(0,a-3):a-1]==chr(92)*2 or kind=='tick' and s[max(0,a-4):a-1]==chr(92)*3)
            if escaped and s[b-1:b]==chr(92):b-=1
            t=s[a:b]
            a+=len(t)-len(t.lstrip()); b-=len(t)-len(t.rstrip())
            q=' '.join(s[a:b].split())
            if escaped:q=q.replace(chr(92)*2,chr(92))
            if not safe(q,kind):
                inc(typ+'_rejected');continue
            check(s[a:b]==original[a:b])
            if q.startswith('-'): q='−'+q[1:]
            atom=bool(re.fullmatch(r'(?:[+-]?[0-9]+(?:\.[0-9]+)?|[a-zA-Z]|\\[A-Za-z]+|[α-ωΑ-Ω])',q))
            if atom: inc('atom')
            inc('kept');inc(typ+'_kept');here+=1
            out.append([g,m['thread'],m['segment_first'],m['line'],m['utc'],m['role'],m['sha256'],bisect_right(lines,a),a,b,kind+('_escaped' if escaped else ''),int(atom),sha(q),q])
        inc('represented' if here else 'none')
    return out,stats
header='group thread segment_first line utc role message_sha256 local_line start end notation atom expression_sha256 expression'.split()
def as_tsv(out):
    import io
    buf=io.StringIO(newline='')
    w=csv.writer(buf,delimiter='\t',lineterminator='\n')
    w.writerow(header);w.writerows(out)
    return buf.getvalue()

def summary(records,seg,out,stats,digest):
    S='''# Mathematical expressions in the indexed messages

The source is the v2, v3, v5 and v6 subset of **public.tsv** through December 12, 2026 at 23:07:25.314 Chicago time. The last interval starts strictly after 21:48:29. It is included in v6. Every listed message passed its timestamp, role, character length and SHA-256 checks. The formula index excludes the compiling family. Unrelated and reference groups are outside this index.

| Workspace | Messages | Excluded wrappers | Other messages without a retained expression | Messages represented | Marked retained | Marked rejected | Other retained | Other rejected | All retained | Simple atoms | Distinct normalized strings |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
'''
    for group in ('v2','v3','v5','v6','all','latest'):
        q=stats[group]
        n=len({x[-1] for x in out if group=='all' or x[0]==group or group=='latest' and x[4]>'2026-12-13T03:48:29.000Z' and x[0]=='v6'})
        S+='| '+group+' | '+' | '.join(f'{q[c]:,}' for c in 'messages wrapped none represented marked_kept marked_rejected other_kept other_rejected kept atom'.split())+f' | {n:,} |\n'
        check(q['messages']==q['wrapped']+q['none']+q['represented'] and q['kept']==q['marked_kept']+q['other_kept'])
    keys={(m['thread'],m['segment_first']) for m,s in records}
    source=[seg[k] for k in keys]
    number=lambda c:sum(int(r[c]) for r in source)
    S+=f'''
{len(source):,} of the {len(seg):,} inventory segments supplied messages. Of those supplying messages, {number("zstd"):,} were listed as Zstandard compressed and {number("archived"):,} in the archived directory. The legacy duplicate adds no dialogue. The extractor screened {stats["all"]["candidates"]:,} candidate spans. It removed fenced material from {stats["all"]["fenced"]} scanned messages before detection.

**What counts.** Marked expressions use TeX math brackets, parentheses, dollar delimiters or selected equation environments. Other candidates are standalone lines and backtick spans with mathematical relations or symbols. The lexical filter allows a restricted set of math commands, labels and characters. It discards suspected paths, contact details, serialized content, source code and unsupported notation. Whole messages with context wrappers or tool-like text are skipped. File annotations in answers and memory citations are removed. The filter does not infer formulas from prose, extract attachments or treat every code block as mathematics. Unbalanced delimiters, unfamiliar notation, surrounding prose, equations embedded in tables and symbols in code can be missed. Counts of rejected candidates include nonmathematical fragments.

Each row is one occurrence. A simple number, single letter or isolated TeX command can be a marked atom. Repeated and inherited messages retain their separate locators. A distinct spelling need not represent a distinct mathematical object. This index includes hypotheses, counterexamples and corrected claims. A match confers no proof status.

**Locating a row.** Join thread, segment_first and line to the public inventory. Line and local_line count from one in the rollout and the trimmed message respectively. Start and end form a zero-based, half-open Unicode character range in that message. The message digest covers the original trimmed body. The expression digest covers UTF-8 text after removing delimiters, collapsing whitespace and converting a leading ASCII hyphen to a mathematical minus. For notation ending in _escaped, one layer of doubled backslashes is removed. The resulting strings are data and should be read as plain text.

**Replay.** Run python3 -B replay.py from this directory on the original machine. Python 3.9 or later and zstd are required. The script looks beside itself and in the neighboring history directory for the two source inventories. Use --history DIR to select another location and --codex DIR to select the local rollout root. The default run reconstructs both files in memory and compares bytes. Only --write writes formulas.tsv and Coverage.md here.

SHA-256 of formulas.tsv is **{digest}**.
'''
    return S
if __name__=='__main__':
    args=argparse.ArgumentParser(description=__doc__)
    args.add_argument('--history',type=Path,default=next((d for d in [HERE,HERE.parent,HERE.parent/'history'] if (d/'public.tsv').exists()),HERE))
    args.add_argument('--codex',type=Path,default=Path.home()/'.codex')
    args.add_argument('--write',action='store_true')
    opts=args.parse_args()
    records,segments=corpus(opts.history,opts.codex)
    out,stats=build(records,segments)
    t=as_tsv(out)
    doc=summary(records,segments,out,stats,sha(t))
    for name,value in [('formulas.tsv',t),('Coverage.md',doc)]:
        p=HERE/name
        if opts.write:p.write_bytes(value.encode())
        check(p.read_bytes()==value.encode())
    print('Verified',len(records),'messages',len(out),'occurrences',len(set(x[-1]for x in out)),'distinct expressions',sha(t))
