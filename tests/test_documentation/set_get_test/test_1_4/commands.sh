# Test 1.4: String with special characters
# Set and retrieve a string with special characters

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'special="hello! @#$%^&*()"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "special"

# Result: pass
# JSON output matched expected
