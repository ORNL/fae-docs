# Test 18.10: Deleted again findable
# Updated metadata still findable after second deletion

# Execute command
fae "persist_test_dir" -r find 'status=="archived"'

# Result: pass
# Output matched expected
