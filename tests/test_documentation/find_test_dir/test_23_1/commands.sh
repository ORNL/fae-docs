# Test 23.1: Parentheses OR before AND
# Use parentheses to group OR: (red OR blue) AND large

# Execute command
fae precedence_test_dir/*.txt find '(color=="red" or color=="blue") and size=="large"'

# Result: pass
# Output matched expected
