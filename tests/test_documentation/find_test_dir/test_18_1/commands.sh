# Test 18.1: Initial persistence state
# Verify metadata is findable with files present

# Execute command
fae persist_test_dir/*.txt find 'project=="alpha"'

# Result: pass
# Output matched expected
