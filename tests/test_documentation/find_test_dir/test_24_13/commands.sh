# Test 24.13: UTF-8 with OR operator
# Combine UTF-8 queries with OR

# Execute command
fae utf8_test_dir/*.txt find 'author=="张三" or author=="田中太郎"'

# Result: pass
# Output matched expected
