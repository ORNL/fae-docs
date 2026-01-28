# Test 13.1: Multiple nested AND
# AND with multiple nested key conditions

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and details.weight>100'

# Result: pass
# Output matched expected
