import std;
import industry_spc from "..";

fn main() {
    let r = industry_spc::control_limits(100, 5, 112);
    assert(r.ok && r.ucl == 115 && r.lcl == 85 && r.in_control);

    let ooc = industry_spc::control_limits(100, 5, 120);
    assert(ooc.ok && !ooc.in_control);

    let bad = industry_spc::control_limits(100, 0, 100);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_spc::spc_diagnostic(bad.rc) == "non_positive_process_sigma");
    print("E2E OK");
}
