# FAE Command Test Documentation

This documentation is auto-generated from test runs.


## Test Group 1


### ✅ Test 1.1: Simple string equality

Find files where name equals 'apple' using glob pattern

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="apple"'
```

**Output:**

```
# Output for Test 1.1: Simple string equality

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="apple"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 1.2: String equality different value

Find files where name equals 'banana'

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="banana"'
```

**Output:**

```
# Output for Test 1.2: String equality different value

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="banana"'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 1.3: String equality no match

Search for non-existent name returns empty result

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="nonexistent"'
```

**Output:**

```
# Output for Test 1.3: String equality no match

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="nonexistent"'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 1.4: Multiple matches

Find all files with category 'fruit' - returns multiple matches

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit"'
```

**Output:**

```
# Output for Test 1.4: Multiple matches

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit"'


file1.txt
file2.txt

Result: pass
Output matched expected
```


## Test Group 2


### ✅ Test 2.1: Greater than

Find files where price is greater than 8

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price>8'
```

**Output:**

```
# Output for Test 2.1: Greater than

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price>8'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 2.2: Greater than or equal

Find files where price >= 10

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price>=10'
```

**Output:**

```
# Output for Test 2.2: Greater than or equal

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price>=10'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 2.3: Less than

Find files where price < 5

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<5'
```

**Output:**

```
# Output for Test 2.3: Less than

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<5'


file3.json

Result: pass
Output matched expected
```


### ✅ Test 2.4: Less than or equal

Find files where price <= 5

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<=5'
```

**Output:**

```
# Output for Test 2.4: Less than or equal

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<=5'


file2.txt
file3.json

Result: pass
Output matched expected
```


### ✅ Test 2.5: Not equal

Find files where price is not 10

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price!=10'
```

**Output:**

```
# Output for Test 2.5: Not equal

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price!=10'


file2.txt
file3.json

Result: pass
Output matched expected
```


## Test Group 3


### ✅ Test 3.1: Nested key string equality

Query nested object property details.color

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red"'
```

**Output:**

```
# Output for Test 3.1: Nested key string equality

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 3.2: Nested key numeric comparison

Find files where nested details.weight > 100

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.weight>100'
```

**Output:**

```
# Output for Test 3.2: Nested key numeric comparison

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.weight>100'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 3.3: Nested key different value

Query for details.color equals yellow

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="yellow"'
```

**Output:**

```
# Output for Test 3.3: Nested key different value

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="yellow"'


file2.txt

Result: pass
Output matched expected
```


## Test Group 4


### ✅ Test 4.1: Array contains value

Find files where tags array contains 'red' using [] iterator syntax

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="red"'
```

**Output:**

```
# Output for Test 4.1: Array contains value

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="red"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 4.2: Array contains multiple matches

Find files where tags array contains 'sweet' - matches multiple files

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sweet"'
```

**Output:**

```
# Output for Test 4.2: Array contains multiple matches

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sweet"'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 4.3: Array contains no match

Search for value not in any array returns empty

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sour"'
```

**Output:**

```
# Output for Test 4.3: Array contains no match

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sour"'



(Expected: empty)

Result: pass
Correctly returned empty
```


## Test Group 5


### ✅ Test 5.1: AND operator

Combine conditions with 'and': category=fruit AND price>8

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>8'
```

**Output:**

```
# Output for Test 5.1: AND operator

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>8'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 5.2: AND operator multiple matches

AND with broader conditions returns multiple files

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>=5'
```

**Output:**

```
# Output for Test 5.2: AND operator multiple matches

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>=5'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 5.3: OR operator

Use 'or' to match either condition: name=apple OR name=banana

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="apple" or name=="banana"'
```

**Output:**

```
# Output for Test 5.3: OR operator

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="apple" or name=="banana"'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 5.4: OR with different fields

OR can combine conditions on different fields

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<4 or name=="apple"'
```

**Output:**

```
# Output for Test 5.4: OR with different fields

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<4 or name=="apple"'


file1.txt
file3.json

Result: pass
Output matched expected
```


### ✅ Test 5.5: AND with nested keys

Combine nested key conditions with AND

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and price==10'
```

**Output:**

```
# Output for Test 5.5: AND with nested keys

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and price==10'


file1.txt

Result: pass
Output matched expected
```


## Test Group 6


### ✅ Test 6.1: Recursive search

Use -r flag to recursively search all files in directory tree

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="fruit"'
```

**Output:**

```
# Output for Test 6.1: Recursive search

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="fruit"'


file1.txt
file2.txt
subdir1/file4.txt
subdir2/file6.txt

Result: pass
Output matched expected
```


### ✅ Test 6.2: Recursive with comparison

Recursive search with numeric comparison finds nested files

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'price>10'
```

**Output:**

```
# Output for Test 6.2: Recursive with comparison

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'price>10'


subdir1/file4.txt
subdir2/file6.txt

Result: pass
Output matched expected
```


### ✅ Test 6.3: Recursive search vegetables

Find all vegetables recursively including deeply nested files

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="vegetable"'
```

**Output:**

```
# Output for Test 6.3: Recursive search vegetables

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="vegetable"'


file3.json
subdir1/nested/file5.txt

Result: pass
Output matched expected
```


### ✅ Test 6.4: Recursive with nested key

Recursive search using nested object property

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'details.color=="purple"'
```

**Output:**

```
# Output for Test 6.4: Recursive with nested key

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'details.color=="purple"'


subdir1/nested/file5.txt
subdir2/file6.txt

Result: pass
Output matched expected
```


## Test Group 7


### ✅ Test 7.1: Wildcard *.txt

Shell glob *.txt expands to only .txt files before fae receives arguments

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit"'
```

**Output:**

```
# Output for Test 7.1: Wildcard *.txt

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit"'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 7.2: Wildcard *.json

Search only JSON files using glob pattern

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="vegetable"'
```

**Output:**

```
# Output for Test 7.2: Wildcard *.json

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="vegetable"'


file3.json

Result: pass
Output matched expected
```


### ✅ Test 7.3: Wildcard with query

Combine glob pattern with numeric query

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'price<=5'
```

**Output:**

```
# Output for Test 7.3: Wildcard with query

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'price<=5'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 7.4: Wildcard skips directories

When * includes directories, they are skipped without -r flag

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/* find 'category=="fruit"'
```

**Output:**

```
# Output for Test 7.4: Wildcard skips directories

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/* find 'category=="fruit"'


file1.txt
file2.txt

Result: pass
Output matched expected
```


## Test Group 8


### ✅ Test 8.1: Directory without -r skipped

Passing a directory path without -r flag results in directory being skipped

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'
```

**Output:**

```
# Output for Test 8.1: Directory without -r skipped

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 8.2: Recursive subdirectory

Use -r on subdirectory to search it and all nested directories

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" -r find 'price>5'
```

**Output:**

```
# Output for Test 8.2: Recursive subdirectory

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" -r find 'price>5'


subdir1/file4.txt
subdir1/nested/file5.txt

Result: pass
Output matched expected
```


### ✅ Test 8.3: Subdirectory glob

Use glob to search immediate contents of subdirectory

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/subdir1/*.txt find 'category=="fruit"'
```

**Output:**

```
# Output for Test 8.3: Subdirectory glob

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/subdir1/*.txt find 'category=="fruit"'


subdir1/file4.txt

Result: pass
Output matched expected
```


### ✅ Test 8.4: Explicit nested file

Directly specify a deeply nested file path

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1/nested/file5.txt" find 'name=="eggplant"'
```

**Output:**

```
# Output for Test 8.4: Explicit nested file

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1/nested/file5.txt" find 'name=="eggplant"'


subdir1/nested/file5.txt

Result: pass
Output matched expected
```


### ✅ Test 8.5: Multiple directories skipped

Multiple directory arguments without -r are all skipped

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2" find 'category=="fruit"'
```

**Output:**

```
# Output for Test 8.5: Multiple directories skipped

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2" find 'category=="fruit"'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 8.6: Mix file and directory

When mixing files and directories, only files are searched without -r

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'
```

**Output:**

```
# Output for Test 8.6: Mix file and directory

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'


file1.txt

Result: pass
Output matched expected
```


## Test Group 9


### ✅ Test 9.1: Query with spaces

String values can contain spaces when properly quoted

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'description=="a red apple"'
```

**Output:**

```
# Output for Test 9.1: Query with spaces

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'description=="a red apple"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 9.2: Query for zero

Numeric comparison works correctly with zero value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'quantity==0'
```

**Output:**

```
# Output for Test 9.2: Query for zero

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'quantity==0'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 9.3: Query for negative

Numeric comparison works with negative values

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'discount<0'
```

**Output:**

```
# Output for Test 9.3: Query for negative

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'discount<0'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 9.4: Boolean true

Query for boolean true value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'organic==true'
```

**Output:**

```
# Output for Test 9.4: Boolean true

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'organic==true'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 9.5: Boolean false

Query for boolean false value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'organic==false'
```

**Output:**

```
# Output for Test 9.5: Boolean false

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'organic==false'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 9.6: Single file match

Search single explicit file that matches

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'name=="apple"'
```

**Output:**

```
# Output for Test 9.6: Single file match

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'name=="apple"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 9.7: Single file no match

Search single explicit file that doesn't match returns empty

**Commands:**

```bash
fae "file1.txt" find 'name=="banana"'
```

**Output:**

```
# Output for Test 9.7: Single file no match

$ fae "file1.txt" find 'name=="banana"'



(Expected: empty)

Result: pass
Correctly returned empty
```


## Test Group 10


### ✅ Test 10.1: Missing query argument

Find command without query argument should fail

**Commands:**

```bash
fae '/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt' find
```

**Output:**

```
# Output for Test 10.1: Missing query argument

$ fae '/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt' find


(Command failed as expected)
Result: pass
Command failed as expected
```


### ✅ Test 10.2: Invalid query syntax

Malformed query syntax should fail gracefully

**Commands:**

```bash
fae '/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt' find 'invalid query >>>'
```

**Output:**

```
# Output for Test 10.2: Invalid query syntax

$ fae '/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt' find 'invalid query >>>'


(Command failed as expected)
Result: pass
Command failed as expected
```


## Test Group 11


### ✅ Test 11.1: Multiple explicit files

Specify multiple file paths directly

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'category=="fruit"'
```

**Output:**

```
# Output for Test 11.1: Multiple explicit files

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'category=="fruit"'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 11.2: Multiple files partial match

Only matching files are returned when querying multiple

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'category=="fruit"'
```

**Output:**

```
# Output for Test 11.2: Multiple files partial match

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'category=="fruit"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 11.3: Files from different subdirs

Specify files from different subdirectories

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1/file4.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2/file6.txt" find 'category=="fruit"'
```

**Output:**

```
# Output for Test 11.3: Files from different subdirs

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1/file4.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2/file6.txt" find 'category=="fruit"'


subdir1/file4.txt
subdir2/file6.txt

Result: pass
Output matched expected
```


## Test Group 12


### ✅ Test 12.1: Deep nesting query

Query deeply nested object path with multiple levels

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'level1.level2.level3.value=="deep"'
```

**Output:**

```
# Output for Test 12.1: Deep nesting query

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'level1.level2.level3.value=="deep"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 12.2: Deep nesting numeric

Numeric comparison on deeply nested property

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'stats.sales.q1.total>=1000'
```

**Output:**

```
# Output for Test 12.2: Deep nesting numeric

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'stats.sales.q1.total>=1000'


file1.txt

Result: pass
Output matched expected
```


## Test Group 13


### ✅ Test 13.1: Multiple nested AND

AND with multiple nested key conditions

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and details.weight>100'
```

**Output:**

```
# Output for Test 13.1: Multiple nested AND

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and details.weight>100'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 13.2: Recursive with AND

Recursive search combined with AND operator

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="fruit" and price>12'
```

**Output:**

```
# Output for Test 13.2: Recursive with AND

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="fruit" and price>12'


subdir1/file4.txt
subdir2/file6.txt

Result: pass
Output matched expected
```


### ✅ Test 13.3: Wildcard with AND

Glob pattern combined with AND conditions

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit" and price<8'
```

**Output:**

```
# Output for Test 13.3: Wildcard with AND

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit" and price<8'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 13.4: Recursive with OR

Recursive search combined with OR operator

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'name=="apple" or name=="fig"'
```

**Output:**

```
# Output for Test 13.4: Recursive with OR

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'name=="apple" or name=="fig"'


file1.txt
subdir2/file6.txt

Result: pass
Output matched expected
```


## Test Group 14


### ✅ Test 14.1a: Without -r top-level only

Without -r flag, only top-level files matching glob are searched

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/* find 'category=="vegetable"'
```

**Output:**

```
# Output for Test 14.1a: Without -r top-level only

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/* find 'category=="vegetable"'


file3.json

Result: pass
Output matched expected
```


### ✅ Test 14.1b: With -r includes nested

With -r flag, nested files are included in search

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="vegetable"'
```

**Output:**

```
# Output for Test 14.1b: With -r includes nested

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="vegetable"'


file3.json
subdir1/nested/file5.txt

Result: pass
Output matched expected
```


### ✅ Test 14.2: Recursive from subdirectory

Recursive search starting from a subdirectory

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" -r find 'category=="vegetable"'
```

**Output:**

```
# Output for Test 14.2: Recursive from subdirectory

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" -r find 'category=="vegetable"'


subdir1/nested/file5.txt

Result: pass
Output matched expected
```


### ✅ Test 14.3: Subdirectory glob no match

Glob at subdirectory level where no files match at that depth

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/subdir1/* find 'category=="vegetable"'
```

**Output:**

```
# Output for Test 14.3: Subdirectory glob no match

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/subdir1/* find 'category=="vegetable"'



(Expected: empty)

Result: pass
Correctly returned empty
```


## Test Group 15


### ✅ Test 15.1: Array iteration any > 40

Array iteration [] matches if ANY element satisfies condition

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>40'
```

**Output:**

```
# Output for Test 15.1: Array iteration any > 40

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>40'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 15.2: Array iteration any > 20

Multiple files can match when any element satisfies condition

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>20'
```

**Output:**

```
# Output for Test 15.2: Array iteration any > 20

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>20'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 15.3: Array iteration all match

All files match when condition is broad enough

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>0'
```

**Output:**

```
# Output for Test 15.3: Array iteration all match

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>0'


file1.txt
file2.txt
file3.json

Result: pass
Output matched expected
```


### ✅ Test 15.4: Specific index [0]

Access specific array index with [0] for first element

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[0].age>20'
```

**Output:**

```
# Output for Test 15.4: Specific index [0]

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[0].age>20'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 15.5: Specific index [1]

Access second element with [1] index

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[1].age>30'
```

**Output:**

```
# Output for Test 15.5: Specific index [1]

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[1].age>30'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 15.6: Specific index [3]

Access fourth element - only exists in file1

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[3].age<20'
```

**Output:**

```
# Output for Test 15.6: Specific index [3]

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[3].age<20'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 15.7: Index out of bounds

Index beyond array length returns no matches

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[10].age>0'
```

**Output:**

```
# Output for Test 15.7: Index out of bounds

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[10].age>0'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 15.8: Array iteration string

Array iteration works with string comparison

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].name=="Alice"'
```

**Output:**

```
# Output for Test 15.8: Array iteration string

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].name=="Alice"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 15.9: Specific index string

Specific index with string comparison

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[0].name=="Eve"'
```

**Output:**

```
# Output for Test 15.9: Specific index string

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[0].name=="Eve"'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 15.10: Array with AND binding

Name binding [x] ensures same element satisfies both conditions

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>10 and people[x].age<30'
```

**Output:**

```
# Output for Test 15.10: Array with AND binding

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>10 and people[x].age<30'


file1.txt
file3.json

Result: pass
Output matched expected
```


### ✅ Test 15.11: Negative index [-1]

Negative index [-1] accesses last element

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[-1].age>40'
```

**Output:**

```
# Output for Test 15.11: Negative index [-1]

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[-1].age>40'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 15.12: Negative index multiple

Negative index can match multiple files

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[-1].age<15'
```

**Output:**

```
# Output for Test 15.12: Negative index multiple

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[-1].age<15'


file1.txt
file3.json

Result: pass
Output matched expected
```


## Test Group 16


### ✅ Test 16.1: Nested array iteration

Iterate through nested arrays with [][]

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[].level>4'
```

**Output:**

```
# Output for Test 16.1: Nested array iteration

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[].level>4'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 16.2: Specific outer iterate inner

Specific index on outer array, iterate inner array

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[0].employees[].level>=3'
```

**Output:**

```
# Output for Test 16.2: Specific outer iterate inner

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[0].employees[].level>=3'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 16.3: Iterate outer specific inner

Iterate outer array, specific index on inner

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[0].level==3'
```

**Output:**

```
# Output for Test 16.3: Iterate outer specific inner

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[0].level==3'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 16.4: Specific both indices

Specific indices on both outer and inner arrays

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[0].employees[1].level==5'
```

**Output:**

```
# Output for Test 16.4: Specific both indices

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[0].employees[1].level==5'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 16.5: Nested array string

String comparison on nested array property

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].name=="Sales"'
```

**Output:**

```
# Output for Test 16.5: Nested array string

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].name=="Sales"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 16.6: Nested array no match

Query on nested array with no matches

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[].level>10'
```

**Output:**

```
# Output for Test 16.6: Nested array no match

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[].level>10'



(Expected: empty)

Result: pass
Correctly returned empty
```


## Test Group 17


### ✅ Test 17.1: Name binding same element

Name binding [x] ensures SAME element satisfies all conditions

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>30 and people[x].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.1: Name binding same element

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>30 and people[x].department=="Engineering"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.2: Name binding strict match

Name binding prevents false positives from different elements

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=35 and people[x].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.2: Name binding strict match

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=35 and people[x].department=="Engineering"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.3: Name binding strings

Name binding works with string comparisons on both sides

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Frank" and people[x].department=="Management"'
```

**Output:**

```
# Output for Test 17.3: Name binding strings

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Frank" and people[x].department=="Management"'


file2.txt

Result: pass
Output matched expected
```


### ✅ Test 17.4: Name binding no single match

Returns empty when no single element satisfies both conditions

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>40 and people[x].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.4: Name binding no single match

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>40 and people[x].department=="Engineering"'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 17.5: Name binding with OR

Name binding works with OR operator

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Alice" or people[x].age>40'
```

**Output:**

```
# Output for Test 17.5: Name binding with OR

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Alice" or people[x].age>40'


file1.txt
file2.txt

Result: pass
Output matched expected
```


### ✅ Test 17.6: Multiple bindings x and y

Different variable names [x] and [y] bind to different elements

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'teams[x].name=="Alpha" and teams[y].name=="Beta"'
```

**Output:**

```
# Output for Test 17.6: Multiple bindings x and y

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'teams[x].name=="Alpha" and teams[y].name=="Beta"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.7: Name binding range

Name binding for range query (between values)

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=25 and people[x].age<=35'
```

**Output:**

```
# Output for Test 17.7: Name binding range

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=25 and people[x].age<=35'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.8: Three conditions binding

Name binding with three conditions on same element

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>20 and people[x].age<40 and people[x].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.8: Three conditions binding

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>20 and people[x].age<40 and people[x].department=="Engineering"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.9: Binding with recursive

Name binding works with recursive search

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'people[x].age>30 and people[x].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.9: Binding with recursive

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'people[x].age>30 and people[x].department=="Engineering"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.10: Nested array binding

Name binding in nested array context

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[d].employees[e].level>2 and company.departments[d].employees[e].name=="John"'
```

**Output:**

```
# Output for Test 17.10: Nested array binding

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[d].employees[e].level>2 and company.departments[d].employees[e].name=="John"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.11: Binding enforces same element

Binding prevents match when conditions true for DIFFERENT elements

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'items[x].color=="red" and items[x].size==20'
```

**Output:**

```
# Output for Test 17.11: Binding enforces same element

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'items[x].color=="red" and items[x].size==20'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 17.12: Without binding separate iteration

Without binding, separate [] iterations match independently

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'items[].color=="red" and items[].size==20'
```

**Output:**

```
# Output for Test 17.12: Without binding separate iteration

$ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'items[].color=="red" and items[].size==20'


file3.json

Result: pass
Output matched expected
```


### ✅ Test 17.13: Binding with inequality

Name binding works with != operator

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].department!="Intern" and people[x].age<30'
```

**Output:**

```
# Output for Test 17.13: Binding with inequality

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].department!="Intern" and people[x].age<30'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.14: Binding preserves context

Binding preserves element context across complex expressions

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'products[p].price>75 and products[p].stock>25'
```

**Output:**

```
# Output for Test 17.14: Binding preserves context

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'products[p].price>75 and products[p].stock>25'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.15a: Variable name i

Binding works with variable name 'i'

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[i].age>30 and people[i].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.15a: Variable name i

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[i].age>30 and people[i].department=="Engineering"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.15b: Variable name item

Binding works with variable name 'item'

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[item].age>30 and people[item].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.15b: Variable name item

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[item].age>30 and people[item].department=="Engineering"'


file1.txt

Result: pass
Output matched expected
```


### ✅ Test 17.15c: Variable name elem

Binding works with variable name 'elem'

**Commands:**

```bash
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[elem].age>30 and people[elem].department=="Engineering"'
```

**Output:**

```
# Output for Test 17.15c: Variable name elem

$ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[elem].age>30 and people[elem].department=="Engineering"'


file1.txt

Result: pass
Output matched expected
```


## Test Group 18


### ✅ Test 18.1: Initial persistence state

Verify metadata is findable with files present

**Commands:**

```bash
fae persist_test_dir/*.txt find 'project=="alpha"'
```

**Output:**

```
# Output for Test 18.1: Initial persistence state

$ fae persist_test_dir/*.txt find 'project=="alpha"'


persist_test_dir/doc1.txt
persist_test_dir/doc3.txt

Result: pass
Output matched expected
```


### ✅ Test 18.3: Deleted files metadata persists

Metadata remains findable after files are deleted (no fae rm called)

**Commands:**

```bash
fae "persist_test_dir" -r find 'project=="alpha"'
```

**Output:**

```
# Output for Test 18.3: Deleted files metadata persists

$ fae "persist_test_dir" -r find 'project=="alpha"'


persist_test_dir/doc1.txt
persist_test_dir/doc3.txt

Result: pass
Output matched expected
```


### ✅ Test 18.4: All deleted findable

All deleted files' metadata remains in .fae directory

**Commands:**

```bash
fae "persist_test_dir" -r find 'project=="alpha" or project=="beta"'
```

**Output:**

```
# Output for Test 18.4: All deleted findable

$ fae "persist_test_dir" -r find 'project=="alpha" or project=="beta"'


persist_test_dir/doc1.txt
persist_test_dir/doc2.txt
persist_test_dir/doc3.txt

Result: pass
Output matched expected
```


### ✅ Test 18.5: Complex query deleted

Complex queries work on orphaned metadata

**Commands:**

```bash
fae "persist_test_dir" -r find 'project=="alpha" and priority>1'
```

**Output:**

```
# Output for Test 18.5: Complex query deleted

$ fae "persist_test_dir" -r find 'project=="alpha" and priority>1'


persist_test_dir/doc3.txt

Result: pass
Output matched expected
```


### ✅ Test 18.7: Recreated files metadata

Metadata still accessible after recreating files

**Commands:**

```bash
fae persist_test_dir/*.txt find 'project=="alpha"'
```

**Output:**

```
# Output for Test 18.7: Recreated files metadata

$ fae persist_test_dir/*.txt find 'project=="alpha"'


persist_test_dir/doc1.txt
persist_test_dir/doc3.txt

Result: pass
Output matched expected
```


### ✅ Test 18.8: Updated metadata

Metadata can be updated after file recreation

**Commands:**

```bash
fae "persist_test_dir/doc1.txt" find 'status=="archived"'
```

**Output:**

```
# Output for Test 18.8: Updated metadata

$ fae "persist_test_dir/doc1.txt" find 'status=="archived"'


persist_test_dir/doc1.txt

Result: pass
Output matched expected
```


### ✅ Test 18.9: Old value overwritten

Old metadata value no longer matches after update

**Commands:**

```bash
fae "persist_test_dir/doc1.txt" find 'status=="active"'
```

**Output:**

```
# Output for Test 18.9: Old value overwritten

$ fae "persist_test_dir/doc1.txt" find 'status=="active"'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 18.10: Deleted again findable

Updated metadata still findable after second deletion

**Commands:**

```bash
fae "persist_test_dir" -r find 'status=="archived"'
```

**Output:**

```
# Output for Test 18.10: Deleted again findable

$ fae "persist_test_dir" -r find 'status=="archived"'


persist_test_dir/doc1.txt

Result: pass
Output matched expected
```


### ✅ Test 18.12: After fae rm metadata gone

fae rm permanently removes metadata from .fae directory

**Commands:**

```bash
fae "persist_test_dir" -r find 'status=="archived"'
```

**Output:**

```
# Output for Test 18.12: After fae rm metadata gone

$ fae "persist_test_dir" -r find 'status=="archived"'



(Expected: empty)

Result: pass
Correctly returned empty
```


### ✅ Test 18.13: Other metadata unaffected

fae rm only affects specified file's metadata

**Commands:**

```bash
fae "persist_test_dir" -r find 'project=="beta"'
```

**Output:**

```
# Output for Test 18.13: Other metadata unaffected

$ fae "persist_test_dir" -r find 'project=="beta"'


persist_test_dir/doc2.txt

Result: pass
Output matched expected
```


## Test Group 19


### ✅ Test 19.1: Initial orphan find

Verify initial metadata is findable

**Commands:**

```bash
fae orphan_test_dir/*.txt find 'type=="temporary"'
```

**Output:**

```
# Output for Test 19.1: Initial orphan find

$ fae orphan_test_dir/*.txt find 'type=="temporary"'


orphan_test_dir/temp1.txt

Result: pass
Output matched expected
```


### ✅ Test 19.2: Deleted file findable

Single deleted file's metadata remains findable

**Commands:**

```bash
fae "orphan_test_dir" -r find 'type=="temporary"'
```

**Output:**

```
# Output for Test 19.2: Deleted file findable

$ fae "orphan_test_dir" -r find 'type=="temporary"'


orphan_test_dir/temp1.txt

Result: pass
Output matched expected
```


### ✅ Test 19.3: Existing file still works

Query on existing file unaffected by orphaned metadata

**Commands:**

```bash
fae "orphan_test_dir/temp2.txt" find 'type=="permanent"'
```

**Output:**

```
# Output for Test 19.3: Existing file still works

$ fae "orphan_test_dir/temp2.txt" find 'type=="permanent"'


orphan_test_dir/temp2.txt

Result: pass
Output matched expected
```


### ✅ Test 19.4: Both existing and orphaned

Recursive search finds both existing files and orphaned metadata

**Commands:**

```bash
fae "orphan_test_dir" -r find 'expire_days>=0'
```

**Output:**

```
# Output for Test 19.4: Both existing and orphaned

$ fae "orphan_test_dir" -r find 'expire_days>=0'


orphan_test_dir/temp1.txt
orphan_test_dir/temp2.txt

Result: pass
Output matched expected
```


### ✅ Test 19.6: All files deleted

All metadata remains after all files deleted

**Commands:**

```bash
fae "orphan_test_dir" -r find 'type=="temporary" or type=="permanent"'
```

**Output:**

```
# Output for Test 19.6: All files deleted

$ fae "orphan_test_dir" -r find 'type=="temporary" or type=="permanent"'


orphan_test_dir/temp1.txt
orphan_test_dir/temp2.txt

Result: pass
Output matched expected
```


### ✅ Test 19.7: Numeric query orphaned

Numeric queries work on orphaned metadata

**Commands:**

```bash
fae "orphan_test_dir" -r find 'expire_days>0'
```

**Output:**

```
# Output for Test 19.7: Numeric query orphaned

$ fae "orphan_test_dir" -r find 'expire_days>0'


orphan_test_dir/temp1.txt

Result: pass
Output matched expected
```


## Test Group 20


### ✅ Test 20.1: Initial directory find

Recursive find in nested directory structure

**Commands:**

```bash
fae "dir_persist_test" -r find 'project=="alpha"'
```

**Output:**

```
# Output for Test 20.1: Initial directory find

$ fae "dir_persist_test" -r find 'project=="alpha"'


dir_persist_test/project_a/README.md
dir_persist_test/project_a/src/main.py
dir_persist_test/project_a/src/utils.py
dir_persist_test/project_a/docs/guide.md

Result: pass
Output matched expected
```


### ✅ Test 20.2: Find source files

Find all source files across project directories

**Commands:**

```bash
fae "dir_persist_test" -r find 'type=="source"'
```

**Output:**

```
# Output for Test 20.2: Find source files

$ fae "dir_persist_test" -r find 'type=="source"'


dir_persist_test/project_a/src/main.py
dir_persist_test/project_a/src/utils.py
dir_persist_test/project_b/src/app.js

Result: pass
Output matched expected
```


### ✅ Test 20.4: After project removal

Metadata persists after entire project directory removed

**Commands:**

```bash
fae "dir_persist_test" -r find 'type=="source"'
```

**Output:**

```
# Output for Test 20.4: After project removal

$ fae "dir_persist_test" -r find 'type=="source"'


dir_persist_test/project_a/src/main.py
dir_persist_test/project_a/src/utils.py
dir_persist_test/project_b/src/app.js

Result: pass
Output matched expected
```


### ✅ Test 20.5: Alpha project persists

All alpha project metadata accessible after directory deletion

**Commands:**

```bash
fae "dir_persist_test" -r find 'project=="alpha"'
```

**Output:**

```
# Output for Test 20.5: Alpha project persists

$ fae "dir_persist_test" -r find 'project=="alpha"'


dir_persist_test/project_a/README.md
dir_persist_test/project_a/src/main.py
dir_persist_test/project_a/src/utils.py
dir_persist_test/project_a/docs/guide.md

Result: pass
Output matched expected
```


### ✅ Test 20.6: Python language persists

Language metadata persists after directory deletion

**Commands:**

```bash
fae "dir_persist_test" -r find 'language=="python"'
```

**Output:**

```
# Output for Test 20.6: Python language persists

$ fae "dir_persist_test" -r find 'language=="python"'


dir_persist_test/project_a/src/main.py
dir_persist_test/project_a/src/utils.py

Result: pass
Output matched expected
```


## Test Group 21


### ✅ Test 21.1: Find deep category

Find files at deepest nesting levels

**Commands:**

```bash
fae "deep_nest_test" -r find 'category=="deep"'
```

**Output:**

```
# Output for Test 21.1: Find deep category

$ fae "deep_nest_test" -r find 'category=="deep"'


deep_nest_test/a/b/c/d/level4.txt
deep_nest_test/a/b/c/d/e/level5.txt

Result: pass
Output matched expected
```


### ✅ Test 21.2: Find by depth range

Find files within specific depth range

**Commands:**

```bash
fae "deep_nest_test" -r find 'depth>=3 and depth<=4'
```

**Output:**

```
# Output for Test 21.2: Find by depth range

$ fae "deep_nest_test" -r find 'depth>=3 and depth<=4'


deep_nest_test/a/b/c/level3.txt
deep_nest_test/a/b/c/d/level4.txt

Result: pass
Output matched expected
```


### ✅ Test 21.4: Deep removal persists

All metadata persists after removing middle of tree

**Commands:**

```bash
fae "deep_nest_test" -r find 'depth>=0'
```

**Output:**

```
# Output for Test 21.4: Deep removal persists

$ fae "deep_nest_test" -r find 'depth>=0'


deep_nest_test/root.txt
deep_nest_test/a/level1.txt
deep_nest_test/a/b/level2.txt
deep_nest_test/a/b/c/level3.txt
deep_nest_test/a/b/c/d/level4.txt
deep_nest_test/a/b/c/d/e/level5.txt

Result: pass
Output matched expected
```


## Test Group 23


### ✅ Test 23.1: Parentheses OR before AND

Use parentheses to group OR: (red OR blue) AND large

**Commands:**

```bash
fae precedence_test_dir/*.txt find '(color=="red" or color=="blue") and size=="large"'
```

**Output:**

```
# Output for Test 23.1: Parentheses OR before AND

$ fae precedence_test_dir/*.txt find '(color=="red" or color=="blue") and size=="large"'


precedence_test_dir/item1.txt
precedence_test_dir/item2.txt

Result: pass
Output matched expected
```


### ✅ Test 23.2: Parentheses AND before OR

Use parentheses to group AND: red OR (blue AND small)

**Commands:**

```bash
fae precedence_test_dir/*.txt find 'color=="red" or (color=="blue" and size=="small")'
```

**Output:**

```
# Output for Test 23.2: Parentheses AND before OR

$ fae precedence_test_dir/*.txt find 'color=="red" or (color=="blue" and size=="small")'


precedence_test_dir/item1.txt
precedence_test_dir/item3.txt
precedence_test_dir/item4.txt

Result: pass
Output matched expected
```


### ✅ Test 23.4: Nested parentheses

Nested parentheses: ((red AND large) OR (blue AND small))

**Commands:**

```bash
fae precedence_test_dir/*.txt find '((color=="red" and size=="large") or (color=="blue" and size=="small"))'
```

**Output:**

```
# Output for Test 23.4: Nested parentheses

$ fae precedence_test_dir/*.txt find '((color=="red" and size=="large") or (color=="blue" and size=="small"))'


precedence_test_dir/item1.txt
precedence_test_dir/item4.txt

Result: pass
Output matched expected
```


### ✅ Test 23.11: Parentheses narrow to empty

Parentheses can narrow results to empty set

**Commands:**

```bash
fae precedence_test_dir/*.txt find '(color=="red" and color=="blue") and size=="large"'
```

**Output:**

```
# Output for Test 23.11: Parentheses narrow to empty

$ fae precedence_test_dir/*.txt find '(color=="red" and color=="blue") and size=="large"'



(Expected: empty)

Result: pass
Correctly returned empty
```


## Test Group 24


### ✅ Test 24.1: Chinese string equality

Find file by Chinese string value

**Commands:**

```bash
fae utf8_test_dir/*.txt find 'title=="中文标题"'
```

**Output:**

```
# Output for Test 24.1: Chinese string equality

$ fae utf8_test_dir/*.txt find 'title=="中文标题"'


utf8_test_dir/chinese.txt

Result: pass
Output matched expected
```


### ✅ Test 24.3: Japanese string equality

Find file by Japanese string value

**Commands:**

```bash
fae utf8_test_dir/*.txt find 'title=="日本語タイトル"'
```

**Output:**

```
# Output for Test 24.3: Japanese string equality

$ fae utf8_test_dir/*.txt find 'title=="日本語タイトル"'


utf8_test_dir/japanese.txt

Result: pass
Output matched expected
```


### ✅ Test 24.5: Emoji in value

Find file with emoji in string value

**Commands:**

```bash
fae utf8_test_dir/*.txt find 'mood=="😀"'
```

**Output:**

```
# Output for Test 24.5: Emoji in value

$ fae utf8_test_dir/*.txt find 'mood=="😀"'


utf8_test_dir/emoji.txt

Result: pass
Output matched expected
```


### ✅ Test 24.13: UTF-8 with OR operator

Combine UTF-8 queries with OR

**Commands:**

```bash
fae utf8_test_dir/*.txt find 'author=="张三" or author=="田中太郎"'
```

**Output:**

```
# Output for Test 24.13: UTF-8 with OR operator

$ fae utf8_test_dir/*.txt find 'author=="张三" or author=="田中太郎"'


utf8_test_dir/chinese.txt
utf8_test_dir/japanese.txt

Result: pass
Output matched expected
```


### ✅ Test 24.15: UTF-8 no match

UTF-8 query with no matches

**Commands:**

```bash
fae utf8_test_dir/*.txt find 'title=="不存在的标题"'
```

**Output:**

```
# Output for Test 24.15: UTF-8 no match

$ fae utf8_test_dir/*.txt find 'title=="不存在的标题"'



(Expected: empty)

Result: pass
Correctly returned empty
```


---
Generated: Tue Jan 27 15:02:40 EST 2026
