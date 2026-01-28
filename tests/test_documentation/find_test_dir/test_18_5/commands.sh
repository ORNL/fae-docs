# Test 18.5: Complex query deleted
# Complex queries work on orphaned metadata

# Execute command
fae "persist_test_dir" -r find 'project=="alpha" and priority>1'

# Result: pass
# Output matched expected
