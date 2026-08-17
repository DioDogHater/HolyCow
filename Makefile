# Compiles the HolyCow standard library in ./std and the source
# files in ./programs using the ./build/hcc compiler executable

ifeq ($(OS),Windows_NT)
	HCC := .\build\hcc.exe
	STDLIB := std\stdlib.o std\exception.o
	LIBRAYLIB := libraylib_win64.a
	EXT := .exe
else
	HCC := ./build/hcc
	STDLIB := std/stdlib.o std/exception.o
	LIBRAYLIB := libraylib_linux_x64.a
	EXT :=
endif

HCC_FLAGS := -d --silent

# Add your own projects here to compile
stdlib_projects = helloworld test fibonacci tictactoe breakout snake json_example calculator
raylib_projects = test3d asteroids

build := programs/build
src := programs
stdlib_execs = $(addsuffix $(EXT), $(addprefix $(build)/, $(stdlib_projects)))
raylib_execs = $(addsuffix $(EXT), $(addprefix $(build)/, $(raylib_projects)))
all_projects = $(stdlib_projects) $(raylib_projects)

.PHONY: all list $(all_projects)

all: $(stdlib_execs) $(raylib_execs)

list:
	@echo $(all_projects)

$(all_projects): %: $(build)/%$(EXT)
	$<

$(raylib_execs): $(build)/%$(EXT): $(src)/%.cow $(STDLIB) $(HCC)
	$(HCC) -c $(HCC_FLAGS) $< -o $@
	$(CC) -no-pie -nostdlib $@.o $(STDLIB) -o $@ -Lprograms/raylib -l:$(LIBRAYLIB) -lc -lm

$(stdlib_execs): $(build)/%$(EXT): $(src)/%.cow $(STDLIB) $(HCC)
	$(HCC) -c $(HCC_FLAGS) $< -o $@
	$(CC) -no-pie -nostdlib $@.o $(STDLIB) -o $@ -lc -lm

std/stdlib.o: std/stdlib.cow std/stdlib.hcw $(HCC)
	$(HCC) -s $(HCC_FLAGS) $< -o std/stdlib

std/exception.o: std/exception.cow $(HCC)
	$(HCC) -s $(HCC_FLAGS) $< -o std/exception
