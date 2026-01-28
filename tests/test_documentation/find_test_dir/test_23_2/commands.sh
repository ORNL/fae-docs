# Test 23.2: Parentheses AND before OR
# Use parentheses to group AND: red OR (blue AND small)

# Execute command
fae precedence_test_dir/*.txt find 'color=="red" or (color=="blue" and size=="small")'

# Result: pass
# Output matched expected
