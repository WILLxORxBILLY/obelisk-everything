import re
RULES=[
('Conversations and recovery',r'recovery-MASTER|recovery-additions|/conversation|/sessions$|Downloads/?$|older-index|exports-obelisk|claude-science-obelisk|session-export|repo-Obelisk_real|recovery-2026|Recovery-Export|recovery-export|Grand-Recovery|session-|local/\.codex|supplement/\.codex'),
('.obl language',r'\bobl[-_]|obl-foundations|/[Ll]anguage|language-|word-|silent-seed|system-design|rust-lean|house-29203|fundamental-9d|four-distinctions|port-contact|expression_session|session_c_0b90'),
('P vs NP and computation cost',r'pnp|hc4|complexity|Complexity|execution|Execution|Computation|computation|odd-routing|bsd-|riemann'),
('Outside open problems and papers',r'v6-wt/(prior-art)|em-|em_p7|open-probs|24cell|dhr|resolvability|fermionic|info_degradable|pauli_quadrics|phantom|qldpc|quadratic_ecc|sporadic|fourth.moment|lane\d|lowrank|closure$|corner|entangled-d4|one-dimensional-span|c76|session_complete_dossier|wave8|v7-ship|palomar|paper|b03a|frontier-|programs|alpha-traj|obelisk-(audit|coverage|final|integrated|ios|results|revised|reductions|foundations-recheck)|Pass62|public-record-magic|seven-mode|Seven-Mode|higher-frontier|local-paper|cone3d|echo-rigid|beta-spec|multi-cut|frontier'),
('Gravity and charge',r'gravity|[Cc]harge|Focusing|curvature|Curvature'),
('Memory, records and recovery of information',r'memor|Memor|record|Record|recover|Recover|replay|Replay|Copying|Duplication|Transfer|Histor|histor|readout|receipt|retain|cutoff|persist|Persist|Visib|visib'),
('Otherness and first principles',r'[Oo]ther|one-law|One-Exchange|a-theorem|A-Theorem|axiom|inevit|origin|distinction|minimal|Minimal|irreducib|forc|third|Third|unify|native|metric-free|combinatorial|xor|tonight|invariant|generated|necessity|common-|Common-Cut|foundation|Foundation'),
('Exchange, witnesses and observers',r'[Ee]xchange|witness|Witness|encounter|Encounter|observer|Observer|probe|Probe|contact|recipro|Recipro|interact|particip|relation|Relation|compos|Compos|Reversal|Reversib|reverse|Reverse|parity|Parity|disagree|query|Query|Question|question|admiss|admission|return|Return|reuse|Reuse|seed|clock|Clock|port|echo|consequence|Consequence|order|light|local-boundary|boundary|fusion|transport|Turn|turn|orbit|sign|Sign|entropy|continu|Continu|identity|Identity|formation|enact'),
('Whole-picture notes and reviews',r'[Ss]ynth|[Gg]rand|whole|weave|Weave|atlas|board|review|audit|Audit|concord|map|survey|Survey|Orientation|orientation|live|verbatim|assess|Observatory|observatory|BlindSpots|Five-01|arc-|blueprint|missing|conscious|Falsif|coverage'),
('Meridian and wider ideas',r'meridian'),
]
def topic(u,t=''):
    u=u.replace('20261222-','')
    top=u.split('/')[0]
    if top=='observatory-context-NOT-AUTHORITATIVE': return 'Observatory (background only)'
    if top=='repo-meridian': return 'Meridian and wider ideas'
    if top in('repo-obelisk-theory','repo-obelisk-v3','repo-obelisk-v4','repo-obelisk-v5','repo-obelisk-public','repo-oblsk3d','repo-quantum-obelisk'): return 'Earlier versions of the model'
    if top=='repo-oblsk': return '.obl language'
    if top=='this-mac': return 'Lean proof base (v6 to v7)' if 'claude-science' in u or 'five-paths' in u or u.endswith('downloads/obelisk-handoff.zip') else 'Earlier versions of the model'
    if top=='repo-obelisk-v6': return 'Lean proof base (v6 to v7)'
    if top=='repo-obelisk-obl-foundations': return '.obl language'
    if 'worktree/' in u and re.search(r'worktree/(GrandRead|GrandFinal|Grand150|ActiveObservatory|Five-01a289a3|Observatory-01a289a3|house-29203|concordance-full-29078|whole-board-01a290db|ground-29078)$',u) or re.search(r'research-20261220/(Pass62|BlindSpots62|sources/later-versions)',u): return 'Observatory (background only)'
    leaf=u.split('worktree/')[-1] if 'worktree/' in u else u.split('v6-wt/')[-1] if 'v6-wt/' in u else u
    if 'sources/packets' in u or 'sources/recovered' in u or 'local/Documents' in u: return 'Earlier versions of the model'
    if leaf in ('chatgpt-intake','operational-transgression','priority1-closures') or 'local/Developer' in u: return 'Lean proof base (v6 to v7)'
    if re.search(r'obelisk-(core|local|self)|Obelisk-(Core|Local-1)',leaf): return 'Apps and local tools'
    for n,p in RULES:
        if re.search(p,leaf): return n
    for n,p in RULES[2:9]:
        if t and re.search(p,t): return n
    return 'Not sorted by topic yet'
