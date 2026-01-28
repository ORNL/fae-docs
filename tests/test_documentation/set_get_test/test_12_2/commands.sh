# Test 12.2: Key with hyphen
# Use hyphen in key name (requires quotes)

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "last-name": "Doe" }'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get

# Result: pass
# Output contains expected substring
