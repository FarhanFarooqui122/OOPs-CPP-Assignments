# Contributing

This repository collects standalone C++ lab assignments. Contributions should keep each program
self-contained and easy to compile.

## Adding an assignment

1. Add one `.cpp` file with its own `main()` at the repository root. Follow the existing names
   (`Ass13.cpp`) or a descriptive name (`assignment5.cpp`).
2. Keep it standalone: standard library only, no shared headers, no external libraries.
3. Target C++17 (the build scripts and CI use `-std=c++17`); avoid compiler-specific extensions.
4. Add a row to the **Assignments** table in `README.md` with the topic and key concepts.
5. Add it to the **What each program asks for** table if it reads input.
6. Build everything before opening a pull request.

## Building and running

```powershell
.\build.ps1              # compile all into build\
.\run.ps1 Ass06          # compile and run one
```

Or, with make:

```bash
make
make clean
```

CI runs `make` on Ubuntu for every push and pull request.

## Style

- 4-space indentation; no tabs in C++ sources.
- Match the brace style of the file you are editing.
- Keep `std::` usage consistent with the file (either qualify names or use one
  `using namespace std;` at the top).
- Keep prompts and output readable; these programs are marked by hand.
- An optional `.clang-format` is provided if you want to format a new file.

## Before opening a pull request

- [ ] Every assignment still compiles with `.\build.ps1` (or `make`).
- [ ] The new program has its own `main()` and needs no external libraries.
- [ ] The README tables are updated.
- [ ] No compiled binaries, object files or editor backups are committed.
- [ ] The change is limited to the assignment and its documentation.

## Commit messages

Use a short prefix: `feat:`, `fix:`, `docs:`, `chore:`. Keep unrelated changes in separate commits.

## Reporting problems

Open an issue with the file name, the compiler and version (`g++ --version`), the exact command
and the full error output.
