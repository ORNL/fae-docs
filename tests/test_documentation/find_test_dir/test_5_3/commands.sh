# Test 5.3: OR operator
# Use 'or' to match either condition: name=apple OR name=banana

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="apple" or name=="banana"'

# Result: pass
# Output matched expected
