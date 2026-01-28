# Test 16.3: Add property preserves existing
# Add new property without affecting existing ones

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'd=4'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get

# Result: pass
# JSON output matched expected
