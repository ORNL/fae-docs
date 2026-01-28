# Test 2.1: Integer value
# Set and retrieve a positive integer

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'count=42'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "count"

# Result: pass
# JSON output matched expected
