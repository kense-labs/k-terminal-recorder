namespace terminal_recorder;

import std;
import .internal.terminal_recorder_core;

struct ReplaySession {
    last_ts_ms:  i64 = 0,
    frames:      i64 = 0,
    total_bytes: i64 = 0,
}

struct ReplayResult {
    ok:       bool = false,
    rc:       i64  = 0,
    wait_ms:  i64  = 0,
    frame_no: i64  = 0,
}

inline fn recorder_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_playback_speed_or_payload"; }
    if rc == 2 { return "non_monotonic_timestamp"; }
    return "unknown_error";
}

inline fn replay_session(rec: ReplaySession&, frame_ts_ms: i64, payload_len: i64, speed_pct: i64) -> ReplayResult {
    if speed_pct < 25 || speed_pct > 400 || payload_len < 0 {
        return ReplayResult { ok: false, rc: 1, .. };
    }
    if frame_ts_ms < rec.last_ts_ms {
        return ReplayResult { ok: false, rc: 2, .. };
    }
    let wait = terminal_recorder_core::scaled_delay(frame_ts_ms - rec.last_ts_ms, speed_pct);
    rec.last_ts_ms = frame_ts_ms;
    rec.frames += 1;
    rec.total_bytes += payload_len;
    return ReplayResult { ok: true, rc: 0, wait_ms: wait, frame_no: rec.frames };
}
