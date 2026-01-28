# Test 5.5: AND with nested keys
# Combine nested key conditions with AND

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and price==10'

# Result: pass
# Output matched expected
