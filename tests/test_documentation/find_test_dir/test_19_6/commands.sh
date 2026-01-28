# Test 19.6: All files deleted
# All metadata remains after all files deleted

# Execute command
fae "orphan_test_dir" -r find 'type=="temporary" or type=="permanent"'

# Result: pass
# Output matched expected
