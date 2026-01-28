# Test 18.2: Files isolated
# Verify metadata doesn't leak between files

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "unique" 2>&1 || echo ''

# Result: pass
# Output contains expected substring
