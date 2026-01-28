# Test 24.7: Pipe from jq transformation
# Transform JSON with jq before piping to set

# Pipe from jq
echo '{...}' | jq '{transformed: .original}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_from_jq.txt" set

# Result: pass
# jq transformation piped correctly
