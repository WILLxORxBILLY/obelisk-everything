import FinalTail
set_option maxRecDepth 16384
open CarbonHelixStudy
namespace Legacy
inductive Trie20 where
  | empty
  | leaf (tier depth : Nat)
  | branch (l r : Trie20)

def tok4Bits (t : Tok4) : List Bool :=
  [t.t0.x0, t.t0.x1, t.t0.z0, t.t0.z1,
   t.t1.x0, t.t1.x1, t.t1.z0, t.t1.z1,
   t.t2.x0, t.t2.x1, t.t2.z0, t.t2.z1,
   t.t3.x0, t.t3.x1, t.t3.z0, t.t3.z1,
   t.t0.sgn, t.t1.sgn, t.t2.sgn, t.t3.sgn]

def bits20ToTok4 : List Bool → Option Tok4
  | [x00, x01, z00, z01, x10, x11, z10, z11,
     x20, x21, z20, z21, x30, x31, z30, z31,
     s0, s1, s2, s3] =>
    some ⟨⟨x00, x01, z00, z01, s0⟩, ⟨x10, x11, z10, z11, s1⟩,
          ⟨x20, x21, z20, z21, s2⟩, ⟨x30, x31, z30, z31, s3⟩⟩
  | _ => none

theorem bits20ToTok4_tok4Bits (t : Tok4) : bits20ToTok4 (tok4Bits t) = some t := by
  rcases t with ⟨⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩⟩
  rfl

def lookupTrie20 : Trie20 → List Bool → Option (Nat × Nat)
  | .empty, _ => none
  | .leaf tier depth, [] => some (tier, depth)
  | .leaf _ _, _ :: _ => none
  | .branch _ _, [] => none
  | .branch l _, false :: bs => lookupTrie20 l bs
  | .branch _ r, true :: bs => lookupTrie20 r bs

def lookupTok4 (root : Trie20) (t : Tok4) : Option (Nat × Nat) :=
  lookupTrie20 root (tok4Bits t)
def chTrie20 : Trie20 :=
  (.branch
  (.branch
    (.branch
      (.branch
        .empty
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 1) (.leaf 2 6)) (.branch (.leaf 2 6) (.leaf 2 3))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 2 3) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 5)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 10)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 2 5))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 3 4) (.leaf 3 10)) (.branch (.leaf 3 12) (.leaf 3 6)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 1 2))) (.branch (.branch (.leaf 5 9) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 4))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 1 5) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 3 9))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 8)))))))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 1 5)) (.branch (.leaf 3 7) (.leaf 2 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 4 8))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 8))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 2 3))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 5)))))))
                            .empty)))))
                  .empty)
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 3) (.leaf 2 5)) (.branch (.leaf 2 6) (.leaf 2 5))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 8) (.leaf 4 7)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 5)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 12)))))))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 11)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 6)) (.branch (.leaf 3 7) (.leaf 2 5))) (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 3 12) (.leaf 3 8)))))))
                            .empty)))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 1 5)) (.branch (.leaf 3 7) (.leaf 2 5))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 3 10) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 7))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 7) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 7)))))
                                .empty))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 3 6) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 5 8) (.leaf 3 6))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 1 4) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 11)) (.branch (.leaf 3 6) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 8)))))
                                .empty))
                            .empty))))))))
            .empty)
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 15) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 6 15)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 16)))))
                                .empty))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 4 8))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 11)))))
                                .empty))
                            .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 6 14)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 15)))))))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 5 16)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 4 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 11)))))))
                            .empty)))
                      .empty)))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 6 14)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 15)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 14) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 10))) (.branch (.branch (.leaf 4 13) (.leaf 3 8)) (.branch (.leaf 4 14) (.leaf 3 8)))))))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 16))) (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 14)))))))
                            .empty)))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 15))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 15)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 14)))))
                                .empty))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 15)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 13) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 4 14)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 14) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 9))) (.branch (.branch (.leaf 4 13) (.leaf 3 9)) (.branch (.leaf 4 14) (.leaf 3 7)))))
                                .empty))
                            .empty)))))))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 5 17))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 17)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 5 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 14)) (.branch (.leaf 3 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 13)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 12)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9))))))
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 4 10) (.leaf 5 12)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 9))))))
                              .empty)
                            .empty))))))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 14)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 15)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 4 10) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 4 9))))))
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 12))) (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 3 9) (.leaf 5 13)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            .empty)))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 5 17))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 12) (.leaf 5 15)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty)
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 3 12)) (.branch (.leaf 5 10) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 13)) (.branch (.leaf 3 9) (.leaf 5 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 5 13)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))))
            .empty)))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 7)) (.branch (.leaf 2 6) (.leaf 2 4))) (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 7)) (.branch (.leaf 4 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))))))
                              .empty))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 5 9) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 10) (.leaf 3 8))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 5)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 1 6) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 8))))))))
                          .empty))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 2 4))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 5) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 7))))))
                              .empty))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 1 5)) (.branch (.leaf 3 7) (.leaf 2 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 2 4))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 6))))))))
                          .empty)))
                    .empty)))
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 3) (.leaf 2 5)) (.branch (.leaf 2 5) (.leaf 2 5))) (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 7)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 2 5)) (.branch (.leaf 4 7) (.leaf 4 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 12))))))))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 7))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 1 4)) (.branch (.leaf 3 6) (.leaf 2 5))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 3 12) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 11) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 4 7)))))
                                .empty)))
                          .empty))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 2 5) (.leaf 4 7))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 4 12)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 6)) (.branch (.leaf 3 6) (.leaf 2 5))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 3 12) (.leaf 3 8))))))))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 1 4) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 3 6) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 3 12)) (.branch (.leaf 3 6) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 7))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 6) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 8) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 8) (.leaf 5 8)) (.branch (.leaf 5 8) (.leaf 3 6)))))
                                .empty)))
                          .empty)))))))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 6 14))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 16) (.leaf 5 17))))))
                              .empty))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 18)) (.branch (.leaf 5 12) (.leaf 5 16))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 11)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 5 10))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 15))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 14) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 6 14)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 15) (.leaf 5 15))))))))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 8) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 11) (.leaf 5 15)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 7))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 4 11) (.leaf 3 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11))))))))
                          .empty)
                        .empty))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 16))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 3 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 8) (.leaf 5 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 9))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 12)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 7))) (.branch (.branch (.leaf 4 10) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 9)))))
                                .empty)))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 4 10) (.leaf 5 12)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 9) (.leaf 4 8)))))
                                .empty)))
                          .empty))))))
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 6 14)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 14))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 3 8)) (.branch (.leaf 4 13) (.leaf 3 9))))))))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 17))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 15))))))))
                          .empty)))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 5 9) (.leaf 5 15))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 4 13))))))
                              .empty))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 16)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 13) (.leaf 4 15)) (.branch (.leaf 5 12) (.leaf 4 14)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 8) (.leaf 5 10))) (.branch (.branch (.leaf 4 12) (.leaf 3 10)) (.branch (.leaf 4 13) (.leaf 3 7))))))
                              .empty))
                          .empty)))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 14)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 15)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 10)))))
                                .empty)))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 3 9) (.leaf 5 13))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 4 8) (.leaf 3 7)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 8)))))
                                .empty)))
                          .empty)))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 5 16))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 12) (.leaf 5 16)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 4 9))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 13)) (.branch (.leaf 3 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 5 12)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)))))))
          .empty)
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 7)) (.branch (.leaf 2 4) (.leaf 2 4))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 6) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 6) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))))))
                              .empty)))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 1 6) (.leaf 2 4))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 12)) (.branch (.leaf 3 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 5)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 5 9) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 3 5)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 3 10) (.leaf 3 8))) (.branch (.branch (.leaf 3 7) (.leaf 5 7)) (.branch (.leaf 5 9) (.leaf 3 5))))))))))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 6)) (.branch (.leaf 4 9) (.leaf 2 4))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 1 3)) (.branch (.leaf 3 5) (.leaf 2 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 5)) (.branch (.leaf 3 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 3 5)) (.branch (.leaf 4 10) (.leaf 4 8)))))))))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 6)) (.branch (.leaf 2 4) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 6) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 6) (.leaf 4 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 5) (.leaf 2 6))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 5) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 7))))))
                              .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 3) (.leaf 2 6)) (.branch (.leaf 2 5) (.leaf 2 5))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 4 8)) (.branch (.leaf 4 7) (.leaf 4 7)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 12)))))
                                .empty))))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 7)) (.branch (.leaf 4 8) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 7))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 1 4)) (.branch (.leaf 3 6) (.leaf 2 5))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 3 12) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 11) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 4 7))))))))))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 1 5) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 3 12)) (.branch (.leaf 3 7) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 7))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 7) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 8) (.leaf 5 8)) (.branch (.leaf 5 9) (.leaf 3 6)))))))))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 2 5) (.leaf 4 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 4 12)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 7)) (.branch (.leaf 3 6) (.leaf 2 6))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 3 9) (.leaf 4 8))) (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 3 10) (.leaf 3 8)))))
                                .empty)))))))
                  .empty)
                .empty))
            .empty)
          (.branch
            .empty
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 15))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 14) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 6 14)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 15) (.leaf 5 16)))))
                                .empty))))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 17)) (.branch (.leaf 5 13) (.leaf 5 15)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 5 12)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 6 13))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 5 17))))))
                              .empty)))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 18)) (.branch (.leaf 5 13) (.leaf 5 14))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 5 12))))))
                              .empty)))))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 5 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 3 8) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 7))))))))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 4 8) (.leaf 5 10)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 9)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 15))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 6) (.leaf 4 8))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 5 9)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 6) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 9))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 8) (.leaf 5 11)))))
                                .empty)
                              .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 5 15))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 12) (.leaf 5 16)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 9))) (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9)))))
                                .empty)
                              .empty)))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 13)) (.branch (.leaf 3 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 14) (.leaf 5 9)) (.branch (.leaf 4 15) (.leaf 5 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 11))) (.branch (.branch (.leaf 3 6) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 8))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 5 11)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 2 5)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 10))))))))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 5 10))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 3 9) (.leaf 5 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 5)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 7)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 8)))))))))
                        .empty))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 5 16))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 15)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 4 15))))))
                              .empty))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 14))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 16)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 5 10) (.leaf 4 13)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 3 8))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 15)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 4 13))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 3 9)))))
                                .empty)))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 17))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 4 15)))))
                                .empty))))
                        .empty))
                    .empty))))))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 6 14)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 18) (.leaf 5 15)))))
                                .empty))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 6 14)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 14)))))
                                .empty))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 17)) (.branch (.leaf 5 11) (.leaf 5 17)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 9) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 5 11)))))
                                .empty))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 9) (.leaf 5 15)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 3 8) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty)))))))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 14)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 13)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 6))) (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 4 14)))))
                                .empty)))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 15)) (.branch (.leaf 5 17) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 12)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 3 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 14)) (.branch (.leaf 5 11) (.leaf 5 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 8)) (.branch (.leaf 4 9) (.leaf 5 11)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 15)) (.branch (.leaf 3 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 5 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 5 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 10)))))
                                .empty)))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 5 9))) (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 3 6) (.leaf 4 14)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 13) (.leaf 4 15)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 6 16)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 5 14) (.leaf 4 14)) (.branch (.leaf 5 13) (.leaf 4 13)))))
                                .empty)
                              .empty)))))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 1) (.leaf 2 8)) (.branch (.leaf 2 7) (.leaf 2 5))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 8) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 3) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 6)))))
                                .empty))
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 6)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 2 7) (.leaf 1 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 3 9)))))
                                .empty)))))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 2 5)) (.branch (.leaf 3 9) (.leaf 1 6))) (.branch (.branch (.leaf 3 10) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 9)))))
                                .empty)))))
                      .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 18))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 5 15)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 5 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 13)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 9)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 6) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 5 10)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 8) (.leaf 4 7))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 4 7)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 12)))))
                                .empty)
                              .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 6)) (.branch (.leaf 2 6) (.leaf 2 6))) (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10)))))
                                .empty))))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 10)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 7)) (.branch (.leaf 4 7) (.leaf 3 10))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 3 7)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 6)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 3 7)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 10)))))
                                .empty))
                            .empty))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 5 11) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 7)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 2 5) (.leaf 1 5))) (.branch (.branch (.leaf 3 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 7) (.leaf 3 7)))))
                                .empty))
                            .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 15)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 4 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 13)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 9))) (.branch (.branch (.leaf 3 9) (.leaf 5 9)) (.branch (.leaf 3 6) (.leaf 5 12)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 8)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 16)) (.branch (.leaf 4 12) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 12) (.leaf 2 5)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 8)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))
                .empty))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 5 12)))))
                                .empty))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 16) (.leaf 5 12)))))))))))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))
                            .empty))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 9))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 2 7))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 9)))))))))
                        .empty)))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 5 14)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 12)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 13) (.leaf 4 7)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))))))))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 11))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 5 13)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))))))
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 8) (.leaf 4 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12)))))))))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 8)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 8) (.leaf 5 12))) (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 4 8)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 5 13) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 13) (.leaf 5 12))))))
                              .empty)))
                        .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 5 11) (.leaf 5 12)))))
                                .empty))
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 2 7) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 5 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 5))) (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 4 8))))))))))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 7)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 8)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 5 12))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 5 12)))))))))
                        .empty)
                      .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 3 12))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 3 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 3 9) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 3 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 4 13) (.leaf 5 11)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 4))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 6)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 7))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 2 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 8)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 12))) (.branch (.branch (.leaf 3 8) (.leaf 3 11)) (.branch (.leaf 2 8) (.leaf 4 10))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 2 7)) (.branch (.leaf 3 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 2 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 3 8) (.leaf 2 8)) (.branch (.leaf 3 10) (.leaf 4 10))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 7))))))
                              .empty)))
                        .empty))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 16) (.leaf 4 12))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 14)))))))))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 5 17)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 3 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 12)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 4 8))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 5 10))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 8)))))
                                .empty))
                            .empty))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 5 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 9) (.leaf 5 11)))))
                                .empty))
                            .empty))
                        .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 13)) (.branch (.leaf 3 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 3 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 2 7))) (.branch (.branch (.leaf 2 6) (.leaf 3 12)) (.branch (.leaf 4 8) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 2 8) (.leaf 3 13)) (.branch (.leaf 3 7) (.leaf 4 9))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 3 11) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 3 12) (.leaf 2 7)) (.branch (.leaf 3 6) (.leaf 4 10))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 9))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 15) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 4 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 16)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 9))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 6) (.leaf 3 6)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 9))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 3 8)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 6 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 5 18)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 12)))))))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 10))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 6 15) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 4 13)))))))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 17)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 4 13))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 7)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 8)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 3 9) (.leaf 3 6))))))))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 3 7) (.leaf 3 8))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 15)))))))
                            .empty)))))
                  .empty)
                .empty))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 12))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 4 14) (.leaf 4 8))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 17) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 10))))))
                              .empty)))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 13) (.leaf 5 16)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 12)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 3 8))) (.branch (.branch (.leaf 3 8) (.leaf 3 5)) (.branch (.leaf 4 12) (.leaf 4 14)))))))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 5 15) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 5 10)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 13)) (.branch (.leaf 6 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 12)))))))))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 3 10))) (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 4 13) (.leaf 4 13))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10))))))
                              .empty)))
                        .empty))))
                .empty)
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 6)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 2 9)) (.branch (.leaf 4 10) (.leaf 4 11)))))))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 2 8) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 4)))))))
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 7)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 8) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 9))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 5 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 5) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 6))))))
                              .empty)))
                        .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 12) (.leaf 3 8))) (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 3 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 8) (.leaf 4 15)) (.branch (.leaf 5 12) (.leaf 3 8))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 2 10) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 4 10))))))
                              .empty)
                            .empty)))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 12)) (.branch (.leaf 4 9) (.leaf 3 13))) (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 4 10) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 2 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 12) (.leaf 3 5)) (.branch (.leaf 2 7) (.leaf 4 9)))))))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 3 10) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 5 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 12) (.leaf 4 13)))))))))
                        .empty)
                      .empty)))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 3 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 3 9)))))))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 12))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 2 5)) (.branch (.leaf 4 8) (.leaf 2 8))) (.branch (.branch (.leaf 4 8) (.leaf 3 12)) (.branch (.leaf 4 10) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 3 11) (.leaf 3 6))) (.branch (.branch (.leaf 2 9) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 4 9))))))))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 8))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 1 5) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 9)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 8))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 15))))))
                              .empty)
                            .empty))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 5 9)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 11) (.leaf 2 8)) (.branch (.leaf 4 11) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 2 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 10) (.leaf 3 7)) (.branch (.leaf 2 8) (.leaf 4 11))))))
                              .empty)
                            .empty))
                        .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 3 7)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 3 7) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 6))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 2 7)))))))
                            .empty))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 8)) (.branch (.leaf 5 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 5 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 8)) (.branch (.leaf 3 6) (.leaf 5 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 3 6)) (.branch (.leaf 4 8) (.leaf 4 8)))))))
                            .empty))
                        .empty)
                      .empty)))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 16) (.leaf 5 12))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 3 10))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 12)))))))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 15)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 8)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 4 15))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 9) (.leaf 5 12)))))
                                .empty))))))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 9))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 2 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 9)))))))
                            .empty))
                        .empty)))
                  .empty)
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 12))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 6))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 6) (.leaf 4 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 3 11))) (.branch (.branch (.leaf 4 11) (.leaf 3 12)) (.branch (.leaf 4 11) (.leaf 5 13)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 6))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 8)) (.branch (.leaf 5 11) (.leaf 4 9)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 11) (.leaf 5 11)))))
                                .empty)))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 2 6))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 13)))))
                                .empty)
                              .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 9) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11)))))))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 4 15) (.leaf 3 10)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 2 6) (.leaf 2 8))) (.branch (.branch (.leaf 2 8) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 2 9) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 4 10)))))))
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 5 10))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 12)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 4 6) (.leaf 3 8))) (.branch (.branch (.leaf 1 6) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 10)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 3 11) (.leaf 2 8)) (.branch (.leaf 4 7) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 2 6))) (.branch (.branch (.leaf 3 12) (.leaf 2 9)) (.branch (.leaf 3 6) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 3 11) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 4 14)))))
                                .empty)
                              .empty))))))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 4 12))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 13))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 4 14)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 3))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))))))
                              .empty)
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 10))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 11) (.leaf 5 10)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 6)))))
                                .empty)))))
                      .empty)))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 5 14)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 9)) (.branch (.leaf 4 13) (.leaf 3 7))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 11)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 9) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 14) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 16) (.leaf 5 10))))))
                              .empty)
                            .empty))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 5 8))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 7))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 7))))))
                              .empty)
                            .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 3 10))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 3 7)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 3 11) (.leaf 5 13)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 8) (.leaf 3 11)) (.branch (.leaf 4 13) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 6) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 2 9)) (.branch (.leaf 3 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 7))) (.branch (.branch (.leaf 3 7) (.leaf 2 10)) (.branch (.leaf 3 10) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8)))))))
                            .empty))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 14) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 4 8))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 2 9) (.leaf 3 9))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 8)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 2 10) (.leaf 4 10)))))))
                            .empty)))
                      .empty)))
                .empty)))))))
  (.branch
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 6 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 17) (.leaf 5 15))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 6 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 16) (.leaf 5 15))))))
                              .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 10) (.leaf 5 16)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 3 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 10) (.leaf 5 15)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 3 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty)))))
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 0) (.leaf 2 7)) (.branch (.leaf 2 7) (.leaf 2 4))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 2) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 2 6) (.leaf 1 6))) (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 3 8))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 5) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 3 5))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 2 6)) (.branch (.leaf 3 8) (.leaf 1 6))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 3 8))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8))))))
                              .empty)))
                        .empty))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 18))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 16)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 5 9))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 8) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 11)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 10))) (.branch (.branch (.leaf 3 10) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 13)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 8) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 4 8))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 14)) (.branch (.leaf 4 13) (.leaf 5 11)))))
                                .empty)
                              .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 14)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 14)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 14)) (.branch (.leaf 3 7) (.leaf 4 15))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 15)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 11))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty)
                              .empty))))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 15)) (.branch (.leaf 5 12) (.leaf 5 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 5 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 11))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 8) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 4 14)) (.branch (.leaf 3 6) (.leaf 4 15))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 14) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 15)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 13)))))
                                .empty)
                              .empty))))))))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 6)) (.branch (.leaf 2 7) (.leaf 2 6))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 2 6)) (.branch (.leaf 3 7) (.leaf 1 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 9) (.leaf 3 8))))))
                              .empty)
                            .empty)))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 4 6) (.leaf 3 10))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 3 7))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 2 5) (.leaf 1 5))) (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 7) (.leaf 3 7))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 7))))))
                              .empty)
                            .empty))))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 10))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 16))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 16)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 5 16)) (.branch (.leaf 4 11) (.leaf 5 10)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 8))))))
                              .empty)
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 12))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 3 5) (.leaf 5 12)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 5 11)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 8))))))
                              .empty)
                            .empty))
                        .empty)))))
              .empty)))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 6 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))))))))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 14) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 14)))))))))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 14) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 6)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 3 7)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 7))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 3 7)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 14))))))))
                          .empty)))
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 3) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 1 1) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 5))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 2 8)) (.branch (.leaf 4 10) (.leaf 4 10))))))))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 3 4))) (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 9))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 6)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 7) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 2 8) (.leaf 4 10))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 6))) (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 5))))))))
                          .empty)))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 5 9))) (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 5)))))
                                .empty)))))
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 12) (.leaf 3 8))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 13) (.leaf 3 9)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 4 9) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 2 5)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 7)) (.branch (.leaf 2 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 3 6)) (.branch (.leaf 2 8) (.leaf 4 10))))))))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 12))) (.branch (.branch (.leaf 2 8) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 9) (.leaf 2 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 2 10) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 10)))))
                                .empty)))
                          .empty)))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 4 7)) (.branch (.leaf 3 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 3 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 12)) (.branch (.leaf 5 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 12) (.leaf 4 14)))))))))
                        .empty)
                      .empty))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 13) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 16) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                .empty))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 15)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 11))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 7))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 4 13) (.leaf 4 14))))))))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 15) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 5 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 6 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 5 14))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 7))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 4 13) (.leaf 4 14)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)))))
                      .empty)))
                .empty)
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 4 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 3 9)))))))))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 3 7))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 3 8))) (.branch (.branch (.leaf 4 8) (.leaf 3 11)) (.branch (.leaf 5 11) (.leaf 4 14)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 4 8))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 3 9)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 2 4)) (.branch (.leaf 4 8) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 2 10) (.leaf 3 7)) (.branch (.leaf 3 11) (.leaf 4 8)))))))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 4 11) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 2 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 2 8) (.leaf 4 10)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 9)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 3 7))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 10)))))
                                .empty))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 2 7))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 9))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 2 7) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 9)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 2 8) (.leaf 4 9))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 5 7)) (.branch (.leaf 4 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 3 5)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 8))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 5 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 8)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 3 8)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 5 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 5 13))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 3 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 3 11))) (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 17) (.leaf 5 12)))))))))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 2 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 10))))))))))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 2 6) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 4 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 5 15))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 3 8))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 12))))))
                              .empty))
                          .empty)
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 7)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 9) (.leaf 5 11)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))))))))
                        .empty)
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 1) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 5))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 4 11) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 3 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 5))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 3 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 3 9) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 2 4))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 6)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 2 7) (.leaf 3 7))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 9)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 2 8) (.leaf 4 11)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 11)) (.branch (.leaf 3 10) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 7)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 3 8) (.leaf 2 9)) (.branch (.leaf 3 11) (.leaf 4 10)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8)))))
                                .empty)))))
                      .empty))))
              .empty))
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 13)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 11))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 3 12) (.leaf 5 12))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                .empty)))))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 13)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 12)) (.branch (.leaf 4 12) (.leaf 5 11)))))
                                .empty)))))
                      .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 14)))))))))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 4 7))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 8))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 5 9)))))))
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 17)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 4 13))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 4 12) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 6)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 6)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7))))))))))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 9)))))))
                            .empty)))
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 12)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 14) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 4 15)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 3 12) (.leaf 2 7)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 6) (.leaf 2 7))) (.branch (.branch (.leaf 3 13) (.leaf 2 7)) (.branch (.leaf 3 7) (.leaf 4 9)))))))
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 15) (.leaf 4 14))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 16) (.leaf 3 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 2 6) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 5)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 2 7) (.leaf 3 12)) (.branch (.leaf 3 8) (.leaf 4 9)))))
                                .empty)))))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 12)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 5 10)))))))
                            .empty))
                        .empty)
                      .empty)))))))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 17) (.leaf 5 13)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 3 11))) (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 5 12) (.leaf 5 12))))))))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 3 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 10) (.leaf 5 13))))))
                              .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 2 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 10))))))))
                          .empty))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 12)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 10))))))))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 12)) (.branch (.leaf 3 7) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 9)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 16) (.leaf 3 9))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 2 7) (.leaf 3 10)) (.branch (.leaf 4 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 2 9) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 4 10))))))))
                          .empty))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 3 12) (.leaf 2 7)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 6) (.leaf 2 6))) (.branch (.branch (.leaf 3 13) (.leaf 2 8)) (.branch (.leaf 3 6) (.leaf 4 8)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 4 14)))))
                                .empty)
                              .empty)))))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 2 2) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 13))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 14)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 7)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 5 10))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 17)) (.branch (.leaf 5 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 13))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 5)))))
                                .empty)))
                          .empty))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 5 10)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 7))))))
                              .empty)))
                        .empty)))))))
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 13)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 4 7) (.leaf 4 8)))))
                                .empty)
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 14)) (.branch (.leaf 5 13) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 4 11) (.leaf 5 13))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 4 9))))))
                              .empty))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 7))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 3 12) (.leaf 5 12))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 5 14) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 13)))))
                                .empty)
                              .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 6) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 14) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 4 14))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 9) (.leaf 5 10)))))
                                .empty))
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 5 14))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 3 7))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 7)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))
                                .empty))
                            .empty))))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 4 11) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 3 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 7))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 3 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 14))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 5 12)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 2 8)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 8))) (.branch (.branch (.leaf 3 7) (.leaf 2 9)) (.branch (.leaf 3 11) (.leaf 4 10)))))
                                .empty))
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 5) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 3 11))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 2 9) (.leaf 3 9))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 2 9) (.leaf 4 11))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8)))))
                                .empty))
                            .empty))
                        .empty)))))
              .empty)))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 6 13)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 5 13)))))))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 6 14)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 17) (.leaf 5 14))))))))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 15) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 15)) (.branch (.leaf 5 11) (.leaf 5 17)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 5 11)))))))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 15) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 11) (.leaf 5 16)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 12))))))))
                          .empty)
                        .empty))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 7)) (.branch (.leaf 2 6) (.leaf 2 6))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 11))))))))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 2 6) (.leaf 1 6))) (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 8)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 1 5))) (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 4)) (.branch (.leaf 3 8) (.leaf 1 5))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 6)) (.branch (.leaf 3 10) (.leaf 3 7)))))))))
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 10)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 1 5))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 4 7) (.leaf 3 10))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 6))))))))
                          .empty)
                        .empty))))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))) (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 5 14)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 5 9)) (.branch (.leaf 4 12) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 2 5)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 5 8))))))))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 16)) (.branch (.leaf 4 12) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 4 11) (.leaf 4 6)) (.branch (.leaf 4 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 6))))))))))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 12))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 5 12)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 5 8))) (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 3 6) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 1) (.leaf 2 8)) (.branch (.leaf 2 5) (.leaf 2 5))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 8) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))))))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 2 5)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 3 10) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 3 9) (.leaf 3 6))))))))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 2 5) (.leaf 1 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 6)) (.branch (.leaf 5 8) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 8)) (.branch (.leaf 3 9) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 5 8)) (.branch (.leaf 5 10) (.leaf 3 6))))))))))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 9)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 3 6)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 3 6) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 6)))))))
                            .empty)))
                      .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 10) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 18))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 5 14)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 5 9))) (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 11) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 7) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 4 14) (.leaf 5 9)) (.branch (.leaf 4 13) (.leaf 5 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 6)) (.branch (.leaf 4 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 2 4)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 6)) (.branch (.leaf 4 6) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 9)))))))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 5 8))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 12))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 15)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 6 16)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 4 12)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 3 7) (.leaf 4 13)))))))
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 3 8) (.leaf 4 13))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 15)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 15)) (.branch (.leaf 5 11) (.leaf 5 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 5 11)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 14) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 5 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 12)))))))
                            .empty))
                        .empty))
                    .empty))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 16)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 10) (.leaf 5 12)))))))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 3 9))) (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 15) (.leaf 5 11)))))
                                .empty)))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 5 12)))))))
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 7) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 5 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 5 8) (.leaf 4 8))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 14) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 8)))))
                                .empty)))
                          .empty)))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 4 11))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 5 9)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 5 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 5 10)))))
                                .empty))))
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 3 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 14)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 5 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 6)))))
                                .empty)))
                          .empty))))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 13)) (.branch (.leaf 3 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 8)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 4 8))) (.branch (.branch (.leaf 2 6) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 9)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 4 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 16)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 3 10) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 3 11) (.leaf 2 8)) (.branch (.leaf 3 8) (.leaf 4 10)))))
                                .empty)))))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 3 9)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 2 7))) (.branch (.branch (.leaf 2 7) (.leaf 3 12)) (.branch (.leaf 4 7) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 2 8) (.leaf 3 13)) (.branch (.leaf 3 6) (.leaf 4 9))))))
                              .empty))
                          .empty)))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 12)))))))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 16) (.leaf 5 11)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 8)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 2 7) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 5 7)))))
                                .empty)))))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 16)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 3 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 5 10) (.leaf 5 11)))))))
                            .empty))
                        .empty)
                      .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 6))) (.branch (.branch (.leaf 3 4) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 3 12))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 3 10) (.leaf 5 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 2 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 3 9) (.leaf 2 10)) (.branch (.leaf 3 9) (.leaf 4 11)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 2 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 12))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 2 9) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 4 7)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 5 13) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 3 11) (.leaf 5 14))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 12) (.leaf 5 13)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 10) (.leaf 3 8)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 11)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 5))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 7)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 3 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 13) (.leaf 5 12))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 5))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8)))))))
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 2 5)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 10) (.leaf 5 13)))))))
                            .empty))
                        .empty))
                    .empty))
                .empty)))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 8) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 15) (.leaf 5 11))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 10)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 15)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 4 14))) (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 4 15))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 10) (.leaf 5 11))))))))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12))))))))
                          .empty)
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 9))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 2 6))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 5 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 8)))))
                                .empty))
                            .empty))))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 11)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 12))))))))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 6))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 8))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 2 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 5 8))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 5 16) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 15)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 7)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 5 8)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 8)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 3 8) (.leaf 3 6)) (.branch (.leaf 5 10) (.leaf 5 11))))))))
                          .empty)
                        .empty)
                      .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 3 12))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 7)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 11) (.leaf 5 13)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 9)) (.branch (.leaf 2 9) (.leaf 3 8))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 2 10) (.leaf 4 10)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 2 9)) (.branch (.leaf 3 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 2 9))) (.branch (.branch (.leaf 3 8) (.leaf 2 10)) (.branch (.leaf 3 9) (.leaf 4 11))))))
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 12)) (.branch (.leaf 3 10) (.leaf 5 14))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 12) (.leaf 5 13)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 3 6) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 3 12))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      .empty))))))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 13)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 7)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 2 9) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 4 7) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 4 15)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 3 10) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 2 7) (.leaf 2 7))) (.branch (.branch (.leaf 3 11) (.leaf 2 9)) (.branch (.leaf 3 7) (.leaf 4 9))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 4 8))) (.branch (.branch (.leaf 2 6) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 1 6) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 10)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 14))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 8))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 3 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 2 6))) (.branch (.branch (.leaf 2 8) (.leaf 3 11)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 2 9) (.leaf 3 12)) (.branch (.leaf 3 6) (.leaf 4 8)))))
                                .empty))
                            .empty)))))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 7)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 4 11))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 13))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 8))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 10))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 5 11))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 11) (.leaf 5 10))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 6) (.leaf 5 10))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 14)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 6))))))
                              .empty)
                            .empty))))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 3 10) (.leaf 5 12))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 4) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 11)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 4))))))
                              .empty)
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 6))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 11))))))
                              .empty)
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 6))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 7))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 5 12)))))
                                .empty))
                            .empty))))
                    .empty)))
              .empty)))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 5 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 4 13))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 18)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 6 15) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 4 12)))))
                                .empty)))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 14) (.leaf 4 15))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 3 8)))))
                                .empty)))
                          .empty))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 3 9) (.leaf 3 8))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 4 15)))))
                                .empty))
                            .empty))
                        .empty))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 3 5) (.leaf 3 9)) (.branch (.leaf 3 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 3 7)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 8) (.leaf 3 12))) (.branch (.branch (.leaf 4 11) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 2 7) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 2 6) (.leaf 4 11))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 15))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 5) (.leaf 4 8))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 7) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 2 5)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 4 7) (.leaf 3 12)) (.branch (.leaf 4 9) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 6))) (.branch (.branch (.leaf 2 9) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 4 9)))))
                                .empty)))
                          .empty))
                      .empty))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 7)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 4 10))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 7) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 8)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 5 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 3 6) (.leaf 5 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 2 7)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 5) (.leaf 4 8)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 10)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 9) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 8) (.leaf 4 10))) (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 6))))))
                              .empty))
                          .empty))
                      .empty)))
                .empty)))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 11)) (.branch (.leaf 5 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 5 8) (.leaf 5 8)))) (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 10)) (.branch (.leaf 3 6) (.leaf 5 8))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 3 6)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 9))) (.branch (.branch (.leaf 3 7) (.leaf 2 9)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 6))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 7) (.leaf 4 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 7)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 8) (.leaf 4 10))) (.branch (.branch (.leaf 2 8) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 7) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 3 5) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 7) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 11)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 5 8) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 3 6)))))
                                .empty))
                            .empty))
                        .empty)))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 4) (.leaf 3 9)) (.branch (.leaf 3 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 3 6))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 15)) (.branch (.leaf 5 11) (.leaf 3 8))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 5 13) (.leaf 3 9))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 4 15)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 7))) (.branch (.branch (.leaf 1 4) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 12)) (.branch (.leaf 4 8) (.leaf 3 13))) (.branch (.branch (.leaf 4 10) (.leaf 2 7)) (.branch (.leaf 4 10) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 2 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 12) (.leaf 3 7)) (.branch (.leaf 2 7) (.leaf 4 10)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 7)) (.branch (.leaf 2 5) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 10)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 8)) (.branch (.leaf 3 6) (.leaf 5 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 4 7) (.leaf 3 11)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 3 6))) (.branch (.branch (.leaf 2 8) (.leaf 3 8)) (.branch (.leaf 3 12) (.leaf 4 9))))))
                              .empty)
                            .empty))
                        .empty))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 13)) (.branch (.leaf 6 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 11)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 14) (.leaf 4 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                .empty))
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 13) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 11))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 8))) (.branch (.branch (.leaf 5 13) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 4 11) (.leaf 4 13))))))
                              .empty)
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 14) (.leaf 4 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 17) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 6 14) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 12))))))
                              .empty)
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 5 13) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 4 12) (.leaf 4 12)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 13) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 12)))))
                                .empty))
                            .empty))))
                    .empty))
                .empty)
              .empty)))))))



end Legacy
