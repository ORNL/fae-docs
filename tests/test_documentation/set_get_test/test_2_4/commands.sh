# Test 2.4: Float value
# Set and retrieve a floating point number

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'price=19.99'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "price"

# Result: pass
# JSON output matched expected
