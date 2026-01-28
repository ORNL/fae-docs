# Test 31.4: Export to CSV-like format
# Transform metadata to CSV via jq

# Export to CSV
fae get | jq -r 'to_entries | .[] | "\(.key),\(.value)"'

# Result: pass
# CSV export successful
