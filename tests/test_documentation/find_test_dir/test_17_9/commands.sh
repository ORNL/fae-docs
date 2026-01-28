# Test 17.9: Binding with recursive
# Name binding works with recursive search

# Execute command
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'people[x].age>30 and people[x].department=="Engineering"'

# Result: pass
# Output matched expected
