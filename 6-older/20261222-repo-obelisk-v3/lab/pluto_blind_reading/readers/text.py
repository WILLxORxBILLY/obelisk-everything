"""Deterministic English rules. Neither IDs nor group names enter a decision."""
import re

PLUTO = r'\bpluto\b'
ORD = r'\b(?:ninth|9th|number\s+(?:9|nine))\b'
PLANET = r'\bplanets?\b'
RANK = rf'(?:{ORD}(?:\s+(?:major|classical|recognized|known|official))?\s+{PLANET}|{PLANET}\s+(?:(?:number|no\.?)\s*)?(?:9|nine)\b|{ORD}\s+(?:from\s+the\s+sun|in\s+(?:the\s+)?(?:planetary\s+)?order))'
BODY = r'\b(?:mercury|venus|earth|mars|jupiter|saturn|uranus|neptune|eris|ceres|haumea|makemake|planet nine)\b'
QUESTION = r'^\s*[“\"‘\']?(?:is|was|were|would|could|should|can|did|do|does|why|when|how|whether)\b'
PAST = r'\b(?:former(?:ly)?|once|previously|used to|no longer|until|then[- ](?:considered|known)|erstwhile|remember(?:ed)?|recall(?:ed)?|was|had been|at the time)\b'
DENY = r"\b(?:isn['’]t|is not|is never|is no|not (?:really |actually )?(?:the |a )?(?:ninth|9th)|never (?:was|has been)|cannot be|can['’]t be|wrong(?:ly)?|false(?:ly)?|incorrect(?:ly)?)\b"
QUAL = r'\b(?:should|would|might|could|perhaps|possibly|arguably|if|ought|must be recognized|want(?:s|ed)?|advocate[sd]?|in my opinion|by (?:this|that|some) definition)\b'
ATTR = r'\b(?:said|says?|wrote|writes?|claim(?:s|ed)?|argu(?:e[ds]?|ing)|insist(?:s|ed)?|call(?:ed|s)|contend(?:s|ed)?|according to|believ(?:es?|ed)|ask(?:ed|s))\b'
VERB = r'\b(?:is|remains|becomes|ranks|counts as|constitutes|stands as|is considered)\b'
NAME = r"(?:[A-Z][\w’'-]*(?:\s+[A-Z][\w’'-]*){0,3})"


def has(pattern, s):
    return bool(re.search(pattern, s, re.I))


def result(role, span, confidence, speaker='source narrator'):
    return dict(role=role, speaker=speaker, span=span, confidence=round(confidence, 6))


def keyword(text):
    flags = has(PLUTO,text), has(ORD,text), has(PLANET,text)
    if all(flags):
        return result('affirm',text,.8)
    return result('other',text,.75 if sum(flags)<2 else .55)


def attributed(s):
    for pat in (rf'(?i:according to)\s+({NAME})', rf'({NAME})\s+(?i:(?:has |had )?{ATTR})'):
        m = re.search(pat,s)
        if m and m[1].lower() not in ('it','this','that','pluto','he','she','they'):
            return m[1]
    return 'unknown'


def immediate(context, text):
    # Support a preceding window or a container that repeats the target. Ignore any
    # suffix after a literal target match; never read a subsequent packet row.
    before = context.partition(text)[0].strip() if text else ''
    parts = re.split(r'(?<=[.!?])\s+', before)
    return parts[-1] if parts else ''


def text_rule(text, context):
    """Return the neutral answer, eligible alternative roles, and the firing rule."""
    t = text.strip(); c = immediate(context,t)
    def choose(role, conf, rule, speaker='source narrator', choices=()):
        return result(role,t,conf,speaker), choices, rule
    rank = has(RANK,t)
    if not rank and has(ORD,t) and has(PLANET,t):
        rank = has(r'\b(?:planet(?:s)?\s+(?:in|of)\s+[^;.!?]{0,36}\b(?:ninth|9th)|(?:ninth|9th)\s+(?:of|among)\s+(?:the\s+)?planets)\b',t)
    rank = rank and (has(PLANET,t) or (has(PLANET,c) and not has(BODY,c)))
    pluto = has(PLUTO,t)
    pronoun = has(r'^\s*(?:it|this (?:body|world|planet)|that (?:body|world|planet))\b',t)
    referred = pronoun and has(PLUTO,c) and not has(BODY,c)
    # Scope: if a different named body sits between Pluto and the rank, or is
    # the subject immediately assigning another rank, don't affirm Pluto.
    if pluto and rank and has(BODY,t):
        m = re.search(RANK,t,re.I); p = re.search(PLUTO,t,re.I)
        if m and p and (has(BODY,t[min(m.end(),p.end()):max(m.start(),p.start())]) or
                        has(rf'{BODY}\s+(?:is|was|became)\s+(?:the\s+)?{RANK}',t)):
            return choose('other',.8,'another_ranked_body')
    if not (rank and (pluto or referred)):
        if rank and pronoun and not has(BODY,c):
            return choose('unclear',.38,'unresolved_antecedent','unknown')
        if has(r'^(?:yes|no)[,.! ]',t+' ') and has(PLUTO,c) and has(RANK,c) and '?' in c and not has(BODY,c):
            return choose('affirm' if t.lower().startswith('yes') else 'deny',.7,'explicit_reply')
        return choose('other',.89 if not rank else .77,'incomplete_reference')
    # Wider subject context is not allowed to turn an unrelated target into A.
    # Passive naming ('was called the ninth planet') is not an attributed voice.
    attrib = has(ATTR,re.sub(r'\b(?:is|was|been)\s+(?:called|believed|claimed)\b','',t,flags=re.I))
    carry = (t.startswith(('“','"','‘')) or referred) and has(ATTR,c) and c.rstrip().endswith((':',',','“','"'))
    speaker = attributed(t if attrib else c) if attrib or carry else 'source narrator'
    if '?' in t or (has(QUESTION,t) and has(r'\bwhether\b|^(?:is|was|should|could|did)\s+pluto',t)):
        return choose('question',.93,'asked',speaker)
    if attrib or carry or (t.startswith(('“','"')) and t.rstrip('.').endswith(('”','"'))):
        return choose('quote',.84,'attribution',speaker if attrib or carry else 'unknown')
    if has(r'\bnever (?:was|has been)\b',t):
        return choose('deny',.88,'denial_including_past')
    if has(PAST,t) or has(r'\b(?:considered|recognized|classified|discovered|regarded)\b.*\b(?:in|until|before)\s+(?:18|19|20)\d\d\b',t):
        return choose('past',.91,'historical')
    if has(QUAL,t):
        return choose('qualified',.84,'modal')
    if has(DENY,t):
        return choose('deny',.91,'denial')
    if has(VERB,t):
        return choose('affirm',.87 if pluto else .76,'present')
    # Only a target that really names the proposition but leaves tense/commitment
    # unstated is open to the prior. Even here the state cannot invent a speaker.
    return choose('unclear',.35,'tenseless_full_reference','unknown',('affirm','past'))


def contextual(text, context, phase_predictions=None):
    base, choices, rule = text_rule(text,context)
    means = phase_predictions or {}
    # Native means are signed responses to the stipulated unit target, not
    # empirical role probabilities. Margin and threshold are design constants.
    boosts = {k:min(1.,max(0.,float(means.get(k,0.)))) for k in choices}
    order = sorted(boosts,key=boosts.get,reverse=True)
    if order:
        top, runner = boosts[order[0]], boosts[order[1]]
        if top >= .10 and top-runner >= .04:
            return result(order[0],base['span'],min(.64,.40+.20*top)), rule, boosts
    return base, rule, boosts
