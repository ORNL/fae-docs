# Test 15.11: Negative index [-1]
# Negative index [-1] accesses last element

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[-1].age>40'

# Result: pass
# Output matched expected
