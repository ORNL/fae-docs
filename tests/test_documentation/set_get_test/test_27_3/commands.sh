# Test 27.3: Pipe content with newlines
# Pipe JSON string containing newline escapes

# Pipe newlines
echo '{"multiline": "line1\nline2\nline3"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_newlines.txt" set

# Result: pass
# Newline content piped correctly
