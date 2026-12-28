import json,re
from pathlib import Path
p=Path(__file__).resolve().parent
a=json.loads((p/'STORY-AGREEMENT.json').read_text())
m=json.loads((p/'MAP.json').read_text())
story='\n\n'.join(f"**{x['id']} — {x['title']}.** {x['story']}" for x in a['moments'])
chunks=[]
for x in m['moments']:
    s=x['angular_sector_redistribution']; b=x['height_band_expectations']
    chunks.append(f"### {x['id']} — {x['title']} ({x['date_or_stage']})\n\n"
      f"**Relative to:** {x['prior_moment'] or 'no earlier represented moment; baseline'}. **Presence / placement:** {x['population_and_placement_changes']}\n\n"
      f"**Upper:** {b['upper']}\n\n**Middle:** {b['middle']}\n\n**Lower:** {b['lower']}\n\n"
      f"**Band gap tendencies (conditional):** " + ' '.join(f"{k.capitalize()}: {x['band_gap_tendencies'][k]['conditional_tendency']}" for k in ('upper','middle','lower')) + "\n\n"
      f"**Sector meanings:** Global: {s['global']} Output: {s['output']} Local: {s['local']} Input: {s['input']}\n\n"
      f"**Conditional morphology:** {x['shape_interpretation']} **Whole-gap direction: {x['whole_gap_direction']}.** {x['whole_gap_conditions']} **Rival:** {x['rival_possibility']}")
r=(p/'REPORT-TEMPLATE.md').read_text().replace('{{STORY}}',story).replace('{{GEOMETRY}}','\n\n'.join(chunks))
assert '{{' not in r
(p/'REPORT.md').write_text(r)
print('report_written',len(r.encode()),'bytes; moments',len(chunks),'story_entries',len(a['moments']))
