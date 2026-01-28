# Test 9.7: Single file no match
# Search single explicit file that doesn't match returns empty

# Execute command expecting empty result
fae "file1.txt" find 'name=="banana"'

# Result: pass
# Correctly returned empty
