import Past
def sh : Finite.Item → String | .start 0 => "x" | .start _ => "y" | .made a b => "[" ++ sh a ++ "," ++ sh b ++ "]"
#eval IO.println (String.intercalate " " ((Past.marks 60).1.map sh))
-- a third start thing no longer meets the statement
example : ¬ Past.XY (.start 2) := by show ¬ (2 < 2); decide
