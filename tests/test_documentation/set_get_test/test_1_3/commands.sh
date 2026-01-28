# Test 1.3: Empty string
# Set and retrieve an empty string value

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set empty = ""

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "empty"

# Result: pass
# JSON output matched expected
