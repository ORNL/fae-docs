# Test 24.9: Pipe with command substitution
# Pipe JSON containing command output

# Pipe with cmd sub
echo "{\"hostname\": \"$(hostname)\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_cmd_sub.txt" set

# Result: pass
# Command substitution worked
