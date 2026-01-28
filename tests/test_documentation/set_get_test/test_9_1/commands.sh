# Test 9.1: Object with array property
# Set array as property of nested object

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags=["admin", "active"]'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"

# Result: pass
# JSON output matched expected
