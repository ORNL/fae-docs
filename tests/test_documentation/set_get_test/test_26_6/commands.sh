# Test 26.6: Extract and reformat via pipe
# Restructure data using jq

# Extract and reformat
get person | jq '{fullName: ...}' | set

# Result: pass
# Data reformatted correctly
