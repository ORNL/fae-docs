# Test 17.2: Single quoted strings
# Set JSON with single-quoted string values

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set "{ flavor: 'vanilla' }"

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "flavor"

# Result: pass
# JSON output matched expected
