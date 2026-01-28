# Test 15.6: Specific index [3]
# Access fourth element - only exists in file1

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[3].age<20'

# Result: pass
# Output matched expected
