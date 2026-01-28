# Test 14.2: String with tabs
# Set string containing tab character

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'tabbed="hello\tworld"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "tabbed"

# Result: pass
# Output contains expected substring
