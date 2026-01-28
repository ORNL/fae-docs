# Test 19.2: Deleted file findable
# Single deleted file's metadata remains findable

# Execute command
fae "orphan_test_dir" -r find 'type=="temporary"'

# Result: pass
# Output matched expected
