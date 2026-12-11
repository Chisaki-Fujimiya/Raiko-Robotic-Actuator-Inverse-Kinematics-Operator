function [Reachable] = Rm(Robot, Target)
    [~, Reachable] = Ik(Robot, Target);
end