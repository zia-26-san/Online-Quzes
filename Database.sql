create Quizs
use Quizs

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    confirm_password VARCHAR(255)NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create the FeedBack table
use Quizs
CREATE TABLE feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    rating INT NOT NULL,
    message TEXT NOT NULL,
    submission_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create the C_questions table
use Quizs
CREATE TABLE c_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a TEXT NOT NULL,
    option_b TEXT NOT NULL,
    option_c TEXT NOT NULL,
    option_d TEXT NOT NULL,
    correct_option CHAR(1) NOT NULL,
    explanation TEXT NOT NULL
);
-- Insert 10 C questions
INSERT INTO C_questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(
    'Which of the following is not a valid data type in C?',
    'int',
    'float',
    'string',
    'char',
    'c',
    'C does not have a built-in string data type. Instead, strings are represented as arrays of characters. The other options (int, float, and char) are valid data types in C.'
),
(
    'What is the correct way to declare a pointer to an integer in C?',
    'int ptr;',
    'pointer int ptr;',
    'int *ptr;',
    'int ptr*;',
    'c',
    'In C, a pointer is declared using the asterisk (*) symbol. The correct syntax to declare a pointer to an integer is "int *ptr;"'
),
(
    'Which operator is used to access the value at an address stored in a pointer?',
    '&',
    '*',
    '->',
    '.',
    'b',
    'The dereference operator (*) is used to access the value at an address stored in a pointer. The & operator is used to get the address of a variable, -> is used for accessing structure members through a pointer, and . is used for accessing structure members directly.'
),
(
    'What does the sizeof() operator return?',
    'The address of the variable',
    'The size of the variable in bytes',
    'The value of the variable',
    'The number of elements in an array',
    'b',
    'The sizeof() operator returns the size of the variable or data type in bytes. For example, sizeof(int) typically returns 4 on most systems.'
),
(
    'What is the correct way to define a structure in C?',
    'define struct { int x; float y; };',
    'struct data { int x; float y; };',
    'class data { int x; float y; };',
    'structure data { int x; float y; };',
    'b',
    'In C, structures are defined using the "struct" keyword followed by the structure name and the members enclosed in curly braces. The correct syntax is "struct data { int x; float y; };" where "data" is the name of the structure and x, y are its members.'
),
(
    'How is a single-line comment written in C?',
    '// Comment',
    '/* Comment */',
    '# Comment',
    '-- Comment',
    'a',
    'In C, single-line comments are written using // (two forward slashes). /* */ is used for multi-line comments. # is used for preprocessor directives, and -- is used for comments in SQL, not C.'
),
(
    'What is the result of 5 & 3 in C?',
    '8',
    '2',
    '1',
    '15',
    'b',
    'The & operator performs a bitwise AND operation. In binary, 5 is 101 and 3 is 011. Performing a bitwise AND: 101 & 011 = 001, which is 1 in decimal.'
),
(
    'Which of the following is not a valid loop in C?',
    'for loop',
    'while loop',
    'do-while loop',
    'foreach loop',
    'd',
    'C has for loops, while loops, and do-while loops. The foreach loop is found in languages like C# and PHP, but it is not a part of the C language.'
),
(
    'What is the purpose of the "const" keyword in C?',
    'To declare a constant variable',
    'To define a constructor',
    'To create a continuous loop',
    'To include a header file',
    'a',
    'The "const" keyword in C is used to declare a variable as constant, meaning its value cannot be changed after initialization.'
),
(
    'Which function is used to dynamically allocate memory in C?',
    'new()',
    'alloc()',
    'malloc()',
    'create()',
    'c',
    'In C, the malloc() function is used to dynamically allocate memory. The new() operator is used in C++, and alloc() and create() are not standard C functions for memory allocation.'
);

-- Create the CPP_questions table
use Quizs
CREATE TABLE cpp_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a TEXT NOT NULL,
    option_b TEXT NOT NULL,
    option_c TEXT NOT NULL,
    option_d TEXT NOT NULL,
    correct_option CHAR(1) NOT NULL,
    explanation TEXT NOT NULL
);

-- Insert 10 C++ questions
INSERT INTO cpp_questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(
    'Which of the following is the correct syntax to declare a pointer in C++?',
    'data_type &variable_name;',
    'data_type variable_name;',
    'data_type *variable_name;',
    'data_type **variable_name;',
    'c',
    'In C++, pointers are declared using the asterisk (*) symbol. The syntax is data_type *variable_name;'
),
(
    'What is the correct way to initialize a reference variable in C++?',
    'int &ref = var;',
    'int &ref(var);',
    'int ref = &var;',
    'ref int = var;',
    'a',
    'References in C++ must be initialized when they are declared and cannot be changed to refer to another variable later. The correct syntax is int &ref = var;'
),
(
    'Which of the following is not a storage class specifier in C++?',
    'auto',
    'static',
    'volatile',
    'register',
    'c',
    'Volatile is not a storage class specifier but a type qualifier in C++. The valid storage class specifiers are auto, static, register, extern, and mutable.'
),
(
    'What does the scope resolution operator (::) do in C++?',
    'Accesses a global variable when there is a local variable with the same name',
    'Accesses a member of a namespace',
    'Accesses a static member of a class',
    'All of the above',
    'd',
    'The scope resolution operator (::) in C++ is used for all the mentioned purposes: accessing global variables, members of a namespace, and static members of a class.'
),
(
    'Which of the following is not a feature of Object-Oriented Programming?',
    'Inheritance',
    'Encapsulation',
    'Polymorphism',
    'Pointers',
    'd',
    'Pointers are a language feature in C++, not a concept of Object-Oriented Programming. The main features of OOP are Inheritance, Encapsulation, Polymorphism, and Abstraction.'
),
(
    'What is the output of this code?\nint x = 5;\ncout << x++ << " " << ++x;',
    '5 7',
    '6 7',
    '5 6',
    '6 6',
    'a',
    'The postfix increment (x++) uses the current value of x (5) and then increments it. The prefix increment (++x) increments x first (to 7, since x was already incremented once) and then uses the value.'
),
(
    'Which C++ feature provides the ability to redefine operators for user-defined types?',
    'Function overloading',
    'Operator overloading',
    'Method overriding',
    'Templates',
    'b',
    'Operator overloading is a feature in C++ that allows operators to be redefined to work with user-defined data types, giving them intuitive behavior with custom classes.'
),
(
    'What is the correct way to define a constant variable in C++?',
    'constant int x = 10;',
    'int constant x = 10;',
    'const int x = 10;',
    'int const x = 10;',
    'c',
    'In C++, constant variables are declared using the const keyword before the data type. Both "const int x = 10;" and "int const x = 10;" are correct, but the former is more common.'
),
(
    'Which of the following is used to prevent a class from being used as a base class?',
    'protected',
    'private',
    'final',
    'sealed',
    'c',
    'In C++11 and later, the final specifier can be used to prevent a class from being inherited (used as a base class). For example: class MyClass final { };'
),
(
    'What does the "virtual" keyword in C++ signify?',
    'The function cannot be overridden',
    'The function is automatically inline',
    'The function can be overridden in derived classes',
    'The function does not exist in memory',
    'c',
    'The virtual keyword in C++ is used to declare a function that can be overridden in derived classes, enabling polymorphic behavior through dynamic binding.'
);

-- Create the Java_questions table
use Quizs
CREATE TABLE Java_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a TEXT NOT NULL,
    option_b TEXT NOT NULL,
    option_c TEXT NOT NULL,
    option_d TEXT NOT NULL,
    correct_option CHAR(1) NOT NULL,
    explanation TEXT NOT NULL
);
-- Insert 10 Java questions
INSERT INTO Java_questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(
    'Which of the following is not a valid Java access modifier?',
    'private',
    'protected',
    'public',
    'friend',
    'd',
    'Java has three main access modifiers: private, protected, and public. "friend" is an access modifier in C++, but it does not exist in Java.'
),
(
    'What is the output of System.out.println(5 + 2 + "7");?',
    '57',
    '77',
    '14',
    '727',
    'a',
    'The expression is evaluated from left to right. First, 5 + 2 is calculated resulting in 7, then the string "7" is concatenated giving "77".'
),
(
    'Which of the following is the correct way to create an instance of a class in Java?',
    'MyClass obj = construct MyClass();',
    'MyClass obj = new MyClass();',
    'obj = new MyClass;',
    'new MyClass obj = MyClass();',
    'b',
    'In Java, objects are created using the "new" keyword followed by a call to the constructor. The correct syntax is: ClassName obj = new ClassName();'
),
(
    'What is the default value of an instance variable of type boolean in Java?',
    'true',
    'false',
    'null',
    '0',
    'b',
    'Instance variables in Java have default values. For boolean data type, the default value is false.'
),
(
    'Which of the following statements is true about Java?',
    'Java is a purely object-oriented programming language',
    'Java does not support multiple inheritance through classes',
    'Java allows operator overloading',
    'Java has pointers that can be directly manipulated by the programmer',
    'b',
    'Java does not support multiple inheritance through classes (unlike C++), but it does support multiple inheritance through interfaces. Java is not purely object-oriented as it has primitive data types, does not support operator overloading, and hides pointer manipulation from programmers.'
),
(
    'What is the output of the following code snippet: String s1 = "Hello"; String s2 = "Hello"; System.out.println(s1 == s2);?',
    'true',
    'false',
    'Hello',
    'Compilation error',
    'a',
    'In this case, both s1 and s2 refer to the same string literal "Hello" in the string pool, so the == operator will return true.'
),
(
    'Which of the following collection classes allows duplicate elements?',
    'HashSet',
    'TreeSet',
    'ArrayList',
    'HashMap',
    'c',
    'ArrayList allows duplicate elements. HashSet and TreeSet implement the Set interface which does not allow duplicates. HashMap is a Map implementation that does not allow duplicate keys.'
),
(
    'What is the purpose of the "final" keyword when applied to a variable in Java?',
    'The variable cannot be inherited',
    'The variable cannot be changed once initialized',
    'The variable can only be used in the final block',
    'The variable is created at compile time',
    'b',
    'The "final" keyword, when applied to a variable, makes it a constant whose value cannot be changed once it is initialized.'
),
(
    'Which collection type should be used if you need to maintain insertion order and allow duplicate elements?',
    'HashSet',
    'TreeSet',
    'LinkedHashSet',
    'ArrayList',
    'd',
    'ArrayList maintains insertion order and allows duplicate elements. HashSet and TreeSet implement the Set interface, which does not allow duplicates. LinkedHashSet maintains insertion order but still does not allow duplicates.'
),
(
    'What is the output of the following code: for(int i=0; i<5; i++) { if(i==3) continue; System.out.print(i); }?',
    '0123',
    '0124',
    '01234',
    '0134',
    'b',
    'The loop iterates from 0 to 4. When i equals 3, the continue statement causes the loop to skip the rest of the code for that iteration and move to the next iteration. So the output will be 0, 1, 2, 4.'
);
Use Quizs
CREATE TABLE Python_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a TEXT NOT NULL,
    option_b TEXT NOT NULL,
    option_c TEXT NOT NULL,
    option_d TEXT NOT NULL,
    correct_option CHAR(1) NOT NULL,
    explanation TEXT NOT NULL
);
-- Insert 10 Python questions
INSERT INTO Python_questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(
    'Which of the following is not a built-in data type in Python?',
    'list',
    'tuple',
    'array',
    'dictionary',
    'c',
    'In Python, lists, tuples, and dictionaries are built-in data types. Arrays are not built-in and require importing the array module or numpy.'
),
(
    'What is the correct way to create a function in Python?',
    'function myFunc():',
    'def myFunc():',
    'create myFunc():',
    'func myFunc():',
    'b',
    'In Python, functions are defined using the "def" keyword followed by the function name and parentheses.'
),
(
    'Which operator is used for exponentiation in Python?',
    '+',
    '*',
    '**',
    '^',
    'c',
    'The ** operator is used for exponentiation in Python. For example, 2**3 equals 8.'
),
(
    'What does the len() function return?',
    'The last element of the object',
    'The highest index in the object',
    'The number of elements in the object',
    'The memory size of the object',
    'c',
    'The len() function returns the number of items in an object like a list, tuple, or string.'
),
(
    'Which of the following is not a valid way to comment in Python?',
    '# This is a comment',
    '/* This is a comment */',
    '""" This is a multiline comment """',
    "''' This is also a multiline comment '''",
    'b',
    'Python uses # for single-line comments and triple quotes (either """ or \'\'\') for multiline comments. The /* */ syntax is used in languages like C, Java, and JavaScript, but not in Python.'
),
(
    'What is the output of print(list(range(5)))?',
    '[0, 1, 2, 3, 4, 5]',
    '[0, 1, 2, 3, 4]',
    '[1, 2, 3, 4, 5]',
    '[5, 4, 3, 2, 1]',
    'b',
    'The range(5) function generates numbers from 0 to 4, so list(range(5)) creates a list [0, 1, 2, 3, 4].'
),
(
    'Which method is used to add an element to the end of a list?',
    'list.add()',
    'list.append()',
    'list.insert()',
    'list.extend()',
    'b',
    'The append() method is used to add a single element to the end of a list. The extend() method adds multiple elements, insert() adds at a specific position, and add() is not a list method in Python.'
),
(
    'What is the correct way to import a module named "math" in Python?',
    'import math',
    'include math',
    'using math',
    '#include <math>',
    'a',
    'In Python, modules are imported using the "import" keyword. The other options are from different programming languages like C/C++ or C#.'
),
(
    'Which of the following is not a valid loop in Python?',
    'for loop',
    'while loop',
    'do-while loop',
    'comprehension loop',
    'c',
    'Python has for loops, while loops, and list/dictionary/set comprehensions. Unlike languages like C or Java, Python does not have a do-while loop.'
),
(
    'What does the "self" parameter in class methods represent?',
    'The class itself',
    'The instance of the class',
    'A required parameter name for all methods',
    'The parent class',
    'b',
    'In Python class methods, "self" refers to the instance of the class. It\'s a convention to name this parameter "self", though technically any name could be used.'
);

