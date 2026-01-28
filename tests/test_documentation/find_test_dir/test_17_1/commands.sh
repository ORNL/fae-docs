# Test 17.1: Name binding same element
# Name binding [x] ensures SAME element satisfies all conditions

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>30 and people[x].department=="Engineering"'

# Result: pass
# Output matched expected
