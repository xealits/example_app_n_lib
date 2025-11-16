#include "lib.hpp"
#include <iostream>

void printCTestMeasurement(int payload) {
  // numeric/integer
  std::cout
    << "<CTestMeasurement type=\"numeric/integer\" name=\"score\">"
    << std::to_string(payload)
    << "</CTestMeasurement>\n";
}

int main() {
  auto count = foo() + 10;
  printCTestMeasurement(count);
  return 0;
}
