# Test 17.6: Multiple bindings x and y
# Different variable names [x] and [y] bind to different elements

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'teams[x].name=="Alpha" and teams[y].name=="Beta"'

# Result: pass
# Output matched expected
