# Test 27.2: Pipe escaped content
# Pipe JSON with escaped characters

# Pipe escaped
echo '{"path": "/usr/local/bin"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_escaped.txt" set

# Result: pass
# Escaped content piped correctly
