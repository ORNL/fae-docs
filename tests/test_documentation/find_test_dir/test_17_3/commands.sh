# Test 17.3: Name binding strings
# Name binding works with string comparisons on both sides

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Frank" and people[x].department=="Management"'

# Result: pass
# Output matched expected
