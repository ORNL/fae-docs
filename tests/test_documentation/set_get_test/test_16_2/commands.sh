# Test 16.2: Update preserves other properties
# Update single property without affecting others

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'b=20'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get

# Result: pass
# JSON output matched expected
