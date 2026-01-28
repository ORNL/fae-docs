# Test 14.1a: Without -r top-level only
# Without -r flag, only top-level files matching glob are searched

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/* find 'category=="vegetable"'

# Result: pass
# Output matched expected
