# Test 5.6: Nested arrays
# Set and retrieve nested arrays

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'nested=[[1, 2], [3, 4], [5, 6]]'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "nested"

# Result: pass
# JSON output matched expected
