# Test 19.4: Both existing and orphaned
# Recursive search finds both existing files and orphaned metadata

# Execute command
fae "orphan_test_dir" -r find 'expire_days>=0'

# Result: pass
# Output matched expected
