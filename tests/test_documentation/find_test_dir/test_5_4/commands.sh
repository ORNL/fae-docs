# Test 5.4: OR with different fields
# OR can combine conditions on different fields

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<4 or name=="apple"'

# Result: pass
# Output matched expected
