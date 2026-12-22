#!/bin/bash
# Rebuild this private copy from the Together Portrait app (same code, only the pub scenes).
set -e; cd "$(dirname "$0")"; P="../together-portrait"
cp "$P/engine.js" .
python3 - "$P/index.html" <<'PY'
import sys
s=open(sys.argv[1]).read()
def rep(a,b):
    global s
    assert a in s, a[:50]; s=s.replace(a,b)
rep('<title>Together Portrait – one family picture, one face at a time</title>',
    '<title>Thunder Mug Christmas</title>\n<meta name="robots" content="noindex, nofollow">')
rep('<h1>🎄 Together Portrait</h1>','<h1>🍺 Thunder Mug Christmas</h1>')
rep("<p>Can't all be home for the holidays? Make one family picture together, one face at a time.</p>",
    "<p>Can't be home for the holidays? Grab a seat in the booth and raise a mug, one face at a time.</p>")
rep('  <a class="homelink" href="../grinch-mugshot/">← All festive apps</a>\n','')
rep('<script type="module">',"""<script>window.TP = { settings: [{ id: 'hug', name: '🍺 Arms around' }, { id: 'cheers', name: '🍻 Cheers!' }], sizes: [2, 4],
  kids: { hug: { 2: 0, 4: 0 }, cheers: { 2: 0, 4: 0 } }, title: 'Thunder Mugs Christmas 2026' };</script>
<script type="module">""",)
rep("' – Together Portrait'","' – Thunder Mug Christmas'")
open('index.html','w').write(s)
PY
echo built
