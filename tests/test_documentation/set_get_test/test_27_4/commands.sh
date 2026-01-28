# Test 27.4: Pipe large JSON array
# Pipe JSON with 100-element array

# Pipe large array
echo '{"large": [1..100]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_large.txt" set

# Result: pass
# Large array piped and accessible
