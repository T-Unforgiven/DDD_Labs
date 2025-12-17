function drawSpacecraft(uu)

    % process inputs to function
    pn       = uu(1);       % inertial North position     
    pe       = uu(2);       % inertial East position
    pd       = uu(3);           
    u        = uu(4);       
    v        = uu(5);       
    w        = uu(6);       
    phi      = uu(7);       % roll angle         
    theta    = uu(8);       % pitch angle     
    psi      = uu(9);       % yaw angle     
    p        = uu(10);       % roll rate
    q        = uu(11);       % pitch rate     
    r        = uu(12);       % yaw rate    
    t        = uu(13);       % time

    % define persistent variables 
    persistent spacecraft_handle;
    persistent Vertices
    persistent Faces
    persistent facecolors
    
    % first time function is called, initialize plot and persistent vars
    if t==0
        %set_param('mavsim_chap2/North', 'Gain', num2str(0))
        %set_param('mavsim_chap2/East', 'Gain', num2str(0))
        %set_param('mavsim_chap2/Down', 'Gain', num2str(0))
        %set_param('mavsim_chap2/Roll', 'Gain', num2str(0))
        %set_param('mavsim_chap2/Pitch', 'Gain', num2str(0))
        %set_param('mavsim_chap2/Yaw', 'Gain', num2str(0))

        figure(1)
        [Vertices, Faces, facecolors] = defineSpacecraftBody;
        spacecraft_handle = drawSpacecraftBody(Vertices,Faces,facecolors,...
                                               pn,pe,pd,phi,theta,psi,...
                                               [],t);
        title('Spacecraft')
        xlabel('East')
        ylabel('North')
        zlabel('-Down')
        view(32,47)  % set the vieew angle for figure
        axis([-1000,1000,-1000,1000,-1000,1000]);
        hold on
        grid on
        
    % at every other time step, redraw base and rod
    else 
        drawSpacecraftBody(Vertices,Faces,facecolors,...
                           pn,pe,pd,phi,theta,psi,...
                           spacecraft_handle,t);
        %{
        pn = pn + 0.08;  
        set_param('mavsim_chap2/North', 'Gain', num2str(pn));      
        if t > 50
            psi = psi + 0.002;
            set_param('mavsim_chap2/Yaw', 'Gain', num2str(psi));
            pe = pe - 0.11;
            set_param('mavsim_chap2/East', 'Gain', num2str(pe));
        end
        %}
    end
end

  
%=======================================================================
% drawSpacecraft
% return handle if 3rd argument is empty, otherwise use 3rd arg as handle
%=======================================================================
%
function handle = drawSpacecraftBody(V,F,patchcolors,...
                                     pn,pe,pd,phi,theta,psi,...
                                     handle,t)
  V = rotate(V', phi, theta - 0.48, psi)';  % rotate spacecraft
  V = translate(V', pn, pe, pd - 10*t)';  % translate spacecraft
  % transform vertices from NED to XYZ (for matlab rendering)
  R = [...
      0, 1, 0;...
      1, 0, 0;...
      0, 0, -1;...
      ];
  V = V*R;
  
  if isempty(handle)
  handle = patch('Vertices', V, 'Faces', F,...
                 'FaceVertexCData',patchcolors,...
                 'FaceColor','flat');
  else
    set(handle,'Vertices',V,'Faces',F);
    drawnow
  end
end

%%%%%%%%%%%%%%%%%%%%%%%
function XYZ=rotate(XYZ,phi,theta,psi)
  % define rotation matrix
  R_roll = [...
          1, 0, 0;...
          0, cos(phi), sin(phi);...
          0, -sin(phi), cos(phi)];
  R_pitch = [...
          cos(theta), 0, -sin(theta);...
          0, 1, 0;...
          sin(theta), 0, cos(theta)];
  R_yaw = [...
          cos(psi), sin(psi), 0;...
          -sin(psi), cos(psi), 0;...
          0, 0, 1];
  R = R_roll*R_pitch*R_yaw;
  % rotate vertices
  XYZ = R*XYZ;
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% translate vertices by pn, pe, pd
function XYZ = translate(XYZ,pn,pe,pd)
  XYZ = XYZ + repmat([pn;pe;pd],1,size(XYZ,2));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% define spacecraft vertices and faces
function [V,F,colors] = defineSpacecraftBody()
    % Define the vertices (physical location of vertices
    V = [...
        0    0      0;... % point 1
        -18  40    0;... % point 2
        -25  40    -14;... % point 3
        -25  40    0;... % point 4
        
        -25  32    0;... % point 5
        -21  32    0;... % point 6
        -21  8    0;... % point 7
        -25  8    0;... % point 8

        -25  6    0;... % point 9
        -19  6    0;... % point 10
        -19  -6    0;... % point 11
        -25  -6    0;... % point 12

        -25  -8    0;... % point 13
        -21  -8    0;... % point 14
        -21  -32    0;... % point 15
        -25  -32    0;... % point 16

        -25  -40   0;... % point 17
        -25  -40   -14;... % point 18
        -18  -40   0;... % point 19
    ];

    V = V.*10;

    % define faces as a list of vertices numbered above
    F = [
        1, 2, 4;
        1, 17, 19;
        1, 4, 10;
        4, 9, 10;
        1, 10, 11;
        1, 17, 11;
        17, 11, 12;


        2, 3, 4;
        17, 18, 19;

        5, 6, 7;
        7, 8, 5;

        13, 14, 15;
        15, 16, 13;
        ];

    % define colors for each face    
    myred = [1, 0, 0];
    mygreen = [0, 1, 0];
    myblue = [0, 0, 1];
    myyellow = [1, 1, 0];
    mycyan = [0, 1, 1];

    colors = [
        myred;  
        myred; 
        myred;
        myred;
        myred;
        myred;
        myred;
        
        mygreen;
        mygreen;

        myblue;
        myblue;

        myblue;
        myblue;
        ];
end
  