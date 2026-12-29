OUT = /tmp/debugger-examples/cpp-project

$(OUT)/shop: main.cpp cart.cpp cart.h
	mkdir -p $(OUT)
	g++ -std=c++11 -g -O0 main.cpp cart.cpp -o $@
