# Test 23.11: Parentheses narrow to empty
# Parentheses can narrow results to empty set

# Execute command expecting empty result
fae precedence_test_dir/*.txt find '(color=="red" and color=="blue") and size=="large"'

# Result: pass
# Correctly returned empty
