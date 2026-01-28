# Test 21.3: String preserved (zip code)
# Verify quoted string stays as string even if numeric-looking

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" set 'zip="00123"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" get "zip"

# Result: pass
# JSON output matched expected
