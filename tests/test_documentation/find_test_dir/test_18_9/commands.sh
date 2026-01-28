# Test 18.9: Old value overwritten
# Old metadata value no longer matches after update

# Execute command expecting empty result
fae "persist_test_dir/doc1.txt" find 'status=="active"'

# Result: pass
# Correctly returned empty
