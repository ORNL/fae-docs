# Test 14.3: Subdirectory glob no match
# Glob at subdirectory level where no files match at that depth

# Execute command expecting empty result
fae /home/cloud/fae_test_suite/tests/find_test_dir/subdir1/* find 'category=="vegetable"'

# Result: pass
# Correctly returned empty
