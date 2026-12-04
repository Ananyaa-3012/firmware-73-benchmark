# Real SM4 reference, built straight from the original source in ../libsms4/src (no copies, no edits).
# Keeps the original printf calls (it is the untouched cipher).
# Same compiler, level and file list as the 73-benchmark sm4 binary:
# gcc 13.3.0 (Ubuntu 24.04), -O3, sms4_common.c + sms4_setkey.c + sms4_enc.c + sms4_test.c.
# Binaries go straight to the experiment's data folder:
#   ../data/bin/unstripped/SM4_real_O3   and   ../data/bin/stripped/SM4_real_O3 (no symbol names)
CC     = gcc
CFLAGS = -O3
S      = ../libsms4/src
SRC    = $(S)/sms4_common.c $(S)/sms4_setkey.c $(S)/sms4_enc.c $(S)/sms4_test.c
NAME   = SM4_real_O3
BIN    = ../data/bin/unstripped/$(NAME)
BIN_S  = ../data/bin/stripped/$(NAME)

all: unstripped stripped

# Stage 1: the normal binary, with symbol names
unstripped: $(BIN)

# Stage 2: a copy with the symbol names removed (needs stage 1)
stripped: $(BIN_S)

$(BIN): $(SRC) $(S)/sms4.h $(S)/sms4_lcl.h
	@mkdir -p $(dir $(BIN))
	$(CC) $(CFLAGS) $(SRC) -o $(BIN)

$(BIN_S): $(BIN)
	@mkdir -p $(dir $(BIN_S))
	strip -o $(BIN_S) $(BIN)

# Read-only checks: the exact compile command, headers each file includes, symbols in the binary.
check:
	@$(MAKE) -s -n -B $(BIN)
	@$(CC) -MM $(SRC)
	@[ -f $(BIN) ] && nm $(BIN) | grep -E "SBOX|sms4|FK|CK" ; true

clean:
	rm -f $(BIN) $(BIN_S)

.PHONY: all unstripped stripped check clean
