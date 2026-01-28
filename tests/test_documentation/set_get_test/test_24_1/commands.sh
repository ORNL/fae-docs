# Test 24.1: Pipe simple JSON to set
# Pipe JSON object via stdin to set command

# Pipe JSON to set
echo '{"piped": "value"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_input.txt" set

# Result: pass
# Piped JSON set correctly
