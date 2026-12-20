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
    print("E2E OK");
}
