#include <iostream>

int main(int argc, char** argv) {
    std::cout << "Hello World!" << std::endl;
#ifdef BUILD_DEBUG 
    std::cout << "Hello debug mode" << std::endl;
#endif
}
