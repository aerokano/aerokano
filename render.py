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
site = cfg.get('website','')
if site and not re.fullmatch(r'https://[a-zA-Z0-9./_-]+',site):
    raise ValueError('Use an HTTPS website URL')
values.update(location=values['location'].upper(), site=escape(site.removeprefix('https://') or '......'), handle=values['github'].upper(), role=values['role'].upper(),
              slug='in/'+linkedin.rstrip('/').split('/')[-1], qty=f'{number:02}',
              rows='\n'.join(rows), topics='\n'.join(topics),
              month=date.fromisoformat(stats['date']).strftime('%b %Y').upper(),
              total=values['last_year_contributions'])
sheets = Path('blueprint.tpl').read_text().split('\n<!-- sheet -->\n')
alts = {
 'header': cfg['name']+' · '+cfg['title'],
 'about': cfg['note']+' · '+cfg['role']+' · KAU · '+cfg['location'],
 'skills': 'Core tools: '+', '.join(cfg['skills'])+'. Developing: '+', '.join(cfg['learning']),
 'gh-stats': f"@{cfg['github']} · {stats['owned_repos']} repositories · {stats['last_year_contributions']} contributions over 12 months as of {stats['date']}. Interests: "+", ".join(cfg["interests"]),
 'footer': 'Website · '+(site or '......')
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
        buttons = []
        for i,(network, url, caption) in enumerate([
            ('GitHub','https://github.com/'+cfg['github'],'github.com/'+cfg['github']),
            ('LinkedIn',linkedin,'linkedin.com/'+values['slug'])],1):
            filename = network.lower()+'.svg'
            icon = f"""<svg xmlns="http://www.w3.org/2000/svg" width="396" height="78" viewBox="0 0 396 78">
<title>{network} · {escape(caption)}</title>
<rect width="396" height="78" fill="#0b2418" rx="4"/>
<rect x="9" y="9" width="378" height="60" fill="none" stroke="#78988a"/>
<g font-family="ui-monospace, monospace">
<text x="22" y="30" fill="#96b3d2" font-size="11" letter-spacing="1.4">REF. 0{i}   /   {network.upper()}</text>
<text x="22" y="54" font-size="16" fill="#f1ece1" text-decoration="underline">{escape(caption)}</text>
</g>
<path d="M350 47l16-16m-13 0h13v13" fill="none" stroke="#c7e3d2" stroke-width="2"/>
</svg>"""
            ElementTree.fromstring(icon)
            Path(filename).write_text(icon+chr(10))
            buttons.append(f'<a href="{escape(url)}"><img src="./{filename}" width="49%" alt="{network} · {escape(caption)}"></a>')
        md.append('<p align="center">'+' '.join(buttons)+'</p>')
        if site:
            tag = f'<a href="{escape(site)}">{tag}</a>'
    md.append(tag)
Path('README.md').write_text(chr(10).join(line+chr(10) for line in md))
