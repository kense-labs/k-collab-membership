import std;
import collab_membership from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let uids: const i64[4] = [0, 10, 20, 30];
    let vers: const i64[2] = [1, 2];
    let caps: const i64[2] = [1, 2];
    for ui in 0..4 {
        for vi in 0..2 {
            for ci in 0..2 {
                var t = collab_membership::Team { max_seats: caps[ci], version: 2, count: 1, .. };
                t.uids[0] = 10;
                let exp = uids[ui] > 0 && vers[vi] == 2 && uids[ui] != 10 && caps[ci] > 1;
                let r = collab_membership::add_member(t, uids[ui], vers[vi]);
                let post = if exp { r.rc == 0 && t.count == 2 && t.version == 3 } else { r.rc > 0 && t.count == 1 && t.version == 2 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
