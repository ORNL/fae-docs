# Test 1.6: Overwrite existing value
# Overwrite an existing string value with a new value

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'name="banana"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"

# Result: pass
# JSON output matched expected
