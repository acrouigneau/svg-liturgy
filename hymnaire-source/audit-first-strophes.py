"""Check the first-strophe text, melody and SVG hashes of the offline hymnal.
Run from the root of svg-liturgy using Python 3 (no extra packages).
"""
import hashlib
import json
from pathlib import Path
import re
import unicodedata
from xml.etree import ElementTree

if not __debug__:
    raise SystemExit("Run this audit without Python -O; assertions must remain enabled.")

assets = Path('assets/hymnaire')
gabc = Path('hymnaire-source/gabc')
catalogue = json.loads((assets / 'catalogue.json').read_text(encoding='utf-8'))

def latin(s):
    s = s.lower().replace('æ', 'ae').replace('œ', 'oe').replace('j', 'i')
    return re.sub('[^a-z]', '', unicodedata.normalize('NFD', s))

def music_file(score_id):
    return (gabc / f'{score_id}.gabc').read_text(encoding='utf-8-sig').split('%%', 1)[1]

def lyrics(body):
    return latin(re.sub(r'\([^)]*\)|<[^>]*>', '', body))

def tune(body):
    notes = re.findall(r'\(([^()]*)\)', body)
    result = []
    for element in notes:
        if element == '':  # A letter printed in italics without an audible syllable.
            continue
        if element in {'z', 'Z'} and result and re.match(r'^[:;,]+$', result[-1]):
            result[-1] += element
        else:
            result.append(element)
        if element.startswith('::'):
            break
    return result

coverage = set()
for table in ['partitions', 'partitionsAdaptees']:
    for score_id, record in catalogue[table].items():
        hymn_id = record['hymneChanteId']
        hymn = catalogue['hymnes'][hymn_id]
        stanza = hymn['strophes'][0]
        expected = latin(''.join(stanza['vers']))
        body = music_file(score_id)
        assert record['strophesNotees'][0] == 1, score_id
        assert lyrics(body).startswith(expected), score_id
        svg = (assets / record['svg']).read_bytes()
        assert hashlib.sha256(svg).hexdigest() == record['sha256'], score_id
        coverage.add(hymn_id)
        if table == 'partitionsAdaptees':
            assert tune(body) == tune(music_file(record['airSourceId'])), score_id
            assert lyrics(body) == expected, score_id
            assert re.findall('<e>(.*?)</e>', body) == [
                e['lettres'] for e in stanza.get('elisions', [])
            ], score_id
            root = ElementTree.fromstring(svg)
            assert root.tag == '{http://www.w3.org/2000/svg}svg', score_id
assert coverage == set(catalogue['hymnes'])
print(f'{len(coverage)} hymns; first strophe verified on all their scores.')

# An adaptation must resolve to the intended hymn AND to the source melody.
# Direct and indirect references are separate: the latter do not require a
# partitionAffichableId until the appropriate liturgical context is selected.
occurrences = catalogue['occurrences']
hymns = catalogue['hymnes']
translations = json.loads((assets / 'traductions-fr.json').read_text(encoding='utf-8'))['hymnes']
scores = catalogue['partitions'] | catalogue['partitionsAdaptees'] | catalogue['modelesPhotos']
assert set(hymns) == set(translations), 'French catalogue coverage'
assert set(scores) == {p.stem for p in gabc.glob('*.gabc')}, 'GABC inventory'
assert {record['svg'] for record in scores.values()} == {
    p.relative_to(assets).as_posix() for p in (assets / 'scores').glob('*.svg')
}, 'SVG inventory'
for occurrence_id, record in occurrences.items():
    hymn_id = record['hymneId']
    assert hymn_id is None or hymn_id in hymns, occurrence_id
    for field in ('partitionId', 'partitionAffichableId', 'modelePhotoId'):
        score_id = record.get(field)
        assert score_id is None or score_id in scores, (occurrence_id, field)
    if record['partitionAffichableId']:
        assert scores[record['partitionAffichableId']].get('hymneChanteId') in (hymn_id, None), occurrence_id
    for reference in record['renvois']:
        assert set(reference['occurrencesCibles']) <= set(occurrences), occurrence_id

for score_id, model in catalogue['modelesPhotos'].items():
    svg = (assets / model['svg']).read_bytes()
    assert hashlib.sha256(svg).hexdigest() == model['sha256'], score_id
    assert ElementTree.fromstring(svg).tag == '{http://www.w3.org/2000/svg}svg', score_id
    assert music_file(score_id).strip(), score_id

covered_adaptations = set()
for context_id, table in catalogue['adaptationsPremiereStrophe'].items():
    context = context_id.split(':')
    assert all(occurrence_id in occurrences for occurrence_id in context), context_id
    target = occurrences[context[-1]]
    for melody_id, score_id in table.items():
        adapted = catalogue['partitionsAdaptees'][score_id]
        if melody_id.startswith('photo:'):
            source_id = melody_id.removeprefix('photo:')
            assert source_id in catalogue['modelesPhotos'], melody_id
        else:
            source_id = occurrences[melody_id]['partitionId']
        assert adapted['airSourceId'] == source_id, (context_id, melody_id, score_id)
        assert adapted['hymneChanteId'] == target['hymneId'], (context_id, score_id)
        covered_adaptations.add(score_id)
assert covered_adaptations == set(catalogue['partitionsAdaptees']), 'adaptation selection coverage'

elision_count = 0
for hymn_id, hymn in hymns.items():
    stanzas = {stanza['numero']: stanza for stanza in hymn['strophes']}
    translated = translations[hymn_id]
    assert len(stanzas) == len(hymn['strophes']), hymn_id
    assert {str(n) for n in stanzas} == set(translated['strophes']), hymn_id
    for n, stanza in stanzas.items():
        # Verse number is one-based; character offsets are zero-based, end-exclusive.
        last_end = {}
        for elision in stanza.get('elisions', []):
            verse = elision['vers']
            start, end = elision['debut'], elision['fin']
            assert 1 <= verse <= len(stanza['vers']), (hymn_id, n, elision)
            line = stanza['vers'][verse - 1]
            assert last_end.get(verse, 0) <= start < end <= len(line), (hymn_id, n, elision)
            assert line[start:end] == elision['lettres'], (hymn_id, n, elision)
            last_end[verse] = end
            elision_count += 1
    variants = {(v['numero'], v['ligne'], v['condition']) for v in hymn['variantes']}
    translated_variants = {(v['numero'], v['ligne'], v['condition']) for v in translated['variantes']}
    assert variants == translated_variants, (hymn_id, variants, translated_variants)
    for v in hymn['variantes']:
        assert 1 <= v['ligne'] <= len(stanzas[v['numero']]['vers']), (hymn_id, v)
    for v in translated['variantes']:
        assert 1 <= v['ligne'] <= len(translated['strophes'][str(v['numero'])]), (hymn_id, v)

print(f'{len(occurrences)} occurrences, {len(scores)} scores, {len(covered_adaptations)} adaptations, '
      f'{elision_count} elisions and all French stanza/variant links verified.')
