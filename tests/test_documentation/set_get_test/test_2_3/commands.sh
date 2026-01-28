# Test 2.3: Zero value
# Set and retrieve zero

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'zero=0'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "zero"

# Result: pass
# JSON output matched expected
