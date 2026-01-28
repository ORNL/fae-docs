# Test 12.3: Key starting with number
# Use number at start of key name (requires quotes)

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "123key": "value" }'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get

# Result: pass
# Output contains expected substring
