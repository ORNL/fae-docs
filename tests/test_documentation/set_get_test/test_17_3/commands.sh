# Test 17.3: Trailing commas
# Set JSON with trailing commas (if supported)

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ "item1": 1, "item2": 2, }'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "item1"

# Result: pass
# JSON output matched expected
