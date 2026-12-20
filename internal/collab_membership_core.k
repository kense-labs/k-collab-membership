namespace collab_membership_core;

import std;

fn has_uid(arr: const i64[:], n: i64, uid: i64) -> bool {
    for i in 0..n {
        if arr[i] == uid { return true; }
    }
    return false;
}
