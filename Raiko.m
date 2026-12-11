clc;
clearvars;

fprintf('Raiko - Robotic Actuator Inverse Kinematics Operator \n');
fprintf(['Hello! I am Raiko, a programming system developed by Chisaki to ' ...
    'automatically solve multibody three-dimensional inverse kinematics\n' ...
    'using the pseudoinverse jacobian method, making robotic system implementation easier\n']); 
fprintf('\n');
state = 'N';
cont = 'Y';

while cont ~= 'N'
    while state ~= 'Y'
        Robot.Name = input('Enter Robot name: ', 's');
        Robot.DOF = input('Enter how many Degree of Freedom: ');
        Robot.JointAxis = input('Enter joint axes: ', 's');
        while length(Robot.JointAxis) ~= Robot.DOF || ...
                any(~ismember(upper(Robot.JointAxis), 'XYZ'))
            fprintf('Invalid joint axis. Check the DOF and use only X, Y, and Z \n');
            Robot.JointAxis = input('Enter joint axes: ', 's');
        end
    
        Robot.Link = input('Enter link lengths: ');
        while length(Robot.Link) ~= Robot.DOF 
            fprintf('Enter an amount of link length equal to your DOF \n');
            Robot.Link = input('Enter link lengths: ');
        end
    
        Robot.LinkAxis = input('Enter link axes: ', 's');
        while length(Robot.LinkAxis) ~= Robot.DOF || ...
                any(~ismember(upper(Robot.LinkAxis), 'XYZ'))
            fprintf('Invalid Link Axis, Check the DOF and use only X, Y, and Z \n');
            Robot.LinkAxis = input('Enter link axes: ', 's');
        end
    
        Robot.JointTheta = input('Enter joint angles: ');
        while length(Robot.JointTheta) ~= Robot.DOF || ...
                any(Robot.JointTheta < 0 | Robot.JointTheta > 360)
            fprintf(['Invalid joint angle. Check the DOF and angle must be greater 0 ' ...
                'and less than 360 \n']);
            Robot.JointTheta = input('Enter joint angles: ');
        end
    
        target = input('Enter target position: ');
        while length(target) ~= 3 || ~Rm(Robot, target) 
            fprintf('Target position is unreachable. Enter another target position \n');
            target = input('Enter target position: ');
        end
    
        fprintf('\n');
        disp(Robot);
        state = input('Continue with this configuration? Y/N: ' , 's');
        while any(~ismember(upper(state), 'YN'))
            fprintf('Invalid answer, answer Y or N only');
            state = input('Continue with this configuration? Y/N: ', 's');
        end
        state = upper(state);
    end
    [an, converged, iteration, error, position] = Ik(Robot, target);
    fprintf('\n');
    fprintf('RESULT: \n');
    fprintf('Converged at %.d iteration \n', iteration);
    fprintf('Error: %.4f \n', error);
    fprintf('Current Position: %.4f %.4f %.4f\n', position);
    fprintf('Angle in degrees: %.4f\n', an);
    
    fprintf('\n');
    cont = input('Continue with another configuration? Y/N: \n', 's');
    while any(~ismember(upper(cont), 'YN'))
        fprintf('Invalid answer, answer Y or N only\n');
        cont = input('Continue with another configuration? Y/N: ', 's');
    end
    state = 'N';
end