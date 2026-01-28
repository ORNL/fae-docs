# Test 14.3: String with newlines
# Set string containing newline character

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'multiline="line1\nline2"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "multiline"

# Result: pass
# Output contains expected substring
