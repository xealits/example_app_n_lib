#include <iostream>
#include <source_location>

int foo(int inp) {
  std::source_location srcl = std::source_location::current();
  std::cout << "running alib foo() at: " << srcl.function_name() << "\n";
  return inp*2 + 3;
}
