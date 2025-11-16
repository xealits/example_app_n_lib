#include <iostream>
#include <source_location>

int foo() {
  std::source_location srcl = std::source_location::current();
  std::cout << "running alib foo() at: " << srcl.function_name() << "\n";
  return 5;
}
