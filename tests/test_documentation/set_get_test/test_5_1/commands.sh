# Test 5.1: Array of strings
# Set and retrieve an array of strings

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'colors=["red", "green", "blue"]'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "colors"

# Result: pass
# JSON output matched expected
