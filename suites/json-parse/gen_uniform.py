#!/usr/bin/env python3
# Deterministic generator for data/uniform.json (seed 77) — the schema-extract
# lane's document. Unlike doc.json (heterogeneous, deliberately untypeable
# below the top level), every record here has ONE shape so both schema-
# directed contenders can fully type it:
#   {"items":[{"id":i64,"name":string,"email":string,"score":f64,
#              "active":bool,"tags":[string],"meta":{"k":i64,"note":string}}],
#    "meta":{"title":string,"version":i64}}
# 200 records ≈ 26KB, in doc.json's league. Minified, no escapes — same v1
# constraints as gen_doc.py.
import json, random
random.seed(77)
FIRST = ["ada","grace","linus","margaret","dennis","barbara","radia","ken","brian","edsger"]
LAST  = ["lovelace","hopper","torvalds","hamilton","ritchie","liskov","perlman","thompson","kernighan","dijkstra"]
TAGS  = ["admin","ops","trial","pro","internal","beta","staff","readonly"]
def item(i):
    name = f"{random.choice(FIRST)} {random.choice(LAST)}"
    return {
        "id": random.randint(1, 10**6),
        "name": name,
        "email": name.split()[0] + str(random.randint(1,999)) + "@example.com",
        "score": round(random.uniform(0, 100), 4),
        "active": random.random() < 0.7,
        "tags": random.sample(TAGS, random.randint(0, 3)),
        "meta": {"k": random.randint(0, 10**4), "note": "note" + str(random.randint(0,9999))},
    }
doc = {"items": [item(i) for i in range(200)], "meta": {"title": "users bench", "version": 7}}
s = json.dumps(doc, separators=(',',':'))
open(__file__.rsplit('/',1)[0] + '/data/uniform.json','w').write(s)
print('bytes:', len(s))
