"""Compare cited GregoBase witnesses against an explicitly supplied open-data dump.

Usage: python3 hymnaire-source/audit-gregobase-witnesses.py gregobase.json.gz
Get the official dump at https://gregobase.net/downloads/ and retain its date.
This is a coarse pitch-sequence check, not a collation of rhythm, grouping,
syllabification, or the printed source and not a licence opinion.
"""
import argparse
import collections
import gzip
import json
from pathlib import Path
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('dump', type=Path)
args = parser.parse_args()
with gzip.open(args.dump, 'rt', encoding='utf-8') as fp:
    dump = json.load(fp)
if dump.get('license') != 'CC0-1.0':
    raise SystemExit('Unexpected upstream dump licence; inspect before use.')
entries = {chant['id']: chant for chant in dump['chants']}


def first_strophe_pitch_signature(body):
    output = []
    for element in re.findall(r'\(([^()]*)\)', body):
        if re.fullmatch(r'[cf][1-4]b?', element):
            output.append(element)
        elif element.startswith('::'):
            break
        else:
            output.append(''.join(re.findall('[a-m]', element.lower())))
    return ''.join(output)


results = collections.Counter()
for path in sorted(Path('hymnaire-source/gabc').glob('*.gabc')):
    header, body = path.read_text(encoding='utf-8-sig').split('%%', 1)
    if 'GregoBase' not in header or 'CC0' not in header:
        continue
    match = re.search(r'GregoBase\s+(\d+)', header)
    if not match:
        raise SystemExit(f'{path.stem}: citation without ID')
    witness_id = int(match.group(1))
    chant = entries.get(witness_id)
    if not chant or chant['copyrighted'] or chant['duplicate_of'] or not chant.get('gabc'):
        print(f'{path.stem}: witness #{witness_id} absent, flagged or without GABC')
        results['unverified'] += 1
        continue
    source = ' '.join(element['content'] for element in chant['gabc']['elements'] if element['type'] == 'gabc')
    if first_strophe_pitch_signature(body) != first_strophe_pitch_signature(source):
        print(f'{path.stem}: pitch difference from witness #{witness_id}; collate with print before editing')
        results['different'] += 1
    else:
        results['same'] += 1
print(f"GregoBase dump: {dump['generated']}; licence {dump['license']}; {dict(results)}")
if results['unverified']:
    raise SystemExit(1)
