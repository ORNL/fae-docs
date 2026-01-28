# Test 28.3: Pipe to invalid path
# Attempt to pipe to non-existent path

# Execute command for information
echo '{"test": 1}' | fae "/nonexistent/path/file.txt" set 2>&1

# Result: pass
# Info test - output: File is not in a fae repo /nonexistent/path/file.txt
