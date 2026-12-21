namespace locale_fluent;

import std;
import .internal.locale_fluent_core;

struct FluentResult {
    ok:             bool     = false,
    rc:             i64      = 0,
    interpolations: i64      = 0,
    output:         u8[..63] = "",
}

inline fn fluent_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_fluent_pattern"; }
    if rc == 2 { return "unclosed_placeholder"; }
    if rc == 3 { return "formatted_output_overflow"; }
    return "unknown_error";
}

inline fn format_pattern(tmpl: const u8[:], arg_val: const u8[:]) -> FluentResult {
    if tmpl.len == 0 {
        return FluentResult { ok: false, rc: 1, .. };
    }
    var out:  u8[>..] = [];
    var reps: i64     = 0;
    var i:    i64     = 0;
    while i >= 0 && i < tmpl.len {
        if tmpl[i] == 123 {
            let close = locale_fluent_core::find_close_brace(tmpl, i + 1);
            if close < 0 {
                return FluentResult { ok: false, rc: 2, .. };
            }
            out.append(arg_val);
            reps += 1;
            i = close + 1;
        } else {
            out.push(tmpl[i]);
            i += 1;
        }
        if out.len > 63 {
            return FluentResult { ok: false, rc: 3, .. };
        }
    }
    var res = FluentResult { ok: true, rc: 0, interpolations: reps, .. };
    res.output = out[..];
    return res;
}
