namespace locale_fluent_core;

inline fn find_close_brace(s: const u8[:], start: i64) -> i64 {
    for i in start..s.len {
        if s[i] == 125 { return i; }
    }
    return -1;
}
