# Test 28.4: Pipe get from empty metadata
# Pipe output from file with no metadata

# Execute command for information
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_no_meta.txt" get 2>&1 | cat

# Result: pass
# Info test - output: 
