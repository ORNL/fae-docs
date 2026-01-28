# Test 15.10: Array with AND binding
# Name binding [x] ensures same element satisfies both conditions

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>10 and people[x].age<30'

# Result: pass
# Output matched expected
