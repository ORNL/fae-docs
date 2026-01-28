# Test 28.2: Pipe empty input
# Pipe empty string to set (should handle gracefully)

# Execute command for information
echo '' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" set 2>/dev/null; fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" get "existing" 2>/dev/null

# Result: pass
# Info test - output: Metadata arguments are missing.
fae /home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt set <metadata_args>
"data"
