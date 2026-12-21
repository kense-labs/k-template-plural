namespace template_plural;

import std;
import .internal.template_plural_core;

struct PluralChoice {
    category: u8[..7] = "",
    code:     i64     = 0,
}

inline fn plural_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_count"; }
    return "unsupported_locale";
}

inline fn select_plural(locale: const u8[:], n: i64, out: PluralChoice&) -> i64 {
    out = PluralChoice { .. };
    if n < 0 {
        return 1;
    }
    if locale == "en" {
        if n == 1 {
            out = PluralChoice { category: "one", code: 1 };
        } else {
            out = PluralChoice { category: "other", code: 4 };
        }
        return 0;
    }
    if locale == "fr" {
        if n == 0 || n == 1 {
            out = PluralChoice { category: "one", code: 1 };
        } else {
            out = PluralChoice { category: "other", code: 4 };
        }
        return 0;
    }
    if locale == "zh" {
        out = PluralChoice { category: "other", code: 4 };
        return 0;
    }
    if locale == "ru" {
        let c = template_plural_core::ru_category(n);
        if c == 1 { out = PluralChoice { category: "one", code: 1 }; }
        else if c == 2 { out = PluralChoice { category: "few", code: 2 }; }
        else { out = PluralChoice { category: "many", code: 3 }; }
        return 0;
    }
    return 2;
}
