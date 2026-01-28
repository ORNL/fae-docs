# Test 6.6: Set element by index
# Modify array element at specific index

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[1]="B"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[1]"

# Result: pass
# JSON output matched expected
