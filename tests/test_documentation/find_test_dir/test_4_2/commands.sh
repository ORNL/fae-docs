# Test 4.2: Array contains multiple matches
# Find files where tags array contains 'sweet' - matches multiple files

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sweet"'

# Result: pass
# Output matched expected
