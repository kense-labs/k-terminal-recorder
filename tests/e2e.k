import std;
import terminal_recorder from "..";

fn main() {
    var s = terminal_recorder::ReplaySession { last_ts_ms: 100, frames: 1, total_bytes: 12 };
    let r = terminal_recorder::replay_session(s, 300, 24, 200);
    assert(r.ok && r.wait_ms == 100 && r.frame_no == 2 && s.total_bytes == 36);

    let back = terminal_recorder::replay_session(s, 250, 8, 100);
    assert(!back.ok && back.rc == 2 && s.frames == 2);
    assert(terminal_recorder::recorder_diagnostic(back.rc) == "non_monotonic_timestamp");

    let bad_sp = terminal_recorder::replay_session(s, 400, 8, 10);
    assert(!bad_sp.ok && bad_sp.rc == 1);
    assert(terminal_recorder::recorder_diagnostic(0) == "ok");
    assert(terminal_recorder::recorder_diagnostic(1) == "invalid_playback_speed_or_payload");
    assert(terminal_recorder::recorder_diagnostic(2) == "non_monotonic_timestamp");
    assert(terminal_recorder::recorder_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
