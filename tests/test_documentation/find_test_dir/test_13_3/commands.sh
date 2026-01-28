# Test 13.3: Wildcard with AND
# Glob pattern combined with AND conditions

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit" and price<8'

# Result: pass
# Output matched expected
