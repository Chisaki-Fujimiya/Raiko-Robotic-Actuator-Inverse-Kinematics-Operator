function[J] = J(Robot)
    [RT, ~] = Fk(Robot);
    Pe = RT(1:3,4);
    
    Zn = Z(Robot);
    Pn = P(Robot);
    
    Jv = zeros(3, Robot.DOF);
    for j = 1:Robot.DOF
        Jv(:,j) = cross(Zn(:,j), Pe-Pn(:,j));
    end
    J = Jv;
end