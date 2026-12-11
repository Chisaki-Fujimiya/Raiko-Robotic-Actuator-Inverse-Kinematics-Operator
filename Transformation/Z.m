function [Z] = Z(Robot)
    Z = zeros(3, Robot.DOF);
    [~, Tn] = Fk(Robot);

    for i = 1:Robot.DOF
        switch upper(Robot.JointAxis(i))
            case 'X'
                Zi = [1; 0; 0];
            case 'Y'
                Zi = [0; 1; 0];
            case 'Z'
                Zi = [0; 0; 1];
            otherwise
                error('Invalid joint axis.');
        end
        if i == 1
            Rprev = eye(3);
        else
            Rprev = Tn(1:3,1:3,i-1);
        end
        Z(:,i) = Rprev * Zi;
    end
end