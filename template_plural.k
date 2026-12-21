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

inline fn category_name(code: i64) -> const u8[:] {
    if code == 1 { return "one"; }
    if code == 2 { return "few"; }
    if code == 3 { return "many"; }
    if code == 4 { return "other"; }
    return "";
}

inline fn is_supported_locale(locale: const u8[:]) -> bool {
    if locale.len != 2 { return false; }
    let tag: i64 = ((locale[0] as i64) << 8) | locale[1];
    // "en"=0x656e, "fr"=0x6672, "zh"=0x7a68, "ru"=0x7275
    return tag == 0x656e || tag == 0x6672 || tag == 0x7a68 || tag == 0x7275;
}

inline fn select_plural_code(locale: const u8[:], n: i64) -> i64 {
    if n < 0 { return -1; }
    if locale.len != 2 { return -2; }
    let tag: i64 = ((locale[0] as i64) << 8) | locale[1];
    if tag == 0x656e {
        return if n == 1 { 1 } else { 4 };
    }
    if tag == 0x6672 {
        return if n == 0 || n == 1 { 1 } else { 4 };
    }
    if tag == 0x7a68 {
        return 4;
    }
    if tag == 0x7275 {
        return template_plural_core::ru_category(n);
    }
    return -2;
}

inline fn select_plural(locale: const u8[:], n: i64, out: PluralChoice&) -> i64 {
    let code = select_plural_code(locale, n);
    if code < 0 {
        out = PluralChoice { .. };
        return -code;
    }
    out = PluralChoice { category: category_name(code), code: code };
    return 0;
}

inline fn choose_form(
    locale: const u8[:],
    n: i64,
    one: const u8[:],
    few: const u8[:],
    many: const u8[:],
    other: const u8[:],
    out: u8[..127]&,
) -> i64 {
    out = "";
    let code = select_plural_code(locale, n);
    if code < 0 {
        return -code;
    }
    let picked = if code == 1 && one.len > 0 {
        one
    } else if code == 2 && few.len > 0 {
        few
    } else if code == 3 && many.len > 0 {
        many
    } else {
        other
    };
    if picked.len > 127 {
        return 3;
    }
    out = picked;
    return 0;
}
