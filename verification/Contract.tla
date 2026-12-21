---- MODULE Contract ----
\* sync: 8131efff4c15caa390f2373b9e34d34c427b4dd3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8131eff
\* anchor accepted: verification/model.k:5@8131eff
\* anchor post: verification/model.k:5@8131eff
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4}
Observed == {2,3,4}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8131eff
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
