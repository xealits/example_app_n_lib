#include "lib.hpp"
#include <iostream>

void printCTestMeasurement(std::string name, int payload) {
  // numeric/integer
  std::cout
    << "<CTestMeasurement type=\"numeric/integer\" name=\"" + name + "\">"
    << std::to_string(payload)
    << "</CTestMeasurement>\n";
}

int main() {
  int input = 10;
  auto count = foo(input);
  printCTestMeasurement("count", count);
  printCTestMeasurement("input", input);
  return 0;
}
