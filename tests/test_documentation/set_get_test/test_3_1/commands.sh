# Test 3.1: Boolean true
# Set and retrieve boolean true

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'active=true'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "active"

# Result: pass
# JSON output matched expected
