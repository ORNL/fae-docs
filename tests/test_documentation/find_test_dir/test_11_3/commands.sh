# Test 11.3: Files from different subdirs
# Specify files from different subdirectories

# Execute command
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1/file4.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2/file6.txt" find 'category=="fruit"'

# Result: pass
# Output matched expected
