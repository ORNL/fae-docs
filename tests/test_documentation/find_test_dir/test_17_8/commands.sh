# Test 17.8: Three conditions binding
# Name binding with three conditions on same element

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>20 and people[x].age<40 and people[x].department=="Engineering"'

# Result: pass
# Output matched expected
