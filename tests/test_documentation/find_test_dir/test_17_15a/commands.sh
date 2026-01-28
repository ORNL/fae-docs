# Test 17.15a: Variable name i
# Binding works with variable name 'i'

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[i].age>30 and people[i].department=="Engineering"'

# Result: pass
# Output matched expected
