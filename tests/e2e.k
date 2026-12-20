import std;
import collab_membership from "..";

fn main() {
    var t = collab_membership::Team { max_seats: 2, version: 1, .. };
    let r1 = collab_membership::add_member(t, 10, 1);
    assert(r1.ok && r1.member_count == 1 && r1.new_version == 2);

    let stale = collab_membership::add_member(t, 20, 1);
    assert(!stale.ok && stale.rc == 2 && t.count == 1);
    assert(collab_membership::membership_diagnostic(stale.rc) == "stale_team_version");

    let b1 = collab_membership::add_member(t, 0, 2);
    assert(!b1.ok && b1.rc == 1);
    let b3 = collab_membership::add_member(t, 10, 2);
    assert(!b3.ok && b3.rc == 3);
    let r2 = collab_membership::add_member(t, 20, 2);
    assert(r2.ok && r2.member_count == 2);
    let b4 = collab_membership::add_member(t, 30, 3);
    assert(!b4.ok && b4.rc == 4);
    assert(collab_membership::membership_diagnostic(0) == "ok");
    assert(collab_membership::membership_diagnostic(1) == "invalid_user_id");
    assert(collab_membership::membership_diagnostic(3) == "duplicate_team_member");
    assert(collab_membership::membership_diagnostic(4) == "team_seat_limit_reached");
    print("E2E OK");
}
