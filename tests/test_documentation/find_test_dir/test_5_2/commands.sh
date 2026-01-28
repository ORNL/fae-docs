# Test 5.2: AND operator multiple matches
# AND with broader conditions returns multiple files

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>=5'

# Result: pass
# Output matched expected
