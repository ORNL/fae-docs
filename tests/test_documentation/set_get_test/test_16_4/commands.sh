# Test 16.4: Nested update preserves siblings
# Update nested property without affecting siblings

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" set 'parent.child1="ONE"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" get "parent"

# Result: pass
# JSON output matched expected
