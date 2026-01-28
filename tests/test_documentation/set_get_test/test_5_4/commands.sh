# Test 5.4: Mixed type array
# Set and retrieve an array with mixed types

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'mixed=["text", 42, true, null]'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "mixed"

# Result: pass
# JSON output matched expected
