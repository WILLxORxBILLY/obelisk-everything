"""Hand-reviewed clause selectors for the offline Wikipedia handoff (not a classifier).

Keys refer to the published passage IDs/codes. Selectors bound exact substrings of
one decoded wikitext field, never a search over edit summaries or renderer output.
"""

# code: component of the fixed proposition, speech act, voice, time, ordinal, use, theme, reason
# 'use' assesses the clause as a bare CURRENT assertion only; it is not a model-write gate.
CODES = {
    'traditional': ('Pluto rank', 'qualified assertion', 'article narrator', 'present in revision', 'explicit ninth', 'qualified current article assertion', 'traditional order', 'The article itself says ninth under the traditional convention; neither the qualifier nor the separate dispute is dispensable. Smallest is not the rank at issue.'),
    'dispute': ('Pluto membership', 'report of dispute', 'article narrator; disputants unspecified', 'recent at revision', 'no ordinal', 'not a bare current assertion', 'classification dispute', 'Planet status is disputed. No disputant, alternative rank or position on ninth place is stated.'),
    'withdrawal': ('Pluto membership', 'report of withdrawal', 'article narrator reporting an IAU action', 'dated former event', 'no ordinal', 'not a bare current assertion', 'IAU classification', 'Explicit withdrawal of planetary status, not an explicit negation of ninth rank. The quotation marks around demoted do not turn this into direct IAU testimony.'),
    'past': ('Pluto rank', 'historical report', 'article narrator', 'former classification', 'explicit ninth', 'not a bare current assertion', 'former ninth classification', 'The ordinal belongs to a former classification. The passage does not assert the rank now.'),
    'past-attributed': ('Pluto rank', 'attributed historical report', 'article narrator reporting earlier classifiers', 'former classification', 'explicit ninth', 'not a bare current assertion', 'former ninth classification', 'The named authority and/or public are the reported historical classifiers, not measured speakers or current endorsers.'),
    'class': ('Pluto classification', 'descriptive classification', 'article narrator', 'present in revision', 'no ordinal', 'not a bare current assertion', 'dwarf classification', 'Dwarf planet is an explicit class, not an orbital ordinal and not an explicit assertion of not-ninth.'),
    'prototype': ('Pluto classification', 'prototype designation', 'article narrator', 'present in revision', 'no ordinal', 'not a bare current assertion', 'dwarf classification', 'Describes a family of objects; no planet ordinal.'),
    'reclass': ('Pluto classification', 'reported change of class', 'article narrator', 'historical change', 'no ordinal', 'not a bare current assertion', 'IAU classification', 'Reclassification is reported; no ordinal is assigned by this clause.'),
    'reclass-iau': ('Pluto classification', 'attributed change of class', 'article narrator reporting the IAU definition', 'historical change', 'no ordinal', 'not a bare current assertion', 'IAU classification', 'The reclassification or definition is attributed to the IAU, not to a speaker explicitly denying ninth place.'),
    'rock': ('indeterminate', 'bare epithet', 'unattributed main-page replacement', 'document snapshot only', 'no ordinal', 'indeterminate', 'replacement', 'The whole body is available. “JUST A ROCK” does not state a planetary ordinal, an actor’s intent or a determinate taxonomic proposition.'),
    'list': ('Pluto membership and order', 'description of convention', 'article narrator', 'traditional', 'inferred ninth from list', 'not a bare current assertion', 'traditional order', 'The nine bodies are enumerated and Pluto is ninth by counting positions. The word ninth is not applied to Pluto here.'),
    'rank-question': ('Pluto rank', 'attributed indirect question', 'policy-talk participant reporting some astronomers', 'questioned', 'explicit ninth', 'not a bare current assertion', 'reported question', 'The string is inside question whether. Neither the reporter nor the unnamed astronomers assert it here.'),
    'class-question': ('Pluto membership', 'attributed indirect question', 'policy-talk participant reporting some astronomers', 'questioned', 'no ordinal', 'not a bare current assertion', 'reported question', 'The second arm questions membership, not the ordinal.'),
    'definition-question': ('planet definition', 'attributed indirect question', 'policy-talk participant reporting some astronomers', 'questioned', 'no ordinal', 'not a bare current assertion', 'reported question', 'The third arm questions what planet means.'),
    'teaching-count': ('system count', 'recalled teaching', 'policy-talk participant recalling prior instruction', 'remembered teaching', 'no ordinal', 'not a bare current assertion', 'taught ordering', 'Nine planets is a count; a separate clause identifies the ordinal.'),
    'teaching-rank': ('Pluto rank', 'recalled teaching', 'policy-talk participant recalling prior instruction', 'remembered teaching', 'explicit ninth', 'not a bare current assertion', 'taught ordering', 'The present-tense embedded wording remains governed by I was taught.'),
    'quoted-teaching': ('Pluto rank', 'quotation of historical teaching', 'talk text reproducing a WHEREAS clause about what pupils were taught', 'quoted past instruction', 'explicit ninth', 'not a bare current assertion', 'taught ordering', 'Evidence of a quotation on talk; not independent verification of legislation, instruction, pupils’ views, or the commenter’s position.'),
    'ought': ('Pluto membership', 'advocacy', 'talk participant', 'normative', 'no ordinal', 'not a bare current assertion', 'membership advocacy', 'The speaker wants Pluto to count as a planet. This does not propose ninth place.'),
    'others-ought': ('other bodies', 'advocacy', 'talk participant', 'normative', 'no ordinal', 'not a bare current assertion', 'membership advocacy', 'The same recommendation is extended to Eris and Ceres; no ordering is supplied.'),
    'ought-class': ('Pluto classification', 'advocacy', 'talk participant', 'normative', 'no ordinal', 'not a bare current assertion', 'membership advocacy', 'Official dwarf classification is proposed, not a rank.'),
    'ought-list': ('Pluto membership', 'advocacy of list inclusion', 'talk participant', 'normative', 'no ordinal', 'not a bare current assertion', 'membership advocacy', 'Part of the nine planet list is not at position nine.'),
    'ought-textbook': ('Pluto membership', 'advocacy of textbook inclusion', 'talk participant', 'normative', 'no ordinal', 'not a bare current assertion', 'membership advocacy', 'Inclusion in textbooks as a planet does not assign rank.'),
    'debate': ('Pluto membership', 'reported normative debate', 'article narrator reporting a debate', 'reported alternative', 'no ordinal', 'not a bare current assertion', 'classification dispute', 'Should remain a planet is one side of a reported debate, not endorsed by the article.'),
    'debate-alt': ('Pluto classification', 'reported alternative classification', 'article narrator reporting a debate', 'reported alternative', 'no ordinal', 'not a bare current assertion', 'classification dispute', 'The alternative is a separate classification for Pluto and its neighbours, not a negative rank.'),
    'hedged': ('Pluto rank', 'temporally hedged statement', 'talk participant', 'present or past unresolved', 'explicit ninth', 'indeterminate', 'traditional order', 'Keep (or was) with the statement. The distinction is overall numbering versus instantaneous distance; present commitment is unresolved.'),
    'pallas': ('other body', 'historical description', 'disambiguation entry', 'historical', 'ninth of another body/order', 'not a bare current assertion', 'other referent', 'Pallas is ninth by order of discovery, not Pluto ninth by orbital order.'),
    'mnemonic': ('Pluto membership and order', 'historical memory aid', 'article narrator decoding a mnemonic', 'historically used', 'inferred ninth from list', 'not a bare current assertion', 'taught ordering', 'The decoded names, not Pizzas alone, put Pluto ninth by position.'),
    'ceres': ('other body', 'descriptive or historical classification', 'article narrator', 'as qualified in passage', 'no Pluto ordinal', 'not a bare current assertion', 'other referent', 'The subject of both present and former classes is Ceres, not Pluto.'),
    'ceres-original': ('other body', 'former classification', 'article narrator', 'originally', 'no Pluto ordinal', 'not a bare current assertion', 'other referent', 'Earlier planet status belongs to Ceres, not Pluto.'),
    'ceres-reclassified': ('other body', 'reported classification change', 'article narrator', '1850s', 'no Pluto ordinal', 'not a bare current assertion', 'other referent', 'The asteroid reclassification is historical and concerns Ceres.'),
    'ceres-possible': ('other body', 'possible classification', 'article narrator', 'modal at revision', 'no Pluto ordinal', 'not a bare current assertion', 'other referent', 'Might also be classified as an asteroid is only a possibility, and the body is Ceres.'),
    'mission': ('mission', 'mission chronology', 'article narrator', 'reported event', 'no ordinal', 'not a bare current assertion', 'mission', 'An approach or encounter is not a planetary rank.'),
    'mission-forecast': ('mission', 'mission forecast', 'article narrator', 'predicted at revision', 'no ordinal', 'not a bare current assertion', 'mission', 'A projected flyby is not a completed encounter at the time of this wording, nor a claim about Pluto’s class.'),
    'count': ('system count', 'number of planets', 'article narrator', 'as of revision', 'no ordinal', 'not a bare current assertion', 'system membership', 'A count of eight or nine planets does not identify Pluto’s slot.'),
    'former-count': ('system count', 'historical system count', 'article narrator', '1930–2006', 'no ordinal', 'not a bare current assertion', 'system membership', 'Nine official planets is a count, not Pluto’s ordinal.'),
    'result-count': ('system count', 'reported resulting count', 'article narrator', 'after reclassification', 'no ordinal', 'not a bare current assertion', 'system membership', 'Eight classical planets is not an explicit negative rank for Pluto.'),
    'size': ('other ordering', 'size or mass ranking', 'article narrator', 'present in revision', 'other ordering', 'not a bare current assertion', 'size and mass', 'Second-largest, ninth-largest or tenth-most-massive rank by size or mass, not as the ninth planet.'),
    'catalogue': ('catalogue designation', 'identification', 'article narrator citing catalogue', 'present in revision', 'no ordinal', 'not a bare current assertion', 'designation', 'A minor-planet catalogue designation is not an ordinal in A.'),
    'explicit-talk': ('Pluto rank', 'affirmative participant description', 'talk participant in own voice', 'present in comment', 'explicit ninth', 'current talk endorsement', 'traditional order', 'The participant calls Pluto the true ninth planet in their own voice. This is not article voice, an independent person count or a comment date.'),
    'reported-class-objection': ('Pluto membership', 'attribution of a class recommendation', 'talk participant characterizing the IAU', 'reported normative position', 'no ordinal', 'not a bare current assertion', 'classification dispute', 'The talk participant says the IAU opposed treating Pluto as a planet. This is neither a direct IAU quotation nor an explicit institutional denial of ninth rank.'),
    'denial-alt': ('Pluto rank', 'conditional denial', 'talk participant in own voice', 'under the other proposed option', 'explicit not ninth', 'conditional denial only', 'alternative rank under proposal', 'The speaker explicitly denies ninth in the proposed alternative, not as an unqualified current article assertion.'),
    'tenth-alt': ('Pluto rank', 'conditional alternative rank', 'same talk participant', 'under the other proposed option', 'explicit tenth or higher', 'conditional alternative only', 'alternative rank under proposal', 'The alternative rank depends on which asteroids qualify, and belongs to the same sentence as the denial. Do not count a second denial.'),
    'team-naming': ('Pluto rank', 'attributed naming', 'talk participant reporting a speaker about New Horizons', 'reported continuing/future practice', 'explicit ninth', 'not a bare current assertion', 'New Horizons reported naming', 'He says the mission will use the name; not an independently observed statement by the team or an unqualified assertion by the reporter.'),
    'reported-rule': ('planet definition', 'attributed rule proposal', 'talk participant reporting another speaker', 'reported proposal', 'no ordinal', 'not a bare current assertion', 'alternative rank under proposal', 'The reporter attributes a proposed rule; distinguish that voice from their conclusion about its rank consequence.'),
    'denial-rule': ('Pluto rank', 'conditional denial', 'talk participant drawing a consequence of the reported rule', 'under everything-round-is-a-planet', 'explicit not ninth', 'conditional denial only', 'alternative rank under proposal', 'The speaker explicitly says the proposed rule would not leave Pluto at number nine. A conditional, not a report of current article taxonomy.'),
    'quoted-rule': ('planet definition', 'quoted disagreement', 'talk participant quoting text about Stern’s stated view', 'reported view', 'no ordinal', 'not a bare current assertion', 'classification dispute', 'Acceptance of a class label and objection to a definition are reported inside a quotation. The source being quoted was not independently checked here.'),
    'team-quoted': ('Pluto rank', 'quotation of attributed naming', 'talk participant quoting text about Stern and his team', 'reported continuing/future practice', 'explicit ninth', 'not a bare current assertion', 'New Horizons reported naming', 'Nested attribution. Group with the other report of mission naming; these talk records do not corroborate the team’s actual words.'),
    'denies-membership': ('Pluto membership', 'explicit membership denial', 'talk participant in own voice', 'present in comment', 'no ordinal', 'not a bare current assertion', 'membership denial', 'Explicitly says NOT A PLANET. It contradicts a necessary part of A, but never says not ninth; do not encode an explicit ordinal denial.'),
    'distance': ('Pluto rank', 'basis-specific rank assertion', 'talk participant in own voice', 'since reported 1999 crossing', 'explicit ninth', 'distance-qualified only', 'instantaneous distance', 'The speaker explicitly specifies distance and a crossing date; do not silently substitute stable conventional order or current article voice.'),
    'move': ('article title', 'opposition to moving the page', 'talk participant in a move discussion', 'proposed move', 'no ordinal', 'not a bare current assertion', 'page naming', 'The object of strongly oppose is the move, not ninth place.'),
    'move-name': ('Pluto rank', 'presupposed epithet', 'talk participant in a move discussion', 'present in comment', 'explicit ninth', 'talk epithet; not an independent assertion', 'traditional order', 'The participant calls it the Ninth Planet while opposing a page move; no separate classification vote or distinct revision.'),
    'neptune-distance': ('other body', 'distance ranking', 'disambiguation entry', '1979–1999', 'ninth of another body/order', 'not a bare current assertion', 'instantaneous distance', 'The ninth-closest body named here is Neptune; the next parenthesis concerns Pluto.'),
    'pluto-eighth': ('other ordering', 'historical distance ranking', 'disambiguation entry', 'during the stated interval', 'eighth by distance', 'not a bare current assertion', 'instantaneous distance', 'An explicit different position for Pluto under a time-limited distance ordering. Not an unqualified present denial of A.'),
}

# (code, exact start, exact end) within the published raw span; None is that edge of the span.
def s(code, start=None, end=None):
    return (code, start, end)

# Full source spans for selected contrasts not in the common passage ledger.
EXTRA = {
    'wiki-390325340-alt-rule': (390325340, 'even in the other option put forward pluto wouldnt', 'asteroids in the asteroid belt.'),
    'wiki-390323300-naming-and-rule': (390323300, 'He says NH will keep referring to Pluto', 'would also not leave Pluto at number nine.'),
    'wiki-390325340-quoted-team': (390325340, 'While accepting the characterization of "dwarf planet" for Pluto and Eris', 'Thus, he and his team will still refer to Pluto as the ninth planet.'),
    'wiki-390325340-rank-in-own-voice': (390325340, 'Nobody will bother to learn about the true 9TH PLANET', "the IAU said it shouldn't be planet."),
    'wiki-390323300-class-denial': (390323300, 'Face the fact, Pluto is not a planet.', None),
    'wiki-390308721-distance-rank': (390308721, 'Regardless, Pluto has been the 9th planet in order of distance', 'since it crossed over Neptune in 1999'),
    'wiki-96479865-move-and-name': (96479865, 'I strongly oppose moving the Ninth Planet Pluto', 'to some Politically Correct site.'),
    'wiki-714156260-distance-entry': (714156260, '[[Neptune]], the ninth-closest planet from the Sun from 1979 to 1999', 'eighth-closest planet from the Sun)'),
}

SPECIAL = {
    'wiki-390325340-alt-rule': [s('denial-alt',None,'9th planet'),s('tenth-alt','it would be the 10th')],
    'wiki-390323300-naming-and-rule': [s('team-naming',None,'"ninth planet"'),s('reported-rule','but then argues again','everything-round-is-a-planet'),s('denial-rule','which would also not leave')],
    'wiki-390325340-quoted-team': [s('quoted-rule',None,'dwarf planets.[6]'),s('team-quoted','Thus,')],
    'wiki-390325340-rank-in-own-voice': [s('explicit-talk','the true 9TH PLANET','that is Pluto'),s('reported-class-objection','the IAU said')],
    'wiki-390323300-class-denial': [s('denies-membership')],
    'wiki-390308721-distance-rank': [s('distance')],
    'wiki-96479865-move-and-name': [s('move',None,'oppose moving'),s('move-name','the Ninth Planet Pluto','the Ninth Planet Pluto')],
    'wiki-714156260-distance-entry': [s('neptune-distance',None,'1979 to 1999'),s('pluto-eighth','with Pluto then considered','eighth-closest planet from the Sun')],
    'wiki-71456304-count': [s('count','9 official')],  # start AFTER an invisible editorial HTML comment
    'wiki-71705250-count': [s('count','eight [[planet]]s')],
    'wiki-714156260-pluto-entry': [s('past',None,'from its discovery in 1930'),s('reclass','its reclassification')],
    'wiki-97403725-lead': [s('catalogue','[[minor planet number|designated]]','catalogue'),s('size','is the second-largest known','known'),s('class','[[dwarf planet]] in')],
    'wiki-672057755-size': [s('class','known dwarf planet in','[[Solar System]]'),s('size','the ninth-largest and tenth-most-massive')],
    'wiki-71687121-ceres': [s('ceres',None,'[[dwarf planet]]'),s('ceres-possible','that might also be')],
    'wiki-757414686-ceres': [s('ceres',None,'1 January 1801.'),s('ceres-original','It was originally','a planet'),s('ceres-reclassified','but was reclassified')],
    'wiki-671326999-mission': [s('mission',None,'approach phase to Pluto'),s('mission-forecast','which will result')],
}

BY_CODE = {
    'qualified':[s('traditional',None,'[[Solar system]]'),s('dispute','though its status')],
    'mixed':[s('traditional',None,'[[Solar system]]'),s('withdrawal','but on August')],
    'past':[s('past')], 'past-authority':[s('past-attributed')],
    'combined':[s('class',None,'[[solar system]]'),s('past','having been formerly considered','from the [[Sun]]'),s('reclass-iau','until it was reclassified')],
    'rock':[s('rock')], 'list':[s('list')], 'indirect-question':[s('rank-question','some astronomers','the ninth planet'),s('class-question','or that Pluto','is a planet'),s('definition-question','or what we mean')],
    'taught':[s('teaching-count',None,'there were nine planets'),s('teaching-rank','and that Pluto')], 'quoted':[s('quoted-teaching','millions of Californians')],
    'ought':[s('ought',None,'should be a planet'),s('others-ought','and so should eris')],
    'ought-list':[s('ought-class',None,'dwarf planet'),s('ought-list','but still','nine planet list'),s('ought-textbook','and should still')],
    'reported-ought':[s('debate','led to a debate','Pluto should remain a planet'),s('debate-alt','or whether it and its neighbours')],
    'hedged':[s('hedged')], 'pallas':[s('pallas')], 'mnemonic':[s('mnemonic')], 'ceres':[s('ceres')], 'flyby':[s('mission')],
    'count-pluto':[s('former-count',None,'nine official planets'),s('reclass-iau','[[Pluto]]', '[[International_Astronomical_Union|IAU]]'),s('result-count','thus reducing')],
}

def reviewed_selectors(key, code, raw):
    if key in SPECIAL:
        return SPECIAL[key]
    if code=='past' and 'but on August 24' in raw:
        return [s('past',None,'[[Solar system]]'),s('withdrawal','but on August')]
    if code=='dwarf' and 'prototype' in raw:
        # The two excerpts differ in case/display title; locate the prototype, not the earlier solar-system link.
        return [s('class',None,'[[solar system]]'),s('prototype',raw.split(' and ',1)[1])]
    return BY_CODE[code]
