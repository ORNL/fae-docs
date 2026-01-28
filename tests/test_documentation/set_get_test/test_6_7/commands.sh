# Test 6.7: Append to array
# Add element to array at new index

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[5]="f"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items"

# Result: pass
# JSON output matched expected
