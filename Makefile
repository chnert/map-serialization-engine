CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -Iinclude -Imodules/map-generator/include

SRC = src/main.cpp modules/map-generator/src/Map.cpp
OBJ = $(SRC:.cpp=.o)
EXEC = build/engine

all: $(EXEC)

$(EXEC): $(OBJ)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJ) $(EXEC)
