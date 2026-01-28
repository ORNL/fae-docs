# Test 30.2: Here document with expansion
# Use here document with variable expansion

# Here doc with expansion
fae "/home/cloud/fae_test_suite/tests/set_get_test/heredoc_expand.txt" set << EOF (with $myvalue)

# Result: pass
# Variable expanded in here doc
