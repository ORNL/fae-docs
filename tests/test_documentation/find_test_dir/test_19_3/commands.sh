# Test 19.3: Existing file still works
# Query on existing file unaffected by orphaned metadata

# Execute command
fae "orphan_test_dir/temp2.txt" find 'type=="permanent"'

# Result: pass
# Output matched expected
