# Test 18.7: Recreated files metadata
# Metadata still accessible after recreating files

# Execute command
fae persist_test_dir/*.txt find 'project=="alpha"'

# Result: pass
# Output matched expected
