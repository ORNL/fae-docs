# Test 18.3: Deleted files metadata persists
# Metadata remains findable after files are deleted (no fae rm called)

# Execute command
fae "persist_test_dir" -r find 'project=="alpha"'

# Result: pass
# Output matched expected
