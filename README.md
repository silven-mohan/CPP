# CPP

Small C++ examples and notes from learning C++.

## Files

| File | What it demonstrates |
| --- | --- |
| `HelloWorld.cpp` | The smallest program: prints `Hello, World!` with `std::cout`. |
| `PersonalData.cpp` | Chaining several `std::cout <<` statements to print lines of text. |
| `addFunc.cpp` | Writing a function (`addNumbers`) and calling it twice from `main`. |
| `streams.cpp` | The four standard streams: `std::cin` (input), `std::cout` (output), `std::cerr` (errors), `std::clog` (log messages). |
| `versioncheck.cpp` | Uses the C++20 three-way comparison operator (`<=>`), so it only compiles with `-std=c++20` or newer. Prints `0`. |
| `ErrWar.cpp` | Demonstrates errors: a compile-time error (missing `;`) and a run-time error (division by zero). **It is meant to fail**, see below. |
| `NOTES.md` | Notes on the three ways to initialize a variable and on the standard streams. |
| `learning-progress.md` | Topics covered so far. |

## Build and run

You need a C++ compiler such as `g++` (a version that supports C++20, for `versioncheck.cpp`).

Build everything at once with `make` (programs are placed in `bin/`; `make clean` removes them):

```
make
./bin/HelloWorld
./bin/streams
```

Or compile one file by hand:

```
g++ -std=c++20 -Wall -Wextra HelloWorld.cpp -o HelloWorld
./HelloWorld
```

### About `ErrWar.cpp`

`ErrWar.cpp` is left out of the `Makefile` because it is a demo of errors and does not compile as written:

* Compile-time error: the `std::cout` line is missing its `;`, so the compiler stops with `expected ';'`.
* Run-time error: after adding the `;`, `39 / 0` makes the compiler warn about division by zero, and running the program ends with a floating point exception on Linux.

## License

See [LICENSE](./LICENSE).
