# Test 2.6: Large number
# Set and retrieve a large integer

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'big=9999999999'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "big"

# Result: pass
# JSON output matched expected
