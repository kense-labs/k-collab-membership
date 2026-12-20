---- MODULE Contract ----
\* sync: 8a7f0fead19cf4fb9df8b742f5c27283debf3790
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8a7f0fe
\* anchor accepted: verification/model.k:5@8a7f0fe
\* anchor post: verification/model.k:5@8a7f0fe
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {12,16}
Observed == {12,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8a7f0fe
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
