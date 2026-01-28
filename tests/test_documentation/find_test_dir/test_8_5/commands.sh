# Test 8.5: Multiple directories skipped
# Multiple directory arguments without -r are all skipped

# Execute command expecting empty result
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2" find 'category=="fruit"'

# Result: pass
# Correctly returned empty
