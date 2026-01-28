# Test 8.1: Directory without -r skipped
# Passing a directory path without -r flag results in directory being skipped

# Execute command expecting empty result
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'

# Result: pass
# Correctly returned empty
