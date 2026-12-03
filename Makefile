all := libnd-spell

LDLIBS-libnd-spell := -lxylem -lm -laxil-nd

FOLDER := nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-spell-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-spell-Windows := -lstele
LDFLAGS-libnd-spell-Windows := -Wl,--export-all-symbols

-include ttypt/include.mk
