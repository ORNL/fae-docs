# Test 18.12: After fae rm metadata gone
# fae rm permanently removes metadata from .fae directory

# Execute command expecting empty result
fae "persist_test_dir" -r find 'status=="archived"'

# Result: pass
# Correctly returned empty
