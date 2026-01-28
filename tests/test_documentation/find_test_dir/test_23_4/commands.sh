# Test 23.4: Nested parentheses
# Nested parentheses: ((red AND large) OR (blue AND small))

# Execute command
fae precedence_test_dir/*.txt find '((color=="red" and size=="large") or (color=="blue" and size=="small"))'

# Result: pass
# Output matched expected
