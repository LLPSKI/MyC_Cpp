include include.mk

build: ${TARGET}

clean:
	rm -rf ${BUILD_DIR}/* ${TARGET}

run:
	./${TARGET}

test:
	echo ${SRC_OBJ_FILES}

define c_files_compile_rule
${BUILD_DIR}/$(dir $(1))$(basename $(notdir $(1)))_cpp.o : $(1)
	mkdir -p $${@D}
	${CC} $(COPS) -o $${@} $${<}
endef

$(foreach c_file,${SRC_C_FILES},$(eval $(call c_files_compile_rule,${c_file})))

${TARGET}: main.cpp ${SRC_OBJ_FILES}
	${CC} -o ${TARGET} $^