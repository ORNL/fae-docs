# Test 15.12: Negative index multiple
# Negative index can match multiple files

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[-1].age<15'

# Result: pass
# Output matched expected
