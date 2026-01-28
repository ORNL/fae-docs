# Test 17.7: Name binding range
# Name binding for range query (between values)

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=25 and people[x].age<=35'

# Result: pass
# Output matched expected
