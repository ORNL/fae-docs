# Test 26.2: Build JSON from commands
# Construct JSON from shell command outputs

# Build from commands
Build JSON with whoami, pwd, date | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_build.txt" set

# Result: pass
# Command output JSON built correctly
