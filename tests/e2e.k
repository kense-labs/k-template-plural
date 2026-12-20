import std;
import template_plural from "..";

fn main() {
    var ch = template_plural::PluralChoice { .. };
    assert(template_plural::select_plural("en", 1, ch) == 0 && ch.category[..] == "one");
    assert(template_plural::select_plural("en", 0, ch) == 0 && ch.category[..] == "other");
    assert(template_plural::select_plural("fr", 0, ch) == 0 && ch.category[..] == "one");
    assert(template_plural::select_plural("ru", 2, ch) == 0 && ch.category[..] == "few");
    assert(template_plural::select_plural("ru", 12, ch) == 0 && ch.category[..] == "many");

    let rc_n = template_plural::select_plural("en", -1, ch);
    assert(rc_n == 1 && template_plural::plural_diagnostic(rc_n) == "negative_count");

    // fr other, zh other, ru one, unsupported locale & diagnostic
    assert(template_plural::select_plural("fr", 2, ch) == 0 && ch.category[..] == "other");
    assert(template_plural::select_plural("zh", 5, ch) == 0 && ch.category[..] == "other");
    assert(template_plural::select_plural("ru", 21, ch) == 0 && ch.category[..] == "one");
    let rc_u = template_plural::select_plural("de", 1, ch);
    assert(rc_u == 2 && template_plural::plural_diagnostic(rc_u) == "unsupported_locale");
    print("E2E OK");
}
