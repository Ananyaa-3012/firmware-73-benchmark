# Real MD5 reference, the counterpart of SM4_real for the "closer to SM4 or to MD5?" comparison.
# Source = the 73-benchmark's md5sum program, unchanged: Embench-IoT md5sum (src/md5.c, Creationix MD5, MIT) with
# Embench's native harness (support/main.c, beebsc.c, board.c + board/boardsupport.c), copied verbatim into
# ../embench_md5/. main prints nothing, so no algorithm name reaches the stripped inputs.
# Built like SM4_real (gcc 13.3.0, -O3), NOT like the benchmark's md5sum binary (gcc 11.4.0): same compiler as the
# SM4 variants. Section flags + -gc-sections, HAVE_BOARDSUPPORT_H / WARMUP_HEAT as Embench's native build passes them.
# Binaries go straight to the experiment's data folder:
#   ../data/bin/unstripped/MD5_real_O3   and   ../data/bin/stripped/MD5_real_O3 (no symbol names)
CC     = gcc
CFLAGS = -O3 -fdata-sections -ffunction-sections -DHAVE_BOARDSUPPORT_H=1 -DWARMUP_HEAT=1
LDFLAGS = -Wl,-gc-sections
E      = ../embench_md5
SRC    = $(E)/src/md5.c $(E)/support/main.c $(E)/support/beebsc.c $(E)/support/board.c
CFLAGS += -I$(E)/support -I$(E)/board
NAME   = MD5_real_O3
BIN    = ../data/bin/unstripped/$(NAME)
BIN_S  = ../data/bin/stripped/$(NAME)

all: unstripped stripped

# Stage 1: the normal binary, with symbol names
unstripped: $(BIN)

# Stage 2: a copy with the symbol names removed (needs stage 1)
stripped: $(BIN_S)

$(BIN): $(SRC) $(E)/support/support.h $(E)/support/beebsc.h $(E)/board/boardsupport.h $(E)/board/boardsupport.c
	@mkdir -p $(dir $(BIN))
	$(CC) $(CFLAGS) $(SRC) $(LDFLAGS) -o $(BIN) -lm

$(BIN_S): $(BIN)
	@mkdir -p $(dir $(BIN_S))
	strip -o $(BIN_S) $(BIN)

# Read-only checks: the exact compile command, headers each file includes, symbols in the binary.
check:
	@$(MAKE) -s -n -B $(BIN)
	@$(CC) $(CFLAGS) -MM $(SRC)
	@[ -f $(BIN) ] && nm $(BIN) | grep -E " [Tt] " ; true

clean:
	rm -f $(BIN) $(BIN_S)

.PHONY: all unstripped stripped check clean
