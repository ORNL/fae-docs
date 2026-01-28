# Test 17.1: Unquoted keys
# Set JSON with unquoted keys (relaxed format)

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ name: "test", value: 42 }'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "name"

# Result: pass
# JSON output matched expected
