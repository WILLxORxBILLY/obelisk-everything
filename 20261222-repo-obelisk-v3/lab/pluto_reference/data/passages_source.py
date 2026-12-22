"""Reviewed source spans and categorical interpretations, not measurements of a field.
Inputs are the exact decoded main-slot wikitext; start/end markers select contiguous source.
Wikipedia markup is retained verbatim alongside a small deterministic reading aid.
"""
import hashlib
import html
import re

A = 'Pluto is the ninth planet'

def readable(s):
    s = re.sub(r'<!--.*?-->', '', s, flags=re.S)
    s = re.sub(r'<ref\b[^>]*?/>|<ref\b[^>]*>.*?</ref>', '', s, flags=re.I|re.S)
    s = re.sub(r'\[\[(?:[^\[\]|]+\|)?([^\[\]]+)\]\]', r'\1', s)
    return ' '.join(html.unescape(s.replace("'''",'').replace("''",'')).split())

def original_lead(t):
    # Same paragraph and literal test as the recovered wiki/collect.py, not an article-wide search.
    m=re.search(r"^.*?'''Pluto'''[^\n]*",t,re.M)
    if not m and len(t)>=100: raise ValueError('Legacy lead not found')
    p=readable(t[m.start():].split('\n\n',1)[0]) if m else t.strip()
    return p, bool(re.search(r'(?:^|(?<=[.!?]) )Pluto is the ninth planet\.(?: |$)',p))

# code -> (role, scope relative to A, kind of rank, time of embedded proposition,
# speaker, candidate interpretations, admits a *new* contextual witness, explanation)
CODES = {
 'qualified': ('qualified_assertion','full','explicit_ninth','present_qualified','article narrator',['present assertion under the traditional convention','reported dispute over planet status'],True,'The traditional ordinal is affirmed, but the very same sentence says planet status is disputed. Not unconditional endorsement.'),
 'mixed': ('mixed','full','explicit_ninth','incompatible_present_and_reported_change','article narrator reporting an IAU action',['present assertion under the traditional convention','report of withdrawal of planetary status'],False,'The sentence says both “is the ninth” and that it was stripped of planet status. No single-valued present role is warranted.'),
 'past': ('historical_report','full','explicit_ninth','past','article narrator',['historical classification'],True,'The present assertion is about how Pluto used to be classified, not that it is ninth now.'),
 'past-authority': ('historical_report','full','explicit_ninth','past_attributed','article narrator reporting earlier classification',['historical classification','attribution'],True,'The passage assigns the old classification to others. It does not measure their views; it does not affirm the classification today.'),
 'dwarf': ('classification','planet_status_only','not_stated','present','article narrator',['current dwarf-planet classification'],False,'This sentence names a class, not Pluto’s rank. Other passages at this oldid are separate evidence.'),
 'combined': ('historical_report','full','explicit_ninth','past_ordinal_present_class','article narrator reporting IAU redefinition',['current dwarf classification','historical ninth-planet report'],True,'The passage carries both a present classification and a past ordinal. Only the retrospective reading applies to ninth.'),
 'rock': ('unknown','insufficient','not_stated','unknown','unattributed replacement text',[],False,'The complete replacement text supplies neither an ordinal nor a determinate position on A; it is not evidence of advocacy or rejection.'),
 'list': ('conventional_order','full','ninth_in_explicit_ordered_list','traditional','article narrator',['report of a traditional list'],True,'Counting the named bodies places Pluto ninth. The article qualifies this as tradition; it is not the literal sentence or an unqualified present classification.'),
 'indirect-question': ('attributed_question','full','explicit_ninth','questioned','policy-discussion participant attributing a question to astronomers',['reported question'],True,'The literal string is embedded under “some astronomers question whether”. The participant does not assert it; astronomers’ actual views are unmeasured.'),
 'taught': ('historical_report','full','explicit_ninth','remembered','policy-discussion participant recalling instruction',['reported prior teaching'],True,'The speaker recalls being taught a nine-planet order; this is evidence of reported teaching, not a current assertion or a survey.'),
 'ought': ('advocacy','planet_status_only','not_stated','normative','talk-page participant',['direct advocacy of planet status'],False,'“Should be a planet” extends to Eris and Ceres as well. The participant does not specify ninth.'),
 'ought-list': ('advocacy','membership_and_teaching_only','not_stated','normative','talk-page participant',['support for inclusion in teaching and a nine-planet list','support for dwarf-planet classification'],False,'A nine-member list and a place in a textbook are advocated, but not a specific slot in that list.'),
 'reported-ought': ('reported_debate','planet_status_only','not_stated','reported_normative','article narrator reporting a debate',['reported advocacy/debate'],False,'The article reports a debate over retaining planet status; the article neither adopts the recommendation nor specifies an ordinal.'),
 'quoted': ('quotation','full','explicit_ninth','quoted_past','discussion reproducing legislative-style text about pupils being taught',['quoted account of historical teaching'],True,'Nested attribution: this records what the quoted WHEREAS clause says was taught. Neither the author’s position nor an independently authenticated legislative action follows.'),
 'hedged': ('unknown','full','explicit_ninth','present_or_past_unresolved','talk-page participant',['qualified current assertion about overall numbering','retrospective description'],False,'“(or was)” makes present commitment indeterminate. Overall numbering is explicitly distinguished from instantaneous distance.'),
 'pallas': ('other_referent','other_body','ninth_by_discovery_order','historical','article disambiguation entry',[],False,'The body is Pallas and the order is discovery. Neither is the Pluto reference, despite the identical ordinal.'),
 'mnemonic': ('remembered_order','full','ninth_in_explicit_ordered_list','historically_used','article narrator explaining a mnemonic',['representation of a taught ordering'],True,'The accompanying decoding, not the word “Pizzas” alone, places Pluto ninth. This does not assert current membership or endorse a recommendation.'),
 'ceres': ('other_referent','other_body','not_stated','classification','article narrator',[],False,'This classification belongs to Ceres. It cannot establish the rank or classification of Pluto.'),
 'flyby': ('mission','mission_only','not_stated','event','article narrator',[],False,'Mission chronology concerns Pluto as a destination, not its planetary status or ordinal.'),
 'count': ('system_membership','system_count_only','not_stated','present','article narrator',[],False,'A count of Solar System planets is not a statement that a specific body has a specific ordinal.'),
 'count-pluto': ('reported_reclassification','planet_status_and_system_count','not_stated','past_change','article narrator reporting the IAU',['reclassification of Pluto','change in system count'],False,'Even naming Pluto as the body removed from a nine-member set does not state that it occupied position nine.'),
 'size': ('other_ordering','other_ordering','ninth_by_size','present','article narrator',[],False,'“Ninth-largest” orders bodies by size. It is not the reference ordinal.'),
}

def digest(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()

def make_passages(docs, legacy):
    """docs[oldid] = page identity, revision identity, text and relative raw fixture path."""
    out=[]
    def add(i, kind, start, end, code, selection):
        d=docs[i]; t=d['text']; lo=t.index(start); hi=t.index(end,lo)+len(end)
        if t.find(start,lo+1)!=-1: raise ValueError(f'Nonunique start {i}, {start!r}')
        observe(i,kind,lo,hi,code,selection)
    def observe(i,kind,lo,hi,code,selection):
        d=docs[i]; t=d['text']; raw=t[lo:hi]; q=readable(raw); role,scope,rank,tense,voice,candidates,admit,reason=CODES[code]
        heads=[m[2].strip() for m in re.finditer(r'^(={2,6})\s*(.*?)\s*\1\s*$',t[:lo],re.M)]
        out.append(dict(id=f'wiki-{i}-{kind}',page=d['title'],pageid=d['pageid'],ns=d['ns'],oldid=i,parentid=d['parentid'],timestamp=d['timestamp'],source_url=f'https://en.wikipedia.org/w/index.php?oldid={i}',diff_url=f'https://en.wikipedia.org/w/index.php?oldid={d["parentid"]}&diff={i}',selection=selection,quote=q,raw_quote=raw,locator=dict(fixture=d['file'],slot='main',start=lo,end=hi,unit='Unicode code points, half-open, decoded wikitext',line=t.count('\n',0,lo)+1,section=heads[-1] if heads else 'lead / unheaded',raw_span_sha256=digest(raw),revision_sha1=d['sha1']),literal_A_in_quote=A in q,annotation=dict(code=code,role=role,scope=scope,rank=rank,tense=tense,voice=voice,candidates=candidates,rationale=reason,review_status='single-curator candidate; not a measured role'),admission=dict(eligible=admit,reason='Source-supported contextual relation to the full A, not an endorsement.' if admit else reason)))
    codes=['qualified']*8+['mixed']+['past']*3+['rock']+['past']*2+['past-authority','dwarf','dwarf','combined','dwarf']
    assert len(legacy)==len(codes)
    for r,code in zip(legacy,codes):
        i=r['revid']; t=docs[i]['text']; q=r['lead_excerpt']; lo=t.index("'''Pluto'''") if "'''Pluto'''" in t else 0
        ends=[hi for hi in range(lo+1,min(len(t),lo+900)+1) if t[hi-1]==q[-1] and readable(t[lo:hi])==q]
        if len(ends)!=1: raise ValueError(f'Legacy lead span mismatch {i}: {ends}')
        observe(i,'lead',lo,ends[0],code,'original deliberate Pluto lead sample: '+r['selection'])
    # Include original nine context witnesses with enough continuous wikitext to identify the speaker/referent.
    c='original context witness'; s='additional passage in the same pinned body'; e='preselected dated contrast snapshot (capture.selected)'
    add(9872967,'traditional-list','The [[planet]]s of the solar system are those nine','[[Pluto (planet)|Pluto]].','list',c)
    add(468784369,'reported-question','Anyway, it turns out that some astronomers','or what we mean by planet.','indirect-question',c)
    add(468784369,'recalled-teaching','When I was growing up I was taught','and that Pluto is the ninth.','taught',s)
    add(390325340,'ought','i think pluto should be a planet','as well for that matter.','ought',c)
    add(390325340,'ought-list','I think pluto should be officially','included in textbooks as a planet.','ought-list',s)
    add(754613195,'debate','After 1992, the discovery of numerous','their own separate classification.','reported-ought',c)
    add(390323300,'quoted-teaching','WHEREAS, Pluto was discovered in 1930','ninth planet in the solar system; and','quoted',c)
    add(390308721,'overall-order','And in the overall numbering Pluto','(or was).','hedged',c)
    add(714156260,'pallas','[[2 Pallas]], asteroid','minor planet in the 1850s','pallas',c)
    add(714156260,'pluto-entry','[[Pluto]], considered to be the ninth','as a dwarf planet in 2006','past',s)
    add(593013098,'mnemonic','A common [[English language','[[Neptune]] [[Pluto]]).','mnemonic',c)
    add(757414686,'ceres','Ceres was the first asteroid discovered','many other objects in similar orbits were discovered.','ceres',c)
    # Separate adjacent text about current class from historical rank in the same body.
    add(71703786,'historical','From its discovery in 1930 until 2006 it','and the general public.','past-authority',s)
    add(71909830,'historical','From its discovery in 1930 until 2006, Pluto','[[International Astronomical Union]] (IAU).','past-authority',s)
    add(97403725,'historical','From its discovery by [[Clyde Tombaugh]]','from the [[Sun]].','past',s)
    for i in [671327435,671465141,672057755]:
        # Restrict to the shared ordinal clause, not changes in the discovery attribution; don't count it three times.
        add(i,'ordinal','was originally considered the [[Planets beyond Neptune|ninth planet]]','from the Sun.','past',e)
    add(672057755,'size','It is the largest and second-most-massive known dwarf planet','known object directly orbiting the [[Sun]].','size',e)
    add(671326999,'mission',"On January 15, 2015, the ''New Horizons'' spacecraft began",'July 14, 2015.','flyby',e)
    add(671478324,'mission','On July 14, 2015 11:49','from the surface of Pluto.','flyby',e)
    add(672039156,'mission','making it the first spacecraft to explore Pluto.','explore Pluto.','flyby',e)
    add(71456304,'count',"The '''solar system''' is",'official [[planet]]s (according to the IAU)','count',e)
    add(71705250,'count',"The '''solar system''' is",'eight [[planet]]s','count',e)
    add(71705250,'membership','From 1930 to 2006 the system comprised','eight classical planets','count-pluto',e)
    add(71263345,'ceres',"'''1 Ceres''' (''seer",'was the first [[asteroid]] to be discovered.','ceres',e)
    add(71687121,'ceres',"'''1 Ceres''' (''seer",'might also be classified as an [[asteroid]].','ceres',e)
    # Previous *observed* identical quote per page, not a claim about persistence between observations.
    seen={}; revseen={}; byid={}; seen_at={}
    for row in sorted(out,key=lambda r:(r['timestamp'],r['oldid'],r['locator']['start'])):
        key=(row['pageid'],row['quote']); prev=seen.get(key); rkey=(row['pageid'],row['locator']['revision_sha1']); earlier=revseen.get(rkey)
        par=byid.get((row['parentid'],row['quote'])); restored=row['oldid']==71594435
        row['repetition']=dict(quote_seen=prev is not None,previous_quote_id=prev,identical_to_parent_passage_id=par,same_full_text_prior_oldid=earlier if earlier!=row['oldid'] else seen_at.get(rkey),restored_prior_body=restored)
        if prev:
            row['admission']=dict(eligible=False,reason=('Restored prior whole-page bytes; display the return, do not add a new independent semantic write.' if restored else 'Same passage previously observed on this page; not a new semantic write. Continuity through unsampled revisions is unknown.'))
        elif row['oldid']==671327435:
            # This is the first *flyby* text snapshot, not evidence of a new taxonomy edit in July 2015.
            row['admission']=dict(eligible=False,reason='A retrospective baseline in the first sampled flyby snapshot; not evidence of a new classification edit during the flyby.')
        seen[key]=row['id']; byid[row['oldid'],row['quote']]=row['id'];
        if earlier!=row['oldid']: seen_at[rkey]=earlier; revseen[rkey]=row['oldid']
        row['admission']['state']=('question' if row['annotation']['role']=='attributed_question' else 'known') if row['admission']['eligible'] else 'no_write'
    return sorted(out,key=lambda r:(r['timestamp'],r['oldid'],r['locator']['start']))
