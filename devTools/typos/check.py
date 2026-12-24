"""Check game prose and Markdown using the typos CLI. Run with uv from devTools/typos."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import subprocess
import sys
import tomllib

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PATHS = ('classes/classes/*.as', 'classes/coc/*.as', 'content/*.xml', '*.md', ':!classes/com/*')
# Match comments before quoted text and consume escaped quotes inside literals.
TOKEN = re.compile(r"""//.*|"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'""")
ID_ARGUMENT = re.compile(r'\b(?:showImage|mk|super)\(\s*$|\bname:\s*$|\bfavbd\(\s*\w+\s*,\s*$')


def literals(line):
    for match in TOKEN.finditer(line):
        if match[0].startswith('//'):
            break
        value = match[0][1:-1]
        # Asset keys, serialized object keys, and internal item/perk IDs.
        if ID_ARGUMENT.search(line[:match.start()]) or line[match.end():].startswith(':'):
            continue
        if re.fullmatch(r'[A-Z]+(?:_[A-Z0-9]+)+', value):
            continue
        yield value


def prose(path, line):
    if path.endswith('.as'):
        if line.lstrip().startswith(('/*', '*')):
            return ''
        line = ' '.join(literals(line))
        line = re.sub(r'\\[nrt"\'\\]', ' ', line)
        line = re.sub(r'\[[^\]]+\]', ' ', line)
    if path.endswith('.md'):
        line = re.sub(r'`[^`]+`|https?://\S+', ' ', line)
    else:
        line = re.sub(r'<[^<>]+>', ' ', line)
    return line.strip()


def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT).decode('utf-8', 'replace')


def source_lines(base):
    if base:
        revision = git('rev-parse', '--verify', '--end-of-options', base + '^{tree}').strip()
        diff = git('-c', 'core.quotePath=false', 'diff', '--no-color', '--no-ext-diff',
                   '--no-renames', '--default-prefix', '-U0', revision, '--', *PATHS)
        path = None
        hunk = 0
        for line in diff.split('\n'):
            if line.startswith('diff --git '):
                path = None
            elif path is None and line.startswith('+++ b/'):
                path = line[6:].rstrip('\t')
            elif line.startswith('@@ '):
                hunk += 1
                number = int(re.search(r'\+(\d+)', line)[1])
            elif path and line.startswith('-'):
                yield path, None, hunk, line[1:]
            elif path and line.startswith('+'):
                yield path, number, hunk, line[1:]
                number += 1
        return
    for path in git('ls-files', '-z', '--', *PATHS).split('\0'):
        if path and (ROOT / path).is_file():
            with (ROOT / path).open(encoding='utf-8', errors='replace') as source:
                for number, line in enumerate(source, 1):
                    yield path, number, 0, line.rstrip('\r\n')


def check(base):
    rules = tomllib.loads((HERE / 'ignore.toml').read_text(encoding='utf-8'))
    common = set(rules['common'])
    exact = re.compile(r'\b(?:' + '|'.join(map(re.escape, rules['exact'])) + r')\b')
    voices = rules['voices']
    locations = []
    data = bytearray()
    for path, number, hunk, line in source_lines(base):
        text = exact.sub(' ', prose(path, line)).strip()
        if text:
            locations.append((path, number, hunk))
            data.extend((text + '\n').encode())
    if not locations:
        print('No prose to check.')
        return 0
    result = subprocess.run(['typos', '--isolated', '--format', 'json', '-'],
                            input=data, stdout=subprocess.PIPE)
    if result.returncode not in (0, 2):
        raise SystemExit(f'typos failed with status {result.returncode}')
    count = 0
    # Git emits deletions first in each hunk. Editing a sentence shouldn't
    # report old misspellings again, but an extra occurrence should still fail.
    removed = Counter()
    for entry in result.stdout.splitlines():
        finding = json.loads(entry)
        if finding['type'] != 'typo':
            raise SystemExit(f'Unexpected typos diagnostic: {finding}')
        path, number, hunk = locations[finding['line_num'] - 1]
        word = finding['typo']
        if word.lower() in common or word.lower() in voices.get(path, []):
            continue
        key = hunk, word.lower()
        if number is None:
            removed[key] += 1
            continue
        if removed[key]:
            removed[key] -= 1
            continue
        suggestions = ', '.join(finding['corrections'])
        print(f'{path}:{number}: {word} -> {suggestions}')
        count += 1
    checked = sum(number is not None for _, number, _ in locations)
    print(f'{count} possible typos in {checked} lines of prose.')
    return int(count > 0)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--base', help='Only check lines added or changed since this Git revision')
    args = parser.parse_args()
    try:
        sys.exit(check(args.base))
    except FileNotFoundError as exc:
        sys.exit(f'Missing {exc.filename}. See devTools/typos/README.md for setup.')
