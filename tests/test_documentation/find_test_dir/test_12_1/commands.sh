# Test 12.1: Deep nesting query
# Query deeply nested object path with multiple levels

# Execute command
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'level1.level2.level3.value=="deep"'

# Result: pass
# Output matched expected
