import std;
import terminal_recorder from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ts_i in 0..4 {
        for sp_i in 0..4 {
            for pl_i in 0..2 {
                let ts = if ts_i == 0 { 50 } else if ts_i == 1 { 100 } else if ts_i == 2 { 200 } else { 500 };
                let sp = if sp_i == 0 { 10 } else if sp_i == 1 { 100 } else if sp_i == 2 { 200 } else { 500 };
                let pl = if pl_i == 0 { -1 } else { 16 };
                var s = terminal_recorder::ReplaySession { last_ts_ms: 100, frames: 1, total_bytes: 10 };
                let exp = sp >= 25 && sp <= 400 && pl >= 0 && ts >= 100;
                let r = terminal_recorder::replay_session(s, ts, pl, sp);
                let post = if exp {
                    r.rc == 0 && r.wait_ms == ((ts - 100) * 100) / sp && s.frames == 2 && s.last_ts_ms == ts
                } else {
                    r.rc > 0 && s.frames == 1 && s.last_ts_ms == 100
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
