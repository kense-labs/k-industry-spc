---- MODULE Contract ----
\* sync: e6baa2bd72d7f3c1f7127401c2bd2b251281c498
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e6baa2b
\* anchor accepted: verification/model.k:5@e6baa2b
\* anchor post: verification/model.k:5@e6baa2b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,12,13,14,15,16}
Observed == {9,10,11,12,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e6baa2b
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
