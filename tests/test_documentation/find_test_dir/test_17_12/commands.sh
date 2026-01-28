# Test 17.12: Without binding separate iteration
# Without binding, separate [] iterations match independently

# Execute command
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'items[].color=="red" and items[].size==20'

# Result: pass
# Output matched expected
