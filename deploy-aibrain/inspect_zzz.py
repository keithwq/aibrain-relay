import sqlite3

db = sqlite3.connect('file:/opt/zzz-new-api/data/one-api.db?mode=ro', uri=True)
for row in db.execute('SELECT id, name, type, status, base_url, models FROM channels'):
    print('channel:', row)
for row in db.execute("SELECT key, value FROM options WHERE key IN ('RegisterEnabled', 'PasswordRegisterEnabled', 'EmailVerificationEnabled', 'ServerAddress')"):
    print('option:', row)
