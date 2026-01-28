# Test 7.4: Wildcard skips directories
# When * includes directories, they are skipped without -r flag

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/* find 'category=="fruit"'

# Result: pass
# Output matched expected
