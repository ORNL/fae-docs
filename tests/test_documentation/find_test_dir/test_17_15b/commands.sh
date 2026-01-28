# Test 17.15b: Variable name item
# Binding works with variable name 'item'

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[item].age>30 and people[item].department=="Engineering"'

# Result: pass
# Output matched expected
