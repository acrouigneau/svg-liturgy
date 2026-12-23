#!/usr/bin/env python3
import json, statistics as s, pathlib, sys, io, zipfile
P=pathlib.Path
files=sorted(P('original/scores').glob('*.svg'))
changed={p.name for p in files if p.read_bytes()!=P('compact/scores',p.name).read_bytes()}
for folder in ['original','compact']:
 p=P(folder);z=io.BytesIO(); fs=sorted(p.rglob('*.svg'))
 with zipfile.ZipFile(z,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=9) as f:
  for x in fs:f.write(x,x.relative_to(p))
 print(folder,'SVG count',len(fs),'bytes',sum(x.stat().st_size for x in fs),'ZIP-9',len(z.getvalue()))
print('Changed SVG count',len(changed))
r=json.load(open('rsvg-results.json'));
for type_,rows,metrics in [('librsvg',r,['parse_ms','cold_render_ms','warm_render_ms']),('flutter_svg',[json.loads(f.read_text()) for f in P().glob('flutter-*.json')],['cold_compile_ms','cached_compile_ms','picture_decode_ms','raster_ms','warm_raster_ms','binary_bytes'])]:
 if not rows:continue
 print('\n',type_)
 for w in sorted(set(x['width'] for x in rows)):
  for subset in [{p.name for p in files},changed]:
   print('WIDTH',w,'FILES',len(subset))
   paired={}
   for folder in ('original','compact'):
    a=[x for x in rows if x.get('ref',x.get('folder'))==folder and x['width']==w]; a.sort(key=lambda i:i['run']); paired[folder]=a
    if not a:continue
    print(folder,'RSS', [{k:v for k,v in x.items() if 'rss' in k} for x in a])
    for key in metrics:
     sums=[sum(x['files'][n][key] for n in subset) for x in a]; print(key,'runs',list(map(lambda x:round(x,2),sums)),'median',round(s.median(sums),2))
   if len(paired['original'])==len(paired['compact']):
    for a,b in zip(paired['original'],paired['compact']):
     assert a['run']==b['run']
     diff=[n for n in subset if a['files'][n]['sha256']!=b['files'][n]['sha256']];print('mismatch run',a['run'],len(diff),diff[:10]);
