# Test 17.5: Name binding with OR
# Name binding works with OR operator

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Alice" or people[x].age>40'

# Result: pass
# Output matched expected
