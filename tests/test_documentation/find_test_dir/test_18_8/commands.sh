# Test 18.8: Updated metadata
# Metadata can be updated after file recreation

# Execute command
fae "persist_test_dir/doc1.txt" find 'status=="archived"'

# Result: pass
# Output matched expected
