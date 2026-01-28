# Test 29.2: Process substitution for diff
# Use process substitution to compare outputs

# Diff with proc sub
diff <(fae file1 get key) <(fae file2 get key)

# Result: pass
# Diff detected difference
