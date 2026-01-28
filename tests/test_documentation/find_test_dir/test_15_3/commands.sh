# Test 15.3: Array iteration all match
# All files match when condition is broad enough

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>0'

# Result: pass
# Output matched expected
