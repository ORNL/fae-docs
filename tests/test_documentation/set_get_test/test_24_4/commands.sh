# Test 24.4: Pipe with shell variables
# Pipe JSON containing shell variable expansion

# Pipe with variables
echo "{\"dynamic\": \"$myvar\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_variables.txt" set

# Result: pass
# Variable expansion worked
