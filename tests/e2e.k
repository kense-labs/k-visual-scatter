import std;
import visual_scatter from "..";

fn main() {
    let r = visual_scatter::place_points(0, 50, -50, 50, 0, 100, 4, 200, 100);
    assert(r.ok && r.px == 100 && r.py == 50 && r.radius == 6);

    let bad = visual_scatter::place_points(0, 0, 10, 10, 0, 10, 1, 100, 100);
    assert(!bad.ok && bad.rc == 1);
    assert(visual_scatter::scatter_diagnostic(bad.rc) == "invalid_scatter_domain_or_viewport");

    let top = visual_scatter::place_points(50, 100, -50, 50, 0, 100, 0, 200, 100);
    assert(top.ok && top.px == 200 && top.py == 0 && top.radius == 2);
    assert(visual_scatter::scatter_diagnostic(0) == "ok");
    assert(visual_scatter::scatter_diagnostic(1) == "invalid_scatter_domain_or_viewport");
    assert(visual_scatter::scatter_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
