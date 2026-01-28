# Test 26.3: Round-trip transformation
# Get, transform, and set back to same file

# Round-trip transform
fae get | jq '.value *= 2' | fae set

# Result: pass
# Round-trip doubled value correctly
