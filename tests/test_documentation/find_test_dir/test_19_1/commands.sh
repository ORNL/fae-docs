# Test 19.1: Initial orphan find
# Verify initial metadata is findable

# Execute command
fae orphan_test_dir/*.txt find 'type=="temporary"'

# Result: pass
# Output matched expected
