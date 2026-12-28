export const meta = {
  name: 'latest-first-account',
  description: "Write the latest-first account of what the Obelisk algorithm is, section by section, from the checked results of both sessions; then fact-check every sentence",
  phases: [
    { title: 'Write sections', detail: 'one writer per section, each with its own evidence files' },
    { title: 'Fact-check', detail: 'independent checkers test every sentence against its cited evidence' },
  ],
}

const S = '/tmp/claude-0/s/359679107335/scratchpad'

const SECTION = {
  type: 'object',
  properties: {
    key: { type: 'string' },
    words: { type: 'integer' },
    cited_ids: { type: 'integer' },
    check_result: { type: 'string' },
    main_points: { type: 'string' },
    not_settled_or_unsure: { type: 'string' },
  },
  required: ['key', 'words', 'check_result', 'main_points'],
}
const CHECK = {
  type: 'object',
  properties: {
    part: { type: 'string' },
    checked: { type: 'integer' },
    problems: { type: 'integer' },
    wrong: { type: 'integer' },
    overstated: { type: 'integer' },
    no_evidence: { type: 'integer' },
    left_out: { type: 'integer' },
    worst: { type: 'string' },
    summary: { type: 'string' },
  },
  required: ['part', 'checked', 'problems', 'summary'],
}

const writePrompt = s =>
  `You write one section of an account of what the Obelisk algorithm is. First read ${S}/bw/d/SECTION-BRIEF.md in full and follow it exactly.\n\n` +
  `Your key: ${s.key}\nYour section heading: "## ${s.heading}"\nLength: at most ${s.words} words, tables included.\n\n` +
  `What this section must answer:\n${s.must}\n\n` +
  `Read these files in full first:\n${s.read.map(f => '- ' + f.replace(/^S\//, S + '/').replace(/^T\//, S + '/their/deep-pass-20261222/')).join('\n')}\n\n` +
  (s.also ? `Then use as needed:\n${s.also.map(f => '- ' + f.replace(/^S\//, S + '/').replace(/^T\//, S + '/their/deep-pass-20261222/')).join('\n')}\n\n` : '') +
  `Write the section to ${S}/bw/d/drafts/${s.key}.md. Run: python3 -I ${S}/tools/e_check_doc.py ${S}/bw/d/drafts/${s.key}.md   and fix until no id is missing from the index and no quote is missing from its cited source. Then return the structured result. In "main_points" give the three most important findings of your section in at most 90 words. In "not_settled_or_unsure" say what the evidence does not settle.`

const checkPrompt = (s, r) =>
  `You fact-check one section of an account of what the Obelisk algorithm is. First read ${S}/bw/d/FACTCHECK-BRIEF.md in full and follow it exactly.\n\n` +
  `Part: ${s.key}\nThe section to check: ${S}/bw/d/drafts/${s.key}.md\nIt had to answer:\n${s.must}\n\nThe writer's evidence files were:\n${s.read.map(f => '- ' + f.replace(/^S\//, S + '/').replace(/^T\//, S + '/their/deep-pass-20261222/')).join('\n')}\n\n` +
  `The writer reported: ${JSON.stringify(r)}\n\n` +
  `Write ${S}/bw/d/drafts/${s.key}.check.json. Return the structured result. In "worst" give the one sentence that is furthest from its evidence, or "none".`

const out = await pipeline(
  args.sections,
  s => agent(writePrompt(s), { label: `write:${s.key}`, phase: 'Write sections', schema: SECTION, effort: 'high' }),
  (r, s) => r ? agent(checkPrompt(s, r), { label: `factcheck:${s.key}`, phase: 'Fact-check', schema: CHECK, effort: 'high' }).then(v => ({ r, v })) : { r: null, v: null },
)

const rows = args.sections.map((s, i) => {
  const o = out[i] || {}
  return {
    key: s.key, written: !!o.r, checked: !!o.v,
    words: o.r ? o.r.words : null, check_result: o.r ? o.r.check_result : '',
    main_points: o.r ? o.r.main_points : 'writer did not finish', unsure: o.r ? o.r.not_settled_or_unsure : '',
    problems: o.v ? o.v.problems : null, wrong: o.v ? o.v.wrong : null, overstated: o.v ? o.v.overstated : null, worst: o.v ? o.v.worst : '', check_summary: o.v ? o.v.summary : '',
  }
})
log(`${rows.filter(r => r.written).length}/${rows.length} sections written, ${rows.filter(r => r.checked).length} fact-checked, ${rows.reduce((a, r) => a + (r.problems || 0), 0)} problems found`)
return rows
