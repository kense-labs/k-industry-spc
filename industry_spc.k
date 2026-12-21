namespace industry_spc;

import std;
import .internal.industry_spc_core;

struct SpcLimits {
    ok:         bool = false,
    rc:         i64  = 0,
    ucl:        i64  = 0,
    lcl:        i64  = 0,
    in_control: bool = false,
}

inline fn spc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "non_positive_process_sigma";
}

inline fn control_limits(mean: i64, sigma: i64, sample: i64) -> SpcLimits {
    if sigma <= 0 {
        return SpcLimits { ok: false, rc: 1, .. };
    }
    let band = industry_spc_core::three_sigma(sigma);
    let ucl = mean + band;
    let lcl = mean - band;
    let in_ctrl = sample >= lcl && sample <= ucl;
    return SpcLimits { ok: true, rc: 0, ucl: ucl, lcl: lcl, in_control: in_ctrl };
}
