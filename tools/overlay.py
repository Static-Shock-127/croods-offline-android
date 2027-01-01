"""Applies our own table changes (patches/tables.json) on top of the generated data tables."""
import json


def apply_tables(files, path):
    """files: {name: bytes}. Returns changed copies of the tables listed in tables.json."""
    out = {}
    for name, change in json.load(open(path, encoding='utf-8')).items():
        lines = files[name].decode().split('\n')
        old_header = lines[0].split(',')
        header = change.get('header', old_header)
        new = [','.join(header)]
        for i, line in enumerate(lines[1:], 1):
            row = change['rows'].get(str(i))
            if isinstance(row, str):
                new.append(row)
                continue
            fields = line.split(',')
            if len(fields) != len(old_header):
                new.append(line)
                continue
            values = dict(zip(old_header, fields))
            if row:
                values.update(row['set'])
                assert values[header[0]] == row['key'], '%s line %d: unexpected row' % (name, i)
            new.append(','.join(values.get(c, '') for c in header))
        out[name] = '\n'.join(new).encode()
    return out
