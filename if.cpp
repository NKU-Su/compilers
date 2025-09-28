#include <iostream>
using namespace std;

#define DEBUG  // 定义 DEBUG 宏，用于条件编译
#define VERSION 2  // 定义版本号宏

int main()
{
    #ifdef DEBUG
        cout << "Debug mode is ON" << endl;
    #else
        cout << "Debug mode is OFF" << endl;
    #endif

    #if VERSION == 1
        cout << "Version 1 features enabled." << endl;
    #elif VERSION == 2
        cout << "Version 2 features enabled." << endl;
    #else
        cout << "Unknown version." << endl;
    #endif

    return 0;
}