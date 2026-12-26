"""Render the five Ryme Blueprint sheets from profile.json. No external dependencies."""
import json, re
from datetime import date
from html import escape
from pathlib import Path
from string import Template
from xml.etree import ElementTree

cfg = json.loads(Path('profile.json').read_text())
stats = cfg['snapshot']
linkedin = cfg['linkedin']
if not re.fullmatch(r'https://(www\.)?linkedin\.com/in/[\w-]+/?', linkedin):
    raise ValueError('Use a LinkedIn profile URL')
if not re.fullmatch('[a-zA-Z0-9-]+', cfg['github']):
    raise ValueError('Invalid GitHub username')

def label(x, y, value, ref=False):
    color, size = ('#7d9fc4', 10) if ref else ('#f1ece1', 12)
    return f'<text x="{x}" y="{y}" fill="{color}" font-family="ui-monospace, monospace" font-size="{size}" letter-spacing=".8">{escape(value.upper())}</text>'

rows = []
number = 0
height = 210 + 18 * max(0, len(cfg['skills'])-5, len(cfg['learning'])-5)
for x, key in [(42, 'skills'), (415, 'learning')]:
    for index, item in enumerate(cfg[key]):
        number += 1
        y = 106 + index * 18
        rows.append(f'<path d="M{x-12} {y-4}h4" stroke="#dae6da"/>' + label(x,y,f'{number:02}',True) + label(x+30,y,item))
topics = []
if len(cfg['interests']) > 7:
    raise ValueError('Up to seven interests fit on the activity sheet')
for i, topic in enumerate(cfg['interests']):
    y = 90 + 21*i
    topics.append(f'<rect x="504" y="{y-9}" width="9" height="9" fill="#7d9fc4"/>' + label(522,y,topic))
values = {k:escape(str(v)) for k,v in {**cfg, **stats}.items()}
values.update(handle=values['github'].upper(), role=values['role'].upper(),
              slug='in/'+linkedin.rstrip('/').split('/')[-1], qty=f'{number:02}',
              rows='\n'.join(rows), topics='\n'.join(topics),
              month=date.fromisoformat(stats['date']).strftime('%b %Y').upper(),
              total=values['last_year_contributions'])
sheets = Path('blueprint.tpl').read_text().split('\n<!-- sheet -->\n')
alts = {
 'header': cfg['name']+' · '+cfg['title'],
 'about': cfg['note']+' · '+cfg['role']+' · KAU',
 'skills': 'Project tools: '+', '.join(cfg['skills'])+'. Learning: '+', '.join(cfg['learning']),
 'gh-stats': f"@{cfg['github']} · {stats['owned_repos']} repositories · {stats['last_year_contributions']} contributions over 12 months as of {stats['date']}",
 'footer': 'LinkedIn · '+cfg['name']
}
assert len(sheets)==len(alts)
md = []
for (name, alt), source in zip(alts.items(), sheets):
    if name=='skills' and height!=210:
        source = re.sub(r'\b(210|162|186|180|192)\b',lambda m:str(int(m[0])+height-210),source)
    svg = Template(source).substitute(values)
    ElementTree.fromstring(svg)
    Path(name+'.svg').write_text(svg.rstrip()+'\n')
    tag = f'<img src="./{name}.svg" width="100%" alt="{escape(alt)}">'
    if name=='footer':
        tag = f'<a href="{linkedin}">{tag}</a>'
    md.append(tag)
Path('README.md').write_text('\n\n'.join(md)+'\n')
