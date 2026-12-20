import std;
import collab_membership from "..";

fn main() {
    var t = collab_membership::Team { max_seats: 2, version: 1, .. };
    let r1 = collab_membership::add_member(t, 10, 1);
    assert(r1.ok && r1.member_count == 1 && r1.new_version == 2);

    let stale = collab_membership::add_member(t, 20, 1);
    assert(!stale.ok && stale.rc == 2 && t.count == 1);
    assert(collab_membership::membership_diagnostic(stale.rc) == "stale_team_version");
    print("E2E OK");
}
