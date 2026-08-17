# The Holy Cow programming language
is a language inspired by ***C***, ***Rust***,
***Holy C*** and ***Python***. This is an attempt at making a more programmer-friendly
C-like programming language without delving too much in complicated systems.
An easier to write C++ is close to what I aim for. Most features added to this
language have the goal to reduce the time and effort necessary to write programs.
<br></br>
### Code Quality
*I know there are many parts in the compiler where I repeat the same similar code structure multiple times. Trust me, making a general solution for seemingly similar problems will make my compiler even less optimized and more complicated than it already is. That said, there is still a lot of room for improvement in readability and clarity. This is exceptionally true for the generator part of my compiler.*
<br></br>
# Requirements
For now, you can only use the language with **Linux** in the x86-64 architecture, but compatibility is an issue I'm willing to work on soon.
You will need these tools to start compiling programs:
- The ***cmake*** building platform to compile the compiler
- The ***make*** building platform to automate building HolyCow programs
- ***nasm*** (*Netwide Assembler*) to assemble Linux x64 programs
- ***ld*** (*GNU Linker*) to link programs
<br></br>
# Building
```
git clone https://github.com/DioDogHater/HolyCow
cd HolyCow
cmake -S . -B ./build
cmake --build ./build
```
You can then run `./build/hcc` or `.\build\hcc.exe`
<br></br>
# Installing
You can also install the HolyCow compiler
system wide for your user:
- Linux &rarr; `sudo cmake --build ./build --target install`
- Windows &rarr; `cmake --build ./build --target install`

This will install the `hcc` executable on your system in either
`/usr/local/bin/hcc` or `C:\Program Files\HolyCowCompiler\hcc.exe`
<br></br>
# Language Docs
I am currently writing detailed documentation of my language. I will add it to the repository when it will be decent / complete enough.\
*For now, reading the example programs is good enough to learn most features of the language.*
<br></br>
# Features
This the end goal of how my language will look like.
```C
// Comments are like in C (they start with "//")
/* Multiple
   line comments
   are also possible */

/* Variable types:
- void (only for typeless pointers and functions)
- uint8 or char, int8
- uint16, int16
- uint32, int32
- uint64 or uint, int64 or int
- float (32 bit floating point number)
- double (64 bit floating point number)
- bool (boolean as a single byte, 1 = true, 0 = false)
- string, type provided by the standard library

Pointers are the same as in C.
*/

string x = string.from_str("Hello world!");
int16 my_variable = 0;

// Preprocessor directives
// Source files end with .cow
// Header files end with .hcw
// Not enforced, so choose what you like.
#include "header_file.hcw"

// Simple find & replace macro
#define twenty_five "twenty_five"

// Parametric macro
#macro test(x, y) (x * y)

// It is possible to create modules
// (similar to namespaces, but closer to a global singleton)
module test{
    constexpr int test_constant = 42;
    
    // You can make things private (only accessible inside)
    private int bar = -51;
    
    void greet(){
        println("Hello!");
    }
}
// Now you can access everything inside it using the dot operator
// For example, to use greet(), you must write: test.greet()

// Constant expression
// Evaluated at compile-time, isn't stored in an actual variable
constexpr float five_over_2 = 5.0 / 2.0;

// Function arguments can have default values.
// In fact, you can make default values use variables that will be
// defined in the scope where they are called, but that is not
// recommended.

void hello_world(string msg = string.from_str("Default")){
    // "ln" -> adds a new line after printing
    println("%S", &msg);
    
    // Gets a value from stdin (input)
    // try ... except ... is a way to handle exceptions
    int64 value;
    try{
        scan("%i", &value);
    }except{
        // error() is a println() + exit(EXIT_FAILURE)
        error("Invalid integer value.");
    }
    
    // If statements
    if(value > -100){
        if(value < 150)
            @next;              // Goes to the next condition
        string s = msg + " Huh?";
        println("%s", s.str);
    }else if(value == 0){       // <- @next will jump here
        println("Null.");
    }elif(value == 1){          // else if = elif   (shortcut)
        println();      // Adds a newline
    }else{
        println("Bro...");
    }
    
    // Switch statements
    switch(value : val){
    case 0 .. 5:
        println("Between 0 and 5, inclusive");
    case val * 2 - 1:
        if(val > 5)
            @end;           // break but for switch / if statements
        println("As the prophecy foretold!");
    case 6 || 7:
        println("6 ... 7?");
        @next;              // Goes to next case
    default:
        println("Value: %i", val);
    }
    
    // Switch statements for objects
    switch(msg : m){
    // Returns a boolean, so checks if it's true
    case m.str_equals("Test"):
        println("Test confirmed!");
    // Comparisons work
    case m.length == 0:
        println("Empty string??? ;(");
    }
    
    // While loop
    bool condition = true;
    while(condition){
        // Logical operators &&, ||, ! can be written as "and", "or", "not"
        condition = not condition;
    }
    
    // For loop
    for(int i = 0; i < 50; i += 2){
        println("i = %i", i);
    }
    
    // Repeat loop
    repeat(25){
        print(".");
    }
    
    // Add a newline
    println();
    
    // Forever loop (infinite loop)
    forever{
        println("Hello world!");
        break;
    }
}


// Enums, unlike C, offer their own namespace.
// You can give enum elements a specific value, but if they have
// no value provided, they will simply have the last element's
// value + 1.

enum Values {
    first = -1,   // Give a specific value
    second,       // -1 + 1 = 0
    third         //  0 + 1 = 1
    fourth,       //  1 + 1 = 2
    fifth = 0xDADA
}

// The enum values can be accessed like this:
// Values.first, Values.second, Values.third, Values.fourth, Values.fifth

/*
- Structures are like C structs, except their members
  can have default values (peak feature imo) and they need a name.
  
- Unions are the same as C unions.

- Variants are unions, but with a built-in member that provides which member
  is currently stored in the variant object.
*/

struct Color {
    uint8 r = 0;
    uint8 g = 0;
    uint8 b = 0;
    uint8 a = 0;
}

// To construct a struct:
// struct{ member1, member2, member3, ... }
// A member, if given no value, will either use its default value or will simply
// stay uninitialized.

// By putting nothing between commas, we use default values

Color red = Color{ 255, , , 255 };

union Data {
    uint8 small;
    uint16 medium;
    uint32 big;
    uint64 huge;
}

// To construct a union:
// union.member{ value }

Data data = Data.medium{ 50 };

/*
    The built-in member holding the currently stored member is
    named "type".
    
    An enum with the same name as the variant type will be
    defined and will give a value to each of its members.
    For example, in the "Message" type, these constants
    are defined to represent each member:
    Message.text, Message.integer, Message.color
*/

variant Message {
    char text[256];
    uint integer;
    Color color;
}

// A variant is constructed like a union
// Variants will only change their .type member when they are constructed

Message msg = Message.color{ Color{255} };
// Now, msg.type = Message.color

/*
- No constructors, but same can be achieved with static methods.
  No destructors, but same can be achieved with a method.

- Polymorphism achieved using virtual methods and method overloading.

- Encapsulation implemented, but every attribute is public by default.
  Attributes can be made "peekable" (readable) publicly, while still being private / protected for writing.

- Basic operator overloading by using special names for methods:
  For example, to overload addition (+), create a method __add__.
*/

class Animal{
    // Attributes "name" and "age" will be accessible as read-only
    // publicly, but writable privately.
    private @peek string name;
    private @peek int age;
    
    static Animal new(string name, int age){
        /*
            You can construct a class like a struct.
            Only flaw in this encapsulation design is that you can build
            a class without a constructor, so without security checks.
        */
        return Animal{name, age};
    }
    
    // virtual -> can be overriden by children and will work even if
    // object is stored as its parent's type.
    virtual string to_string(){
        // "this" is a pointer to the object calling the method
        return format("%s : %d yo", this.name, this.age);
    }
}

// Child class of Animal
class Pet : Animal{
    // Attributes are automatically public
    uint owner_count;
    string* owners;
    
    /*
    - Variable arguments are supported.
    
    - Allocate extra stack memory for class.
      It's a dream, might not ever work.
    */
    static Pet new(string name, int age, ...count) : @stack_alloc(sizeof(string) * count) {
        this.name = name;
        this.age = age;
        this.owner_count = count;
        this.owners = @stack_alloc;
        char** vargs = VARGS;
        for(int i = 0; i < count; i++){
            owners[i] = vargs[i];
        }
    }
    
    virtual string to_string(){
        return super() + format(", %d owners", this.name, this.age);
    }
}

```
