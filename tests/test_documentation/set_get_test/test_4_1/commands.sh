# Test 4.1: Null value
# Set and retrieve null value

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'nothing=null'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "nothing"

# Result: pass
# JSON output matched expected
