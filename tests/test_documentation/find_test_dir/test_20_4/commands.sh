# Test 20.4: After project removal
# Metadata persists after entire project directory removed

# Execute command
fae "dir_persist_test" -r find 'type=="source"'

# Result: pass
# Output matched expected
