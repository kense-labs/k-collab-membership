namespace collab_membership;

import std;
import .internal.collab_membership_core;

struct Team {
    max_seats: i64     = 4,
    version:   i64     = 1,
    count:     i64     = 0,
    uids:      i64[16] = [0; 16],
}

struct MemberResult {
    ok:           bool = false,
    rc:           i64  = 0,
    member_count: i64  = 0,
    new_version:  i64  = 0,
}

inline fn membership_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_user_id"; }
    if rc == 2 { return "stale_team_version"; }
    if rc == 3 { return "duplicate_team_member"; }
    return "team_seat_limit_reached";
}

inline fn add_member(team: Team&, uid: i64, expected_ver: i64) -> MemberResult {
    if uid <= 0 {
        return MemberResult { ok: false, rc: 1, member_count: team.count, new_version: team.version };
    }
    if expected_ver != team.version {
        return MemberResult { ok: false, rc: 2, member_count: team.count, new_version: team.version };
    }
    if collab_membership_core::has_uid(team.uids[..], team.count, uid) {
        return MemberResult { ok: false, rc: 3, member_count: team.count, new_version: team.version };
    }
    if team.count >= team.max_seats || team.count >= 16 {
        return MemberResult { ok: false, rc: 4, member_count: team.count, new_version: team.version };
    }
    team.uids[team.count & 15] = uid;
    team.count += 1;
    team.version += 1;
    return MemberResult { ok: true, rc: 0, member_count: team.count, new_version: team.version };
}
