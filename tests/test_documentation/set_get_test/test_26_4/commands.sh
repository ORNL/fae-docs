# Test 26.4: Merge two files via pipe
# Combine metadata from two files into one

# Merge files
jq -s '.[0] * .[1]' <(get file1) <(get file2) | set file3

# Result: pass
# Files merged correctly
