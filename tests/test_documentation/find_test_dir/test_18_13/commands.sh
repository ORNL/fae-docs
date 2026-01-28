# Test 18.13: Other metadata unaffected
# fae rm only affects specified file's metadata

# Execute command
fae "persist_test_dir" -r find 'project=="beta"'

# Result: pass
# Output matched expected
