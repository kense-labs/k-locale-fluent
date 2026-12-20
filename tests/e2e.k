import std;
import locale_fluent from "..";

fn main() {
    let r = locale_fluent::format_pattern("Hello {user}!", "Kense");
    assert(r.ok && r.interpolations == 1 && r.output[..] == "Hello Kense!");

    let bad = locale_fluent::format_pattern("Hello {user", "Kense");
    assert(!bad.ok && bad.rc == 2);
    assert(locale_fluent::fluent_diagnostic(bad.rc) == "unclosed_placeholder");

    let plain = locale_fluent::format_pattern("Ready", "X");
    assert(plain.ok && plain.interpolations == 0 && plain.output[..] == "Ready");
    assert(locale_fluent::fluent_diagnostic(0) == "ok");
    assert(locale_fluent::fluent_diagnostic(1) == "empty_fluent_pattern");
    assert(locale_fluent::fluent_diagnostic(2) == "unclosed_placeholder");
    assert(locale_fluent::fluent_diagnostic(3) == "formatted_output_overflow");
    assert(locale_fluent::fluent_diagnostic(99) == "unknown_error");
    let cov_r_1 = locale_fluent::format_pattern("", "Kense");
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
