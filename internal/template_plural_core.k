namespace template_plural_core;

import std;

// Category codes: 1=one, 2=few, 3=many, 4=other
inline fn ru_category(n: i64) -> i64 {
    let m10 = n % 10;
    let m100 = n % 100;
    if m10 == 1 && m100 != 11 {
        return 1;
    }
    if m10 >= 2 && m10 <= 4 && (m100 < 12 || m100 > 14) {
        return 2;
    }
    return 3;
}
