# Test 3.2: Boolean false
# Set and retrieve boolean false

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'deleted=false'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "deleted"

# Result: pass
# JSON output matched expected
