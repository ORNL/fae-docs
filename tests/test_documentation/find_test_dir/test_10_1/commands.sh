# Test 10.1: Missing query argument
# Find command without query argument should fail

# Execute command expecting failure
fae '/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt' find

# Result: pass
# Command failed as expected
