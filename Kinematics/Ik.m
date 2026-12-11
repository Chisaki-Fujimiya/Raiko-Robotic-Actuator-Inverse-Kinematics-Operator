function [an, Converged, iteration, Error, Pe] = Ik(Robot, Target)
    an = Robot.JointTheta;
    [RT, ~] = Fk(Robot);
    Pe = RT(1:3,4);

    k = 0;
    Lambda = 0.01;
    Error = norm(Target(:)-Pe);
    while Error > 0.00001 && k < 1000
        k = k + 1;
        Jv = J(Robot);
        
        an = Robot.JointTheta + ( ...
             (Jv' * ((Jv*Jv' + Lambda^2*eye(3)) \ ...
             (Target(:)-Pe)))');
        Robot.JointTheta = an;

        [RT, ~] = Fk(Robot);
        Pe = RT(1:3,4);        
        Error = norm(Target(:)-Pe);
        %{
        fprintf('Iteration: %.d\n', k);
        fprintf('Current Position: %.4f %.4f %.4f\n', Pe);
        fprintf('Error: %.8f\n', Error);
        fprintf('\n');
        %}
    end
    Converged = Error <= 0.00001;
    iteration = k;
end