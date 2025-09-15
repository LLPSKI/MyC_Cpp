TARGET = main

CC = g++
COPS += -c
COPS += -fPIC
COPS += -Iinclude
COPS += -O3
COPS += -Wall

BUILD_DIR = build
SRC_DIR = src
SRC_C_FILES = $(shell find ${SRC_DIR} -type f -name "*.cpp")
SRC_OBJ_FILES = $(SRC_C_FILES:%.cpp=${BUILD_DIR}/%_cpp.o)