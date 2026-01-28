# Test 8.1: Set nested value with dot notation
# Create nested object structure using dot notation

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Alice"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"

# Result: pass
# JSON output matched expected
