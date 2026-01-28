# Test 17.2: Name binding strict match
# Name binding prevents false positives from different elements

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=35 and people[x].department=="Engineering"'

# Result: pass
# Output matched expected
