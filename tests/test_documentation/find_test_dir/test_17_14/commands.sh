# Test 17.14: Binding preserves context
# Binding preserves element context across complex expressions

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'products[p].price>75 and products[p].stock>25'

# Result: pass
# Output matched expected
