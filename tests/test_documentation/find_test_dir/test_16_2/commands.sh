# Test 16.2: Specific outer iterate inner
# Specific index on outer array, iterate inner array

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[0].employees[].level>=3'

# Result: pass
# Output matched expected
