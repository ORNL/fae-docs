# Test 5.1: AND operator
# Combine conditions with 'and': category=fruit AND price>8

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>8'

# Result: pass
# Output matched expected
