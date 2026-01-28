# Test 17.10: Nested array binding
# Name binding in nested array context

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[d].employees[e].level>2 and company.departments[d].employees[e].name=="John"'

# Result: pass
# Output matched expected
