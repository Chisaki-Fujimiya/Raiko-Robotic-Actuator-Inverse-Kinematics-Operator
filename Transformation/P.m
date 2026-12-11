function [P] = P(Robot)
    P = zeros(3, Robot.DOF);
    [~, Tn] = Fk(Robot);

    for i = 1:Robot.DOF
        if i == 1
            Tprev = eye(4);
        else
            Tprev = Tn(:,:,i-1);
        end
        P(:,i) = Tprev(1:3,4);
    end
end