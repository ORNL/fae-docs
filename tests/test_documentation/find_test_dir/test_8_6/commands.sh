# Test 8.6: Mix file and directory
# When mixing files and directories, only files are searched without -r

# Execute command
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'

# Result: pass
# Output matched expected
