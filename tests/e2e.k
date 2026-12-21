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

    // New APIs: is_supported_locale, category_name, select_plural_code, choose_form
    assert(template_plural::is_supported_locale("en"));
    assert(template_plural::is_supported_locale("ru"));
    assert(!template_plural::is_supported_locale("de"));
    assert(!template_plural::is_supported_locale("eng"));
    assert(template_plural::category_name(1) == "one");
    assert(template_plural::category_name(2) == "few");
    assert(template_plural::category_name(3) == "many");
    assert(template_plural::category_name(4) == "other");
    assert(template_plural::category_name(0) == "");
    assert(template_plural::select_plural_code("ru", 2) == 2);
    assert(template_plural::select_plural_code("en", -5) == -1);
    assert(template_plural::select_plural_code("xx", 1) == -2);

    var form: u8[..127] = "";
    assert(template_plural::choose_form("en", 1, "item", "", "", "items", form) == 0 && form[..] == "item");
    assert(template_plural::choose_form("en", 3, "item", "", "", "items", form) == 0 && form[..] == "items");
    assert(template_plural::choose_form("ru", 2, "odna", "dve", "mnogo", "other", form) == 0 && form[..] == "dve");
    assert(template_plural::choose_form("ru", 5, "odna", "dve", "mnogo", "other", form) == 0 && form[..] == "mnogo");
    assert(template_plural::choose_form("de", 1, "a", "b", "c", "d", form) == 2);
    print("E2E OK");
}
