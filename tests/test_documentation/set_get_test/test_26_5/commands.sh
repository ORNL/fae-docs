# Test 26.5: Filter array via pipe
# Use jq to filter array elements

# Filter array
get numbers | jq '[.[] | select(. > 5)]' | set filtered

# Result: pass
# Array filtered correctly
