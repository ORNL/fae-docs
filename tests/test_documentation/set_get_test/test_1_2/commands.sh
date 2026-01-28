# Test 1.2: String with spaces
# Set and retrieve a string containing spaces

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set description = "a red delicious apple" 

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "description"

# Result: pass
# JSON output matched expected
