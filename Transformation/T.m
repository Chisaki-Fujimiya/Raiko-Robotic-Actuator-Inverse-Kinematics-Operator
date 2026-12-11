function [T] = T(axis, link)
    switch upper(axis)
        case 'X'
            T = Tx(link);
        case 'Y'
            T = Ty(link);
        case 'Z'
            T = Tz(link);
    end
end

function [Tx] = Tx(Link)
    Tx = [1, 0, 0, Link;
          0, 1, 0, 0;
          0, 0, 1, 0;
          0, 0, 0, 1];
end

function [Ty] = Ty(Link)
    Ty = [1, 0, 0, 0;
          0, 1, 0, Link;
          0, 0, 1, 0;
          0, 0, 0, 1];
end

function [Tz] = Tz(Link)
    Tz = [1, 0, 0, 0;
          0, 1, 0, 0;
          0, 0, 1, Link;
          0, 0, 0, 1];
end