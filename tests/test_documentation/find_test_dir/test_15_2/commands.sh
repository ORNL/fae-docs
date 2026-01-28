# Test 15.2: Array iteration any > 20
# Multiple files can match when any element satisfies condition

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>20'

# Result: pass
# Output matched expected
