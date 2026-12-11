function [R] = R(axis, theta)
    switch upper(axis)
        case 'X'
            R = Rx(theta);
        case 'Y'
            R = Ry(theta);
        case 'Z'
            R = Rz(theta);
    end
end

function [Rx] = Rx(theta)
    Rx = [1, 0, 0, 0;
          0, cos(theta), -sin(theta), 0;
          0, sin(theta), cos(theta), 0;
          0, 0, 0, 1];
end

function [Ry] = Ry(theta)
    Ry = [cos(theta), 0, sin(theta), 0;
          0, 1, 0, 0;
          -sin(theta), 0, cos(theta), 0;
          0, 0, 0, 1];
end

function [Rz] = Rz(theta)
    Rz = [cos(theta), -sin(theta), 0, 0;
          sin(theta), cos(theta), 0, 0;
          0, 0, 1, 0;
          0, 0, 0, 1];
end