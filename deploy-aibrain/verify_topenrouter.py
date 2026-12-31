import json
import sqlite3
import urllib.error
import urllib.request

db = sqlite3.connect('file:/opt/zzz-new-api/data/one-api.db?mode=ro', uri=True)
row = db.execute('SELECT key FROM channels WHERE id = ?', (1,)).fetchone()
if not row or not row[0]:
    raise SystemExit('No channel credential is stored')
token = row[0]
print('Has surrounding whitespace:', token != token.strip())
print('Starts with Bearer prefix:', token.lower().startswith('bearer '))
request = urllib.request.Request(
    'https://tp-api.chinadatapay.com:8000/v1/models',
    headers={'Authorization': 'Bearer ' + token.strip()},
)
try:
    with urllib.request.urlopen(request, timeout=15) as response:
        data = json.load(response)
        print('Direct model-list HTTP status:', response.status)
        print('Test model available:', any(x.get('id') == 'deepseek-v4-1-flash-economy' for x in data.get('data', [])))
except urllib.error.HTTPError as exc:
    print('Direct model-list HTTP status:', exc.code)
except (urllib.error.URLError, TimeoutError):
    print('Direct model-list request could not connect')
