# Test 8.5: Overwrite nested value
# Update existing nested value

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Bob"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"

# Result: pass
# JSON output matched expected
