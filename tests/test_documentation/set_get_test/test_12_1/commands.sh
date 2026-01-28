# Test 12.1: Key with underscore
# Use underscore in key name

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set 'first_name="John"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get "first_name"

# Result: pass
# JSON output matched expected
