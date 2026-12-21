namespace terminal_recorder_core;

inline fn scaled_delay(delta_ms: i64, speed_pct: i64) -> i64 {
    return (delta_ms * 100) / speed_pct;
}
