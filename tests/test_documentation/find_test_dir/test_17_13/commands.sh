# Test 17.13: Binding with inequality
# Name binding works with != operator

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].department!="Intern" and people[x].age<30'

# Result: pass
# Output matched expected
