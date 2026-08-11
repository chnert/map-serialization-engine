#include <iostream>
#include "Map.h"

int main(){
    ProcGen::MapGenerator map(20, 20);
    map.generateNoise(45);
    std::cout << "Engine linked succesfully. Submodule is working!\n";
    return 0;
}
