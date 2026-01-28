# Test 9.1: Query with spaces
# String values can contain spaces when properly quoted

# Execute command
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'description=="a red apple"'

# Result: pass
# Output matched expected
