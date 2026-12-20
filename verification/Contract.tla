---- MODULE Contract ----
\* sync: 1d7e09bda80343111ccc4cb97710794472c108ce
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1d7e09b
\* anchor accepted: verification/model.k:5@1d7e09b
\* anchor post: verification/model.k:5@1d7e09b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,10,12,14,16}
Observed == {2,4,6,8,10,12,14,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1d7e09b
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
