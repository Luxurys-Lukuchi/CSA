#include <iostream>
#include <thread>

volatile bool flag1 = false;
volatile bool flag2 = false;

int main() {
    std::thread t1([] {
        flag1 = true;
        while (!flag2) {
        }
    });

    std::thread t2([] {
        while (!flag1) {
        }
        flag2 = true;
    });

    t1.join();
    t2.join();
    std::cout << "done: " << flag1 << " " << flag2 << "\n";
    return 0;
}
