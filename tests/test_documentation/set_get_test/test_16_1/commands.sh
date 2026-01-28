# Test 16.1: Initial structure
# Set initial object structure

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set '{"a": 1, "b": 2, "c": 3}'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get

# Result: pass
# JSON output matched expected
