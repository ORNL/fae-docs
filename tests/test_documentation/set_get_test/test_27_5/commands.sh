# Test 27.5: Pipe with shell special chars
# Pipe JSON containing shell metacharacters

# Pipe shell chars
echo '{"special": "test $VAR..."}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_shell_chars.txt" set

# Result: pass
# Shell chars preserved
