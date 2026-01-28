# Test 27.1: Pipe unicode content
# Pipe JSON containing Unicode characters

# Pipe unicode
echo '{"greeting": "こんにちは"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_special.txt" set

# Result: pass
# Unicode piped correctly
