# Test 2.5: Negative float
# Set and retrieve a negative float

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'loss=-123.45'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "loss"

# Result: pass
# JSON output matched expected
