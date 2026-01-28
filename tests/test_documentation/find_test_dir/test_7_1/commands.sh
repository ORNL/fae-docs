# Test 7.1: Wildcard *.txt
# Shell glob *.txt expands to only .txt files before fae receives arguments

# Execute command
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit"'

# Result: pass
# Output matched expected
