# Test 11.2: Multiple files partial match
# Only matching files are returned when querying multiple

# Execute command
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'category=="fruit"'

# Result: pass
# Output matched expected
