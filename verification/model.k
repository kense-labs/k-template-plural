import std;
import template_plural from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for loc_i in 5 {
        for n_i in 6 {
            let loc = if loc_i == 0 { "en" } else if loc_i == 1 { "fr" } else if loc_i == 2 { "zh" } else if loc_i == 3 { "ru" } else { "xx" };
            let n = if n_i == 0 { -1 } else if n_i == 1 { 0 } else if n_i == 2 { 1 } else if n_i == 3 { 2 } else if n_i == 4 { 11 } else { 21 };
            let expected = loc_i < 4 && n >= 0;
            var ch = template_plural::PluralChoice { .. };
            let rc = template_plural::select_plural(loc, n, ch);
            let actual = rc == 0;
            var want_code: i64 = 4;
            if loc_i == 0 {
                want_code = if n == 1 { 1 } else { 4 };
            } else if loc_i == 1 {
                want_code = if n == 0 || n == 1 { 1 } else { 4 };
            } else if loc_i == 2 {
                want_code = 4;
            } else if loc_i == 3 {
                want_code = if n == 1 || n == 21 { 1 } else if n == 2 { 2 } else { 3 };
            }
            let post = if expected { ch.code == want_code } else { ch.code == 0 && rc != 0 };
            law(idx, expected, actual, post);
            idx += 1;
        }
    }

    // Exercise is_supported_locale, category_name, select_plural_code, choose_form
    let sup_ru = template_plural::is_supported_locale("ru");
    let sup_xx = template_plural::is_supported_locale("xx");
    law(idx, true, sup_ru && !sup_xx, true);
    idx += 1;

    let code_ru = template_plural::select_plural_code("ru", 2);
    law(idx, true, code_ru == 2, template_plural::category_name(code_ru) == "few");
    idx += 1;

    var form: u8[..127] = "";
    let rc_f = template_plural::choose_form("ru", 11, "one", "few", "many", "other", form);
    law(idx, true, rc_f == 0, form[..] == "many");
}
