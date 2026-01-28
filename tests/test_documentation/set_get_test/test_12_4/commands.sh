# Test 12.4: Key with dots
# Use dots in key name (requires bracket notation)

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "dotted.key": "value" }'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get

# Result: pass
# Output contains expected substring
