# Test 17.15c: Variable name elem
# Binding works with variable name 'elem'

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[elem].age>30 and people[elem].department=="Engineering"'

# Result: pass
# Output matched expected
