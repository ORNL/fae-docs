# Test 20.5: Alpha project persists
# All alpha project metadata accessible after directory deletion

# Execute command
fae "dir_persist_test" -r find 'project=="alpha"'

# Result: pass
# Output matched expected
