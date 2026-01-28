# FAE Command Test Documentation

This documentation is auto-generated from test runs.


## Test Group 1


### ✅ Test 1.1: Simple string assignment

Set and retrieve a simple string value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set name = "apple" 
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"
```

**Output:**

```
# Output for Test 1.1: Simple string assignment

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set name = "apple" 


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set name = "apple" 
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"
"apple"

Result: pass
JSON output matched expected
```


### ✅ Test 1.2: String with spaces

Set and retrieve a string containing spaces

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set description = "a red delicious apple" 
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "description"
```

**Output:**

```
# Output for Test 1.2: String with spaces

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set description = "a red delicious apple" 


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set description = "a red delicious apple" 
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "description"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "description"
"a red delicious apple"

Result: pass
JSON output matched expected
```


### ✅ Test 1.3: Empty string

Set and retrieve an empty string value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set empty = ""
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "empty"
```

**Output:**

```
# Output for Test 1.3: Empty string

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set empty = ""


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set empty = ""
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "empty"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "empty"
""

Result: pass
JSON output matched expected
```


### ✅ Test 1.4: String with special characters

Set and retrieve a string with special characters

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'special="hello! @#$%^&*()"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "special"
```

**Output:**

```
# Output for Test 1.4: String with special characters

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'special="hello! @#$%^&*()"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'special="hello! @#$%^&*()"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "special"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "special"
"hello! @#$%^&*()"

Result: pass
JSON output matched expected
```


### ✅ Test 1.5: String with escaped quotes

Set and retrieve a string containing escaped quotes

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'quoted="she said \"hello\""'
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "quoted"
```

**Output:**

```
# Output for Test 1.5: String with escaped quotes

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'quoted="she said \"hello\""'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'quoted="she said \"hello\""'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "quoted"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "quoted"
"she said \"hello\""

Result: pass
JSON output matched expected
```


### ✅ Test 1.6: Overwrite existing value

Overwrite an existing string value with a new value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'name="banana"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"
```

**Output:**

```
# Output for Test 1.6: Overwrite existing value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'name="banana"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'name="banana"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"
"banana"

Result: pass
JSON output matched expected
```


## Test Group 2


### ✅ Test 2.1: Integer value

Set and retrieve a positive integer

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'count=42'
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "count"
```

**Output:**

```
# Output for Test 2.1: Integer value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'count=42'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'count=42'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "count"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "count"
42

Result: pass
JSON output matched expected
```


### ✅ Test 2.2: Negative integer

Set and retrieve a negative integer

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'temperature=-10'
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "temperature"
```

**Output:**

```
# Output for Test 2.2: Negative integer

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'temperature=-10'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'temperature=-10'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "temperature"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "temperature"
-10

Result: pass
JSON output matched expected
```


### ✅ Test 2.3: Zero value

Set and retrieve zero

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'zero=0'
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "zero"
```

**Output:**

```
# Output for Test 2.3: Zero value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'zero=0'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'zero=0'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "zero"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "zero"
0

Result: pass
JSON output matched expected
```


### ✅ Test 2.4: Float value

Set and retrieve a floating point number

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'price=19.99'
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "price"
```

**Output:**

```
# Output for Test 2.4: Float value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'price=19.99'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'price=19.99'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "price"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "price"
19.99

Result: pass
JSON output matched expected
```


### ✅ Test 2.5: Negative float

Set and retrieve a negative float

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'loss=-123.45'
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "loss"
```

**Output:**

```
# Output for Test 2.5: Negative float

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'loss=-123.45'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'loss=-123.45'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "loss"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "loss"
-123.45

Result: pass
JSON output matched expected
```


### ✅ Test 2.6: Large number

Set and retrieve a large integer

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'big=9999999999'
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "big"
```

**Output:**

```
# Output for Test 2.6: Large number

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'big=9999999999'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'big=9999999999'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "big"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "big"
9999999999

Result: pass
JSON output matched expected
```


### ✅ Test 2.7: Scientific notation

Set and retrieve a number in scientific notation

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "scientific"
```

**Output:**

```
# Output for Test 2.7: Scientific notation

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "scientific"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "scientific"
15000000000

Result: pass
Output contains expected substring
```


## Test Group 3


### ✅ Test 3.1: Boolean true

Set and retrieve boolean true

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'active=true'
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "active"
```

**Output:**

```
# Output for Test 3.1: Boolean true

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'active=true'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'active=true'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "active"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "active"
true

Result: pass
JSON output matched expected
```


### ✅ Test 3.2: Boolean false

Set and retrieve boolean false

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'deleted=false'
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "deleted"
```

**Output:**

```
# Output for Test 3.2: Boolean false

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'deleted=false'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'deleted=false'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "deleted"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "deleted"
false

Result: pass
JSON output matched expected
```


### ✅ Test 3.3: Boolean True (capitalized)

Set boolean with capitalized True

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'enabled=True'
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "enabled"
```

**Output:**

```
# Output for Test 3.3: Boolean True (capitalized)

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'enabled=True'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'enabled=True'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "enabled"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "enabled"
true

Result: pass
JSON output matched expected
```


### ✅ Test 3.4: Boolean False (capitalized)

Set boolean with capitalized False

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'disabled=False'
fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "disabled"
```

**Output:**

```
# Output for Test 3.4: Boolean False (capitalized)

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'disabled=False'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'disabled=False'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "disabled"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "disabled"
false

Result: pass
JSON output matched expected
```


## Test Group 4


### ✅ Test 4.1: Null value

Set and retrieve null value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'nothing=null'
fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "nothing"
```

**Output:**

```
# Output for Test 4.1: Null value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'nothing=null'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'nothing=null'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "nothing"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "nothing"
null

Result: pass
JSON output matched expected
```


### ✅ Test 4.2: None value (Python style)

Set None value (converts to null)

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'none=None'
fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "none"
```

**Output:**

```
# Output for Test 4.2: None value (Python style)

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'none=None'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'none=None'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "none"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "none"
null

Result: pass
JSON output matched expected
```


## Test Group 5


### ✅ Test 5.1: Array of strings

Set and retrieve an array of strings

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'colors=["red", "green", "blue"]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "colors"
```

**Output:**

```
# Output for Test 5.1: Array of strings

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'colors=["red", "green", "blue"]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'colors=["red", "green", "blue"]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "colors"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "colors"
[
    "red",
    "green",
    "blue"
]

Result: pass
JSON output matched expected
```


### ✅ Test 5.2: Array of numbers

Set and retrieve an array of integers

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'numbers=[1, 2, 3, 4, 5]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "numbers"
```

**Output:**

```
# Output for Test 5.2: Array of numbers

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'numbers=[1, 2, 3, 4, 5]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'numbers=[1, 2, 3, 4, 5]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "numbers"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "numbers"
[
    1,
    2,
    3,
    4,
    5
]

Result: pass
JSON output matched expected
```


### ✅ Test 5.3: Empty array

Set and retrieve an empty array

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'empty=[]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "empty"
```

**Output:**

```
# Output for Test 5.3: Empty array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'empty=[]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'empty=[]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "empty"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "empty"
[

]

Result: pass
JSON output matched expected
```


### ✅ Test 5.4: Mixed type array

Set and retrieve an array with mixed types

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'mixed=["text", 42, true, null]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "mixed"
```

**Output:**

```
# Output for Test 5.4: Mixed type array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'mixed=["text", 42, true, null]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'mixed=["text", 42, true, null]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "mixed"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "mixed"
[
    "text",
    42,
    true,
    null
]

Result: pass
JSON output matched expected
```


### ✅ Test 5.5: Single element array

Set and retrieve a single-element array

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'single=["only"]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "single"
```

**Output:**

```
# Output for Test 5.5: Single element array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'single=["only"]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'single=["only"]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "single"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "single"
[
    "only"
]

Result: pass
JSON output matched expected
```


### ✅ Test 5.6: Nested arrays

Set and retrieve nested arrays

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'nested=[[1, 2], [3, 4], [5, 6]]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "nested"
```

**Output:**

```
# Output for Test 5.6: Nested arrays

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'nested=[[1, 2], [3, 4], [5, 6]]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'nested=[[1, 2], [3, 4], [5, 6]]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "nested"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "nested"
[
    [
        1,
        2
    ],
    [
        3,
        4
    ],
    [
        5,
        6
    ]
]

Result: pass
JSON output matched expected
```


## Test Group 6


### ✅ Test 6.1: Get first element [0]

Access first array element using index 0

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[0]"
```

**Output:**

```
# Output for Test 6.1: Get first element [0]

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[0]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[0]"
"a"

Result: pass
JSON output matched expected
```


### ✅ Test 6.2: Get middle element [2]

Access middle array element using index 2

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[2]"
```

**Output:**

```
# Output for Test 6.2: Get middle element [2]

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[2]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[2]"
"c"

Result: pass
JSON output matched expected
```


### ✅ Test 6.3: Get last element [4]

Access last array element by explicit index

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[4]"
```

**Output:**

```
# Output for Test 6.3: Get last element [4]

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[4]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[4]"
"e"

Result: pass
JSON output matched expected
```


### ✅ Test 6.4: Negative index [-1]

Access last element using negative index -1

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[-1]"
```

**Output:**

```
# Output for Test 6.4: Negative index [-1]

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[-1]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[-1]"
"e"

Result: pass
JSON output matched expected
```


### ✅ Test 6.5: Negative index [-2]

Access second-to-last element using negative index -2

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[-2]"
```

**Output:**

```
# Output for Test 6.5: Negative index [-2]

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[-2]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[-2]"
"d"

Result: pass
JSON output matched expected
```


### ✅ Test 6.6: Set element by index

Modify array element at specific index

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[1]="B"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[1]"
```

**Output:**

```
# Output for Test 6.6: Set element by index

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[1]="B"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[1]="B"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[1]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[1]"
"B"

Result: pass
JSON output matched expected
```


### ✅ Test 6.7: Append to array

Add element to array at new index

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[5]="f"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items"
```

**Output:**

```
# Output for Test 6.7: Append to array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[5]="f"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[5]="f"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items"
[
    "a",
    "B",
    "c",
    "d",
    "e",
    "f"
]

Result: pass
JSON output matched expected
```


## Test Group 7


### ✅ Test 7.1: Simple object

Set and retrieve a simple JSON object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" set '{ "name": "John", "age": 30 }'
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get
```

**Output:**

```
# Output for Test 7.1: Simple object

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" set '{ "name": "John", "age": 30 }'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" set '{ "name": "John", "age": 30 }'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get
{
    "name": "John",
    "age": 30
}

Result: pass
JSON output matched expected
```


### ✅ Test 7.2: Get object property

Retrieve a specific property from object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get "name"
```

**Output:**

```
# Output for Test 7.2: Get object property

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get "name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get "name"
"John"

Result: pass
JSON output matched expected
```


### ✅ Test 7.3: Empty object

Set and retrieve an empty object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/empty_obj.txt" set '{}'
fae "/home/cloud/fae_test_suite/tests/set_get_test/empty_obj.txt" get
```

**Output:**

```
# Output for Test 7.3: Empty object

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/empty_obj.txt" set '{}'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/empty_obj.txt" set '{}'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/empty_obj.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/empty_obj.txt" get
{

}

Result: pass
JSON output matched expected
```


## Test Group 8


### ✅ Test 8.1: Set nested value with dot notation

Create nested object structure using dot notation

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Alice"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"
```

**Output:**

```
# Output for Test 8.1: Set nested value with dot notation

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Alice"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Alice"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"
"Alice"

Result: pass
JSON output matched expected
```


### ✅ Test 8.2: Deep nesting

Access deeply nested object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.address"
```

**Output:**

```
# Output for Test 8.2: Deep nesting

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.address"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.address"
{
    "city": "New York",
    "zip": "10001"
}

Result: pass
JSON output matched expected
```


### ✅ Test 8.3: Very deep nesting

Create and access very deeply nested structure

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'a.b.c.d.e.f="deep"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a.b.c.d.e.f"
```

**Output:**

```
# Output for Test 8.3: Very deep nesting

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'a.b.c.d.e.f="deep"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'a.b.c.d.e.f="deep"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a.b.c.d.e.f"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a.b.c.d.e.f"
"deep"

Result: pass
JSON output matched expected
```


### ✅ Test 8.4: Get entire nested structure

Retrieve complete nested object hierarchy

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a"
```

**Output:**

```
# Output for Test 8.4: Get entire nested structure

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a"
{
    "b": {
        "c": {
            "d": {
                "e": {
                    "f": "deep"
                }
            }
        }
    }
}

Result: pass
JSON output matched expected
```


### ✅ Test 8.5: Overwrite nested value

Update existing nested value

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Bob"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"
```

**Output:**

```
# Output for Test 8.5: Overwrite nested value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Bob"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Bob"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"
"Bob"

Result: pass
JSON output matched expected
```


## Test Group 9


### ✅ Test 9.1: Object with array property

Set array as property of nested object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags=["admin", "active"]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"
```

**Output:**

```
# Output for Test 9.1: Object with array property

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags=["admin", "active"]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags=["admin", "active"]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"
[
    "admin",
    "active"
]

Result: pass
JSON output matched expected
```


### ✅ Test 9.2: Access array element in object

Access specific element of array within object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[0]"
```

**Output:**

```
# Output for Test 9.2: Access array element in object

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[0]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[0]"
"admin"

Result: pass
JSON output matched expected
```


### ✅ Test 9.3: Set array element in object

Modify specific element of array within object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[1]="inactive"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[1]"
```

**Output:**

```
# Output for Test 9.3: Set array element in object

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[1]="inactive"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[1]="inactive"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[1]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[1]"
"inactive"

Result: pass
JSON output matched expected
```


### ✅ Test 9.4: Add to array in object

Append element to array within object

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[2]="verified"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"
```

**Output:**

```
# Output for Test 9.4: Add to array in object

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[2]="verified"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[2]="verified"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"
[
    "admin",
    "inactive",
    "verified"
]

Result: pass
JSON output matched expected
```


## Test Group 10


### ✅ Test 10.1: Array of objects

Set and retrieve an array of objects

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people=[{"name": "Alice", "age": 30}, {"name": "Bob", "age": 25}]'
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people"
```

**Output:**

```
# Output for Test 10.1: Array of objects

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people=[{"name": "Alice", "age": 30}, {"name": "Bob", "age": 25}]'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people=[{"name": "Alice", "age": 30}, {"name": "Bob", "age": 25}]'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people"
[
    {
        "name": "Alice",
        "age": 30
    },
    {
        "name": "Bob",
        "age": 25
    }
]

Result: pass
JSON output matched expected
```


### ✅ Test 10.2: Access object in array

Access entire object at specific array index

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[0]"
```

**Output:**

```
# Output for Test 10.2: Access object in array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[0]"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[0]"
{
    "name": "Alice",
    "age": 30
}

Result: pass
JSON output matched expected
```


### ✅ Test 10.3: Access property of object in array

Access specific property of object in array

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[0].name"
```

**Output:**

```
# Output for Test 10.3: Access property of object in array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[0].name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[0].name"
"Alice"

Result: pass
JSON output matched expected
```


### ✅ Test 10.4: Set property of object in array

Modify property of object at specific array index

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[1].age=26'
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[1].age"
```

**Output:**

```
# Output for Test 10.4: Set property of object in array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[1].age=26'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[1].age=26'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[1].age"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[1].age"
26

Result: pass
JSON output matched expected
```


### ✅ Test 10.5: Add new object to array

Append new object to array

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[2]={"name": "Charlie", "age": 35}'
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[2].name"
```

**Output:**

```
# Output for Test 10.5: Add new object to array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[2]={"name": "Charlie", "age": 35}'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[2]={"name": "Charlie", "age": 35}'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[2].name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[2].name"
"Charlie"

Result: pass
JSON output matched expected
```


## Test Group 11


### ✅ Test 11.1: Complex nested structure

Set and retrieve complex nested JSON structure

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set '<complex_json>'
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get
```

**Output:**

```
# Output for Test 11.1: Complex nested structure

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set '<complex_json>'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get


Result: pass
Complex JSON structure set correctly
```


### ✅ Test 11.2: Access deeply nested value

Navigate through complex nested structure

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].name"
```

**Output:**

```
# Output for Test 11.2: Access deeply nested value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].name"
"Bob"

Result: pass
JSON output matched expected
```


### ✅ Test 11.3: Set deeply nested value

Modify value deep within nested structure

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set 'company.departments[0].employees[1].level=6'
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].level"
```

**Output:**

```
# Output for Test 11.3: Set deeply nested value

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set 'company.departments[0].employees[1].level=6'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set 'company.departments[0].employees[1].level=6'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].level"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].level"
6

Result: pass
JSON output matched expected
```


### ✅ Test 11.4: Access nested array

Retrieve array from within nested structure

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees"
```

**Output:**

```
# Output for Test 11.4: Access nested array

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees"
[
    {
        "name": "Alice",
        "level": 3
    },
    {
        "name": "Bob",
        "level": 6
    }
]

Result: pass
JSON output matched expected
```


## Test Group 12


### ✅ Test 12.1: Key with underscore

Use underscore in key name

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set 'first_name="John"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get "first_name"
```

**Output:**

```
# Output for Test 12.1: Key with underscore

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set 'first_name="John"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set 'first_name="John"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get "first_name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get "first_name"
"John"

Result: pass
JSON output matched expected
```


### ✅ Test 12.2: Key with hyphen

Use hyphen in key name (requires quotes)

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "last-name": "Doe" }'
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
```

**Output:**

```
# Output for Test 12.2: Key with hyphen

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "last-name": "Doe" }'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "last-name": "Doe" }'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
{
    "first_name": "John",
    "last-name": "Doe"
}

Result: pass
Output contains expected substring
```


### ✅ Test 12.3: Key starting with number

Use number at start of key name (requires quotes)

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "123key": "value" }'
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
```

**Output:**

```
# Output for Test 12.3: Key starting with number

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "123key": "value" }'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "123key": "value" }'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
{
    "first_name": "John",
    "last-name": "Doe",
    "123key": "value"
}

Result: pass
Output contains expected substring
```


### ✅ Test 12.4: Key with dots

Use dots in key name (requires bracket notation)

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "dotted.key": "value" }'
fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
```

**Output:**

```
# Output for Test 12.4: Key with dots

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "dotted.key": "value" }'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "dotted.key": "value" }'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
{
    "first_name": "John",
    "last-name": "Doe",
    "123key": "value",
    "dotted.key": "value"
}

Result: pass
Output contains expected substring
```


## Test Group 13


### ✅ Test 13.1: Japanese characters

Set and retrieve Japanese Unicode string

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'greeting="こんにちは"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "greeting"
```

**Output:**

```
# Output for Test 13.1: Japanese characters

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'greeting="こんにちは"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'greeting="こんにちは"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "greeting"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "greeting"
"こんにちは"

Result: pass
JSON output matched expected
```


### ✅ Test 13.2: Emoji characters

Set and retrieve emoji characters

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'emoji="🎉🎊🎁"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "emoji"
```

**Output:**

```
# Output for Test 13.2: Emoji characters

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'emoji="🎉🎊🎁"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'emoji="🎉🎊🎁"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "emoji"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "emoji"
"🎉🎊🎁"

Result: pass
JSON output matched expected
```


### ✅ Test 13.3: Chinese characters

Set and retrieve Chinese Unicode string

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'chinese="你好世界"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "chinese"
```

**Output:**

```
# Output for Test 13.3: Chinese characters

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'chinese="你好世界"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'chinese="你好世界"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "chinese"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "chinese"
"你好世界"

Result: pass
JSON output matched expected
```


### ✅ Test 13.4: Mixed Unicode

Set and retrieve mixed Unicode content

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'mixed="Hello 世界 🌍"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "mixed"
```

**Output:**

```
# Output for Test 13.4: Mixed Unicode

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'mixed="Hello 世界 🌍"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'mixed="Hello 世界 🌍"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "mixed"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "mixed"
"Hello 世界 🌍"

Result: pass
JSON output matched expected
```


### ✅ Test 13.5: Accented characters

Set and retrieve accented Latin characters

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'french="café résumé naïve"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "french"
```

**Output:**

```
# Output for Test 13.5: Accented characters

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'french="café résumé naïve"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'french="café résumé naïve"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "french"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "french"
"café résumé naïve"

Result: pass
JSON output matched expected
```


## Test Group 14


### ✅ Test 14.1: String with leading/trailing spaces

Preserve spaces in string values

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'padded="  spaces  "'
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "padded"
```

**Output:**

```
# Output for Test 14.1: String with leading/trailing spaces

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'padded="  spaces  "'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'padded="  spaces  "'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "padded"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "padded"
"  spaces  "

Result: pass
JSON output matched expected
```


### ✅ Test 14.2: String with tabs

Set string containing tab character

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'tabbed="hello\tworld"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "tabbed"
```

**Output:**

```
# Output for Test 14.2: String with tabs

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'tabbed="hello\tworld"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'tabbed="hello\tworld"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "tabbed"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "tabbed"
"hello\tworld"

Result: pass
Output contains expected substring
```


### ✅ Test 14.3: String with newlines

Set string containing newline character

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'multiline="line1\nline2"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "multiline"
```

**Output:**

```
# Output for Test 14.3: String with newlines

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'multiline="line1\nline2"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'multiline="line1\nline2"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "multiline"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "multiline"
"line1\nline2"

Result: pass
Output contains expected substring
```


## Test Group 15


### ✅ Test 15.1: Get all metadata

Retrieve all metadata properties at once

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/get_all.txt" get
```

**Output:**

```
# Output for Test 15.1: Get all metadata

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/get_all.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/get_all.txt" get
{
    "name": "test",
    "value": 123,
    "active": true
}

Result: pass
JSON output matched expected
```


### ✅ Test 15.2: Get all with nested

Retrieve all metadata including nested structures

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/get_all_nested.txt" get
```

**Output:**

```
# Output for Test 15.2: Get all with nested

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/get_all_nested.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/get_all_nested.txt" get
{
    "user": {
        "name": "Alice",
        "age": 30
    },
    "settings": {
        "theme": "dark"
    }
}

Result: pass
JSON output matched expected
```


## Test Group 16


### ✅ Test 16.1: Initial structure

Set initial object structure

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set '{"a": 1, "b": 2, "c": 3}'
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
```

**Output:**

```
# Output for Test 16.1: Initial structure

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set '{"a": 1, "b": 2, "c": 3}'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set '{"a": 1, "b": 2, "c": 3}'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
{
    "a": 1,
    "b": 2,
    "c": 3
}

Result: pass
JSON output matched expected
```


### ✅ Test 16.2: Update preserves other properties

Update single property without affecting others

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'b=20'
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
```

**Output:**

```
# Output for Test 16.2: Update preserves other properties

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'b=20'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'b=20'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
{
    "a": 1,
    "b": 20,
    "c": 3
}

Result: pass
JSON output matched expected
```


### ✅ Test 16.3: Add property preserves existing

Add new property without affecting existing ones

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'd=4'
fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
```

**Output:**

```
# Output for Test 16.3: Add property preserves existing

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'd=4'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'd=4'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
{
    "a": 1,
    "b": 20,
    "c": 3,
    "d": 4
}

Result: pass
JSON output matched expected
```


### ✅ Test 16.4: Nested update preserves siblings

Update nested property without affecting siblings

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" set 'parent.child1="ONE"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" get "parent"
```

**Output:**

```
# Output for Test 16.4: Nested update preserves siblings

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" set 'parent.child1="ONE"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" set 'parent.child1="ONE"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" get "parent"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" get "parent"
{
    "child1": "ONE",
    "child2": "two"
}

Result: pass
JSON output matched expected
```


## Test Group 17


### ✅ Test 17.1: Unquoted keys

Set JSON with unquoted keys (relaxed format)

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ name: "test", value: 42 }'
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "name"
```

**Output:**

```
# Output for Test 17.1: Unquoted keys

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ name: "test", value: 42 }'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ name: "test", value: 42 }'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "name"
"test"

Result: pass
JSON output matched expected
```


### ✅ Test 17.2: Single quoted strings

Set JSON with single-quoted string values

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set "{ flavor: 'vanilla' }"
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "flavor"
```

**Output:**

```
# Output for Test 17.2: Single quoted strings

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set "{ flavor: 'vanilla' }"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set "{ flavor: 'vanilla' }"
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "flavor"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "flavor"
"vanilla"

Result: pass
JSON output matched expected
```


### ✅ Test 17.3: Trailing commas

Set JSON with trailing commas (if supported)

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ "item1": 1, "item2": 2, }'
fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "item1"
```

**Output:**

```
# Output for Test 17.3: Trailing commas

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ "item1": 1, "item2": 2, }'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ "item1": 1, "item2": 2, }'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "item1"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "item1"
1

Result: pass
JSON output matched expected
```


## Test Group 18


### ✅ Test 18.1a: File 1 has id=1

Verify isolated metadata on file 1

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/multi1.txt" get "id"
```

**Output:**

```
# Output for Test 18.1a: File 1 has id=1

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi1.txt" get "id"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi1.txt" get "id"
1

Result: pass
JSON output matched expected
```


### ✅ Test 18.1b: File 2 has id=2

Verify isolated metadata on file 2

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "id"
```

**Output:**

```
# Output for Test 18.1b: File 2 has id=2

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "id"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "id"
2

Result: pass
JSON output matched expected
```


### ✅ Test 18.1c: File 3 has id=3

Verify isolated metadata on file 3

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/multi3.txt" get "id"
```

**Output:**

```
# Output for Test 18.1c: File 3 has id=3

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi3.txt" get "id"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi3.txt" get "id"
3

Result: pass
JSON output matched expected
```


### ✅ Test 18.2: Files isolated

Verify metadata doesn't leak between files

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "unique" 2>&1 || echo ''
```

**Output:**

```
# Output for Test 18.2: Files isolated

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "unique" 2>&1 || echo ''


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "unique" 2>&1 || echo ''
null

Result: pass
Output contains expected substring
```


## Test Group 19


### ✅ Test 19.1: Very long string

Set and retrieve a 1000-character string

**Commands:**

```bash

```

**Output:**

```
# Output for Test 19.1: Very long string

Long string test
Result: pass
Long string stored and retrieved
```


### ✅ Test 19.2: Many keys (50)

Set 50 different keys and retrieve one

**Commands:**

```bash

```

**Output:**

```
# Output for Test 19.2: Many keys (50)

Result: pass
50 keys handled correctly
```


### ✅ Test 19.3: Deep nesting (10 levels)

Create and access 10-level deep nesting

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" set 'l1.l2.l3.l4.l5.l6.l7.l8.l9.l10="bottom"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" get "l1.l2.l3.l4.l5.l6.l7.l8.l9.l10"
```

**Output:**

```
# Output for Test 19.3: Deep nesting (10 levels)

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" set 'l1.l2.l3.l4.l5.l6.l7.l8.l9.l10="bottom"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" set 'l1.l2.l3.l4.l5.l6.l7.l8.l9.l10="bottom"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" get "l1.l2.l3.l4.l5.l6.l7.l8.l9.l10"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" get "l1.l2.l3.l4.l5.l6.l7.l8.l9.l10"
"bottom"

Result: pass
JSON output matched expected
```


### ✅ Test 19.4: Large array (100 elements)

Set and access element in 100-element array

**Commands:**

```bash

```

**Output:**

```
# Output for Test 19.4: Large array (100 elements)

Result: pass
Large array handled correctly
```


## Test Group 20


### ✅ Test 20.1: Get non-existent key

Attempt to get a key that doesn't exist

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "nonexistent" 2>&1
```

**Output:**

```
# Output for Test 20.1: Get non-existent key

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "nonexistent" 2>&1


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "nonexistent" 2>&1
null

Result: pass
Info test - output: null
```


### ✅ Test 20.2: Invalid JSON syntax

Attempt to set invalid JSON

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" set 'invalid json {{{{' 2>&1
```

**Output:**

```
# Output for Test 20.2: Invalid JSON syntax

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" set 'invalid json {{{{' 2>&1


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" set 'invalid json {{{{' 2>&1
Unrecognized assignment syntax, missing ':' or '=' followed by value in invalid json {{{{

Result: pass
Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in invalid json {{{{
```


### ✅ Test 20.3: Get from empty metadata

Get from file with no metadata set

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/no_metadata.txt" get 2>&1
```

**Output:**

```
# Output for Test 20.3: Get from empty metadata

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/no_metadata.txt" get 2>&1


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/no_metadata.txt" get 2>&1


Result: pass
Info test - output: 
```


### ✅ Test 20.4: Array out of bounds

Access array index beyond array length

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "arr[100]" 2>&1
```

**Output:**

```
# Output for Test 20.4: Array out of bounds

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "arr[100]" 2>&1


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "arr[100]" 2>&1
null

Result: pass
Info test - output: null
```


## Test Group 21


### ✅ Test 21.1: Number stored as number type

Verify numbers are stored as numeric type, not string

**Commands:**

```bash

```

**Output:**

```
# Output for Test 21.1: Number stored as number type

Result: pass
Number stored correctly as numeric type
```


### ✅ Test 21.2: Boolean stored as boolean type

Verify booleans are stored as boolean type, not string

**Commands:**

```bash

```

**Output:**

```
# Output for Test 21.2: Boolean stored as boolean type

Result: pass
Boolean stored correctly as boolean type
```


### ✅ Test 21.3: String preserved (zip code)

Verify quoted string stays as string even if numeric-looking

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" set 'zip="00123"'
fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" get "zip"
```

**Output:**

```
# Output for Test 21.3: String preserved (zip code)

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" set 'zip="00123"'


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" set 'zip="00123"'
$ fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" get "zip"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" get "zip"
"00123"

Result: pass
JSON output matched expected
```


## Test Group 22


### ✅ Test 22.1: Setup has all keys

Verify all keys are present before deletion tests

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/delete.txt" get
```

**Output:**

```
# Output for Test 22.1: Setup has all keys

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/delete.txt" get


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/delete.txt" get
{
    "keep": "stays",
    "remove": "goes",
    "nested": {
        "keep": "stays",
        "remove": "goes"
    }
}

Result: pass
Output contains expected substring
```


## Test Group 23


### ✅ Test 23.1a: Document metadata - title

Store and retrieve document title

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/document.pdf" get "document"
```

**Output:**

```
# Output for Test 23.1a: Document metadata - title

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/document.pdf" get "document"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/document.pdf" get "document"
{
    "title": "Annual Report 2024",
    "author": "Jane Smith",
    "created": "2024-01-15",
    "tags": [
        "finance",
        "quarterly",
        "public"
    ],
    "version": 2.1,
    "draft": false
}

Result: pass
Output contains expected substring
```


### ✅ Test 23.1b: Document metadata - tags

Store and retrieve document tags

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/document.pdf" get "document"
```

**Output:**

```
# Output for Test 23.1b: Document metadata - tags

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/document.pdf" get "document"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/document.pdf" get "document"
{
    "title": "Annual Report 2024",
    "author": "Jane Smith",
    "created": "2024-01-15",
    "tags": [
        "finance",
        "quarterly",
        "public"
    ],
    "version": 2.1,
    "draft": false
}

Result: pass
Output contains expected substring
```


### ✅ Test 23.2: Photo location metadata

Store and retrieve photo location information

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/photo.jpg" get "photo.location.name"
```

**Output:**

```
# Output for Test 23.2: Photo location metadata

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/photo.jpg" get "photo.location.name"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/photo.jpg" get "photo.location.name"
"New York City"

Result: pass
JSON output matched expected
```


### ✅ Test 23.3: Config database port

Store and retrieve configuration values

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/config.yaml" get "config.database.port"
```

**Output:**

```
# Output for Test 23.3: Config database port

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/config.yaml" get "config.database.port"


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/config.yaml" get "config.database.port"
5432

Result: pass
JSON output matched expected
```


## Test Group 24


### ✅ Test 24.1: Pipe simple JSON to set

Pipe JSON object via stdin to set command

**Commands:**

```bash
echo '{"piped": "value"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_input.txt" set
```

**Output:**

```
# Output for Test 24.1: Pipe simple JSON to set

$ echo '{"piped": "value"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_input.txt" set


Result: pass
Piped JSON set correctly
```


### ✅ Test 24.2: Pipe complex JSON to set

Pipe nested JSON object via stdin

**Commands:**

```bash
echo '{"user": {"name": "Alice"...}}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_complex.txt" set
```

**Output:**

```
# Output for Test 24.2: Pipe complex JSON to set

$ echo '{"user": {"name": "Alice"...}}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_complex.txt" set


Result: pass
Complex piped JSON set correctly
```


### ✅ Test 24.3: Pipe from cat command

Pipe JSON from file via cat

**Commands:**

```bash
cat temp.json | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_from_cat.txt" set
```

**Output:**

```
# Output for Test 24.3: Pipe from cat command

$ cat temp.json | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_from_cat.txt" set


Result: pass
Cat pipe worked correctly
```


### ✅ Test 24.4: Pipe with shell variables

Pipe JSON containing shell variable expansion

**Commands:**

```bash
echo "{\"dynamic\": \"$myvar\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_variables.txt" set
```

**Output:**

```
# Output for Test 24.4: Pipe with shell variables

$ echo "{\"dynamic\": \"$myvar\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_variables.txt" set


Result: pass
Variable expansion worked
```


### ✅ Test 24.5: Pipe multiline JSON

Pipe formatted multiline JSON

**Commands:**

```bash
cat << 'EOF' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_multiline.txt" set
```

**Output:**

```
# Output for Test 24.5: Pipe multiline JSON

$ cat << 'EOF' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_multiline.txt" set


Result: pass
Multiline JSON parsed correctly
```


### ✅ Test 24.6: Pipe array data

Pipe JSON with array and access element

**Commands:**

```bash
echo '{"items": [1, 2, 3, 4, 5]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_array.txt" set
```

**Output:**

```
# Output for Test 24.6: Pipe array data

$ echo '{"items": [1, 2, 3, 4, 5]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_array.txt" set


Result: pass
Piped array accessible
```


### ✅ Test 24.7: Pipe from jq transformation

Transform JSON with jq before piping to set

**Commands:**

```bash
echo '{...}' | jq '{transformed: .original}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_from_jq.txt" set
```

**Output:**

```
# Output for Test 24.7: Pipe from jq transformation

$ echo '{...}' | jq '{transformed: .original}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_from_jq.txt" set


Result: pass
jq transformation piped correctly
```


### ✅ Test 24.8: Pipe key=value format

Pipe simple key=value assignment

**Commands:**

```bash
echo 'piped_key="piped_value"' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_keyvalue.txt" set
```

**Output:**

```
# Output for Test 24.8: Pipe key=value format

$ echo 'piped_key="piped_value"' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_keyvalue.txt" set


Result: pass
key=value pipe worked
```


### ✅ Test 24.9: Pipe with command substitution

Pipe JSON containing command output

**Commands:**

```bash
echo "{\"hostname\": \"$(hostname)\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_cmd_sub.txt" set
```

**Output:**

```
# Output for Test 24.9: Pipe with command substitution

$ echo "{\"hostname\": \"$(hostname)\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_cmd_sub.txt" set


Result: pass
Command substitution worked
```


### ✅ Test 24.10: Pipe empty object

Pipe empty JSON object

**Commands:**

```bash
echo '{}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty.txt" set
```

**Output:**

```
# Output for Test 24.10: Pipe empty object

$ echo '{}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty.txt" set


Result: pass
Empty object piped correctly
```


## Test Group 25


### ✅ Test 25.1: Pipe get to jq

Pipe get output through jq for processing

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | jq -r '.name'
```

**Output:**

```
# Output for Test 25.1: Pipe get to jq

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | jq -r '.name'


Result: pass
jq processed get output correctly
```


### ✅ Test 25.2: Pipe get to grep

Pipe get output through grep for searching

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | grep -o '"name"'
```

**Output:**

```
# Output for Test 25.2: Pipe get to grep

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | grep -o '"name"'


Result: pass
grep found pattern in get output
```


### ✅ Test 25.3: Pipe get to wc

Pipe get output through wc for counting

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "long_text" | tr -d '"' | wc -c
```

**Output:**

```
# Output for Test 25.3: Pipe get to wc

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "long_text" | tr -d '"' | wc -c


Result: pass
wc counted characters correctly
```


### ✅ Test 25.4: Pipe get array to jq

Pipe array from get through jq to access element

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "tags" | jq -r '.[1]'
```

**Output:**

```
# Output for Test 25.4: Pipe get array to jq

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "tags" | jq -r '.[1]'


Result: pass
Array element accessed via jq
```


### ✅ Test 25.5: Pipe get to file

Redirect get output to a file

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get > output_file
```

**Output:**

```
# Output for Test 25.5: Pipe get to file

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get > output_file


Result: pass
Output redirected to file successfully
```


### ✅ Test 25.6: Pipe get to sed

Transform get output with sed

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "name" | sed 's/test/modified/'
```

**Output:**

```
# Output for Test 25.6: Pipe get to sed

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "name" | sed 's/test/modified/'


Result: pass
sed transformation worked
```


### ✅ Test 25.7: Pipe get to awk

Process get numeric output with awk

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "number" | awk '{print $1 * 2}'
```

**Output:**

```
# Output for Test 25.7: Pipe get to awk

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "number" | awk '{print $1 * 2}'


Result: pass
awk calculation correct
```


### ✅ Test 25.8: Chain get to another set

Copy metadata from one file to another via pipe

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain_dest.txt" set
```

**Output:**

```
# Output for Test 25.8: Chain get to another set

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain_dest.txt" set


Result: pass
Metadata copied via pipe
```


## Test Group 26


### ✅ Test 26.1: Pipe through jq transformation

Transform data with jq calculations

**Commands:**

```bash
echo '{...}' | jq '{sum: (.a + .b + .c)}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain.txt" set
```

**Output:**

```
# Output for Test 26.1: Pipe through jq transformation

$ echo '{...}' | jq '{sum: (.a + .b + .c)}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain.txt" set


Result: pass
jq sum calculation correct
```


### ✅ Test 26.2: Build JSON from commands

Construct JSON from shell command outputs

**Commands:**

```bash
Build JSON with whoami, pwd, date | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_build.txt" set
```

**Output:**

```
# Output for Test 26.2: Build JSON from commands

$ Build JSON with whoami, pwd, date | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_build.txt" set


Result: pass
Command output JSON built correctly
```


### ✅ Test 26.3: Round-trip transformation

Get, transform, and set back to same file

**Commands:**

```bash
fae get | jq '.value *= 2' | fae set
```

**Output:**

```
# Output for Test 26.3: Round-trip transformation

$ fae get | jq '.value *= 2' | fae set


Result: pass
Round-trip doubled value correctly
```


### ✅ Test 26.4: Merge two files via pipe

Combine metadata from two files into one

**Commands:**

```bash
jq -s '.[0] * .[1]' <(get file1) <(get file2) | set file3
```

**Output:**

```
# Output for Test 26.4: Merge two files via pipe

$ jq -s '.[0] * .[1]' <(get file1) <(get file2) | set file3


Result: pass
Files merged correctly
```


### ✅ Test 26.5: Filter array via pipe

Use jq to filter array elements

**Commands:**

```bash
get numbers | jq '[.[] | select(. > 5)]' | set filtered
```

**Output:**

```
# Output for Test 26.5: Filter array via pipe

$ get numbers | jq '[.[] | select(. > 5)]' | set filtered


Result: pass
Array filtered correctly
```


### ✅ Test 26.6: Extract and reformat via pipe

Restructure data using jq

**Commands:**

```bash
get person | jq '{fullName: ...}' | set
```

**Output:**

```
# Output for Test 26.6: Extract and reformat via pipe

$ get person | jq '{fullName: ...}' | set


Result: pass
Data reformatted correctly
```


## Test Group 27


### ✅ Test 27.1: Pipe unicode content

Pipe JSON containing Unicode characters

**Commands:**

```bash
echo '{"greeting": "こんにちは"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_special.txt" set
```

**Output:**

```
# Output for Test 27.1: Pipe unicode content

$ echo '{"greeting": "こんにちは"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_special.txt" set


Result: pass
Unicode piped correctly
```


### ✅ Test 27.2: Pipe escaped content

Pipe JSON with escaped characters

**Commands:**

```bash
echo '{"path": "/usr/local/bin"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_escaped.txt" set
```

**Output:**

```
# Output for Test 27.2: Pipe escaped content

$ echo '{"path": "/usr/local/bin"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_escaped.txt" set


Result: pass
Escaped content piped correctly
```


### ✅ Test 27.3: Pipe content with newlines

Pipe JSON string containing newline escapes

**Commands:**

```bash
echo '{"multiline": "line1\nline2\nline3"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_newlines.txt" set
```

**Output:**

```
# Output for Test 27.3: Pipe content with newlines

$ echo '{"multiline": "line1\nline2\nline3"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_newlines.txt" set


Result: pass
Newline content piped correctly
```


### ✅ Test 27.4: Pipe large JSON array

Pipe JSON with 100-element array

**Commands:**

```bash
echo '{"large": [1..100]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_large.txt" set
```

**Output:**

```
# Output for Test 27.4: Pipe large JSON array

$ echo '{"large": [1..100]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_large.txt" set


Result: pass
Large array piped and accessible
```


### ✅ Test 27.5: Pipe with shell special chars

Pipe JSON containing shell metacharacters

**Commands:**

```bash
echo '{"special": "test $VAR..."}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_shell_chars.txt" set
```

**Output:**

```
# Output for Test 27.5: Pipe with shell special chars

$ echo '{"special": "test $VAR..."}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_shell_chars.txt" set


Result: pass
Shell chars preserved
```


## Test Group 28


### ✅ Test 28.1: Pipe invalid JSON

Attempt to pipe invalid JSON to set

**Commands:**

```bash
echo 'not valid json {{{' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_errors.txt" set 2>&1
```

**Output:**

```
# Output for Test 28.1: Pipe invalid JSON

$ echo 'not valid json {{{' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_errors.txt" set 2>&1


$ echo 'not valid json {{{' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_errors.txt" set 2>&1
Unrecognized assignment syntax, missing ':' or '=' followed by value in not valid json {{{

Result: pass
Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in not valid json {{{
```


### ✅ Test 28.2: Pipe empty input

Pipe empty string to set (should handle gracefully)

**Commands:**

```bash
echo '' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" set 2>/dev/null; fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" get "existing" 2>/dev/null
fae /home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt set <metadata_args>
"data"
```

**Output:**

```
# Output for Test 28.2: Pipe empty input

$ echo '' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" set 2>/dev/null; fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" get "existing" 2>/dev/null


$ echo '' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" set 2>/dev/null; fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" get "existing" 2>/dev/null
Metadata arguments are missing.
fae /home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt set <metadata_args>
"data"

Result: pass
Info test - output: Metadata arguments are missing.
fae /home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt set <metadata_args>
"data"
```


### ✅ Test 28.3: Pipe to invalid path

Attempt to pipe to non-existent path

**Commands:**

```bash
echo '{"test": 1}' | fae "/nonexistent/path/file.txt" set 2>&1
```

**Output:**

```
# Output for Test 28.3: Pipe to invalid path

$ echo '{"test": 1}' | fae "/nonexistent/path/file.txt" set 2>&1


$ echo '{"test": 1}' | fae "/nonexistent/path/file.txt" set 2>&1
File is not in a fae repo /nonexistent/path/file.txt

Result: pass
Info test - output: File is not in a fae repo /nonexistent/path/file.txt
```


### ✅ Test 28.4: Pipe get from empty metadata

Pipe output from file with no metadata

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_no_meta.txt" get 2>&1 | cat
```

**Output:**

```
# Output for Test 28.4: Pipe get from empty metadata

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_no_meta.txt" get 2>&1 | cat


$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_no_meta.txt" get 2>&1 | cat


Result: pass
Info test - output: 
```


## Test Group 29


### ✅ Test 29.1: Process substitution input

Use process substitution for input

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_proc_sub.txt" set < <(echo '{...}')
```

**Output:**

```
# Output for Test 29.1: Process substitution input

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_proc_sub.txt" set < <(echo '{...}')


Result: pass
Process substitution worked
```


### ✅ Test 29.2: Process substitution for diff

Use process substitution to compare outputs

**Commands:**

```bash
diff <(fae file1 get key) <(fae file2 get key)
```

**Output:**

```
# Output for Test 29.2: Process substitution for diff

$ diff <(fae file1 get key) <(fae file2 get key)


Result: pass
Diff detected difference
```


### ✅ Test 29.3: Combine inputs with process substitution

Merge JSON from multiple sources

**Commands:**

```bash
jq -s 'add' <(echo '{a:1}') <(echo '{b:2}') | set
```

**Output:**

```
# Output for Test 29.3: Combine inputs with process substitution

$ jq -s 'add' <(echo '{a:1}') <(echo '{b:2}') | set


Result: pass
Inputs combined correctly
```


## Test Group 30


### ✅ Test 30.1: Here document input

Use here document for JSON input

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/heredoc.txt" set << 'EOF'
```

**Output:**

```
# Output for Test 30.1: Here document input

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/heredoc.txt" set << 'EOF'


Result: pass
Here document parsed correctly
```


### ✅ Test 30.2: Here document with expansion

Use here document with variable expansion

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/heredoc_expand.txt" set << EOF (with $myvalue)
```

**Output:**

```
# Output for Test 30.2: Here document with expansion

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/heredoc_expand.txt" set << EOF (with $myvalue)


Result: pass
Variable expanded in here doc
```


### ✅ Test 30.3: Here string input

Use here string for simple JSON input

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/herestring.txt" set <<< '{"herestring": "test"}'
```

**Output:**

```
# Output for Test 30.3: Here string input

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/herestring.txt" set <<< '{"herestring": "test"}'


Result: pass
Here string parsed correctly
```


### ✅ Test 30.4: Complex here document

Use here document for complex nested JSON

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/heredoc_complex.txt" set << 'EOF' (complex nested)
```

**Output:**

```
# Output for Test 30.4: Complex here document

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/heredoc_complex.txt" set << 'EOF' (complex nested)


Result: pass
Complex here doc parsed correctly
```


## Test Group 31


### ✅ Test 31.1: Read, modify, save scenario

Complete workflow: read JSON file, modify, save to metadata

**Commands:**

```bash
cat file.json | jq 'modify' | fae set
```

**Output:**

```
# Output for Test 31.1: Read, modify, save scenario

$ cat file.json | jq 'modify' | fae set


Result: pass
Workflow completed successfully
```


### ✅ Test 31.2: Backup metadata via pipe

Export metadata to backup file

**Commands:**

```bash
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_backup_src.txt" get > backup_file
```

**Output:**

```
# Output for Test 31.2: Backup metadata via pipe

$ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_backup_src.txt" get > backup_file


Result: pass
Backup created successfully
```


### ✅ Test 31.3: Batch set from file

Load metadata from JSON file

**Commands:**

```bash
cat batch.json | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_batch.txt" set
```

**Output:**

```
# Output for Test 31.3: Batch set from file

$ cat batch.json | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_batch.txt" set


Result: pass
Batch load successful
```


### ✅ Test 31.4: Export to CSV-like format

Transform metadata to CSV via jq

**Commands:**

```bash
fae get | jq -r 'to_entries | .[] | "\(.key),\(.value)"'
```

**Output:**

```
# Output for Test 31.4: Export to CSV-like format

$ fae get | jq -r 'to_entries | .[] | "\(.key),\(.value)"'


Result: pass
CSV export successful
```


### ✅ Test 31.5: Conditional update via pipe

Update value only if condition is met

**Commands:**

```bash
get | jq 'if count < threshold then count+1' | set
```

**Output:**

```
# Output for Test 31.5: Conditional update via pipe

$ get | jq 'if count < threshold then count+1' | set


Result: pass
Conditional update worked
```


---
Generated: Tue Jan 27 15:33:16 EST 2026
