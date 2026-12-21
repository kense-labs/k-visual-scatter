namespace visual_scatter;

import std;
import .internal.visual_scatter_core;

struct ScatterPoint {
    ok:     bool = false,
    rc:     i64  = 0,
    px:     i64  = 0,
    py:     i64  = 0,
    radius: i64  = 0,
}

inline fn scatter_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_scatter_domain_or_viewport"; }
    return "unknown_error";
}

inline fn place_points(x: i64, y: i64, min_x: i64, max_x: i64, min_y: i64, max_y: i64, weight: i64, vp_w: i64, vp_h: i64) -> ScatterPoint {
    if vp_w <= 0 || vp_h <= 0 || max_x <= min_x || max_y <= min_y || weight < 0 {
        return ScatterPoint { ok: false, rc: 1, .. };
    }
    let span_x = max_x - min_x;
    let span_y = max_y - min_y;
    let cx = visual_scatter_core::clamp_i64(x, min_x, max_x);
    let cy = visual_scatter_core::clamp_i64(y, min_y, max_y);
    let px = ((cx - min_x) * vp_w) / span_x;
    let py = vp_h - ((cy - min_y) * vp_h) / span_y;
    let rad = visual_scatter_core::clamp_i64(2 + weight, 2, 24);
    return ScatterPoint { ok: true, rc: 0, px: px, py: py, radius: rad };
}
