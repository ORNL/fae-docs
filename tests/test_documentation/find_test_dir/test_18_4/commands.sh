# Test 18.4: All deleted findable
# All deleted files' metadata remains in .fae directory

# Execute command
fae "persist_test_dir" -r find 'project=="alpha" or project=="beta"'

# Result: pass
# Output matched expected
