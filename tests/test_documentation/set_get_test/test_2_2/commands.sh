# Test 2.2: Negative integer
# Set and retrieve a negative integer

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'temperature=-10'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "temperature"

# Result: pass
# JSON output matched expected
