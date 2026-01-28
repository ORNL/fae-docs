# Test 17.11: Binding enforces same element
# Binding prevents match when conditions true for DIFFERENT elements

# Execute command expecting empty result
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'items[x].color=="red" and items[x].size==20'

# Result: pass
# Correctly returned empty
