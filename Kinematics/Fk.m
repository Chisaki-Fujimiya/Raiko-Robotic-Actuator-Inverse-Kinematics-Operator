function [Fk, Tn] = Fk(Robot)
    Fk = eye(4);
    Tn = zeros(4,4,Robot.DOF);
    for i = 1:Robot.DOF
        Fk = Fk * R(Robot.JointAxis(i), deg2rad(Robot.JointTheta(i)))...
                * T(Robot.LinkAxis(i), Robot.Link(i));
        Tn(:,:,i) = Fk;
    end
end