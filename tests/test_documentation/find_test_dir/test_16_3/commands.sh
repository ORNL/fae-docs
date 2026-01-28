# Test 16.3: Iterate outer specific inner
# Iterate outer array, specific index on inner

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[0].level==3'

# Result: pass
# Output matched expected
