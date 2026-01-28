# Test 19.7: Numeric query orphaned
# Numeric queries work on orphaned metadata

# Execute command
fae "orphan_test_dir" -r find 'expire_days>0'

# Result: pass
# Output matched expected
