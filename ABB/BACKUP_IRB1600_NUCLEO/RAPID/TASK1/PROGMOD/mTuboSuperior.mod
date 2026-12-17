MODULE mTuboSuperior
    CONST robtarget Target_100:=[[715.709956447,465.097538685,1008.107335918],[0.064380526,-0.886043973,0.436432442,0.142505965],[-1,-1,0,0],[9E9,0.00001,0.00001,9E9,9E9,9E9]];
    CONST robtarget Target_110:=[[527.39,328.40,531.18],[0.0680916,0.664126,-0.697663,-0.259933],[0,-1,1,0],[9E+09,-0.000210855,0.000692234,9E+09,9E+09,9E+09]];
    CONST robtarget Target_120:=[[527.20,368.79,531.83],[0.101196,0.668312,-0.693933,-0.248143],[0,-1,1,0],[9E+09,-0.00012646,0.000791108,9E+09,9E+09,9E+09]];
    CONST robtarget Target_121:=[[522.79,368.90,528.38],[0.37908,0.529168,-0.741531,0.162515],[-1,0,0,0],[9E+09,0.000253316,-0.000148191,9E+09,9E+09,9E+09]];

    CONST robtarget Target_130:=[[522.37,372.55,530.47],[0.139876,0.939377,-0.303182,-0.0780124],[-1,0,0,0],[9E+09,8.45268E-05,0.00014843,9E+09,9E+09,9E+09]];
    CONST robtarget Target_140:=[[484.65,371.79,529.97],[0.179424,0.932369,-0.299508,-0.0937538],[-1,0,0,0],[9E+09,8.45268E-05,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget Target_150:=[[480.08,369.14,529.95],[0.105208,0.974442,-0.0393121,0.194549],[-1,0,-1,0],[9E+09,1.32134E-07,0.00014843,9E+09,9E+09,9E+09]];
    CONST robtarget Target_160:=[[479.69,326.87,530.14],[0.0496591,0.978844,-0.0282716,0.196468],[-1,0,-1,0],[9E+09,-0.00012646,1.19719E-07,9E+09,9E+09,9E+09]];
    CONST robtarget Target_170:=[[485.24,327.24,526.24],[0.208373,-0.911993,-0.295018,-0.194457],[-1,0,-1,0],[9E+09,0.000253316,0.00014843,9E+09,9E+09,9E+09]];
    CONST robtarget Target_180:=[[522.24,326.96,525.85],[0.20837,-0.911996,-0.295011,-0.194456],[-1,0,-1,0],[9E+09,0.000337711,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget Target_190:=[[527.38,325.10,528.75],[0.385874,-0.379775,-0.835431,-0.0944841],[-1,0,-2,0],[9E+09,1.32134E-07,-9.87538E-05,9E+09,9E+09,9E+09]];

    TASK PERS welddata weld1:=[6.13833,7.00193,[1,0,40,33.8667,0,0,0,0,0],[8,0,40,99.9998,0,0,0,0,0]];
    TASK PERS welddata weld2:=[7.00193,7.00193,[7,0,40,84.6667,0,0,0,0,0],[8,0,40,99.9998,0,0,0,0,0]];
    TASK PERS seamdata seam1:=[0.2,0.2,[1,0,40,33.8667,0,0,0,0,0],0,0,0,0,0,[0,0,0,0,0,0,0,0,0],0,0,[0,0,0,0,0,0,0,0,0],0,0,[0,0,0,0,0,0,0,0,0],0.2];
    CONST robtarget p10:=[[571.47,-247.92,994.12],[0.00181558,-0.988465,-0.0238536,0.149547],[0,-1,0,0],[9E+09,8.45268E-05,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget p20:=[[535.21,-419.45,519.59],[0.0325654,-0.975032,-0.0166022,0.219035],[0,-1,0,0],[9E+09,-0.000295249,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget p30:=[[534.30,-381.31,520.92],[0.0323924,-0.975007,-0.01664,0.21917],[0,-1,0,0],[9E+09,-0.000295249,0.000395614,9E+09,9E+09,9E+09]];
    CONST robtarget p40:=[[586.23,-429.46,631.93],[0.0325691,-0.975031,-0.0166276,0.219037],[0,-1,0,0],[9E+09,-0.000295249,1.19719E-07,9E+09,9E+09,9E+09]];
    CONST robtarget p50:=[[533.53,-378.04,521.21],[0.19479,0.980742,0.0118575,-0.00782759],[0,-1,0,0],[9E+09,-0.000210855,0.00014843,9E+09,9E+09,9E+09]];
    CONST robtarget p60:=[[492.94,-378.95,522.06],[0.194792,0.980741,0.0118641,-0.00782545],[0,-1,0,0],[9E+09,-0.000295249,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget p70:=[[489.25,-380.60,523.26],[0.0235953,-0.976393,-0.00589898,-0.214626],[0,-1,0,0],[9E+09,-0.000210855,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget p80:=[[490.84,-418.52,521.96],[0.0236001,-0.976393,-0.00590374,-0.214627],[0,-1,0,0],[9E+09,-0.000210855,0.00014843,9E+09,9E+09,9E+09]];
    CONST robtarget p90:=[[493.43,-424.28,520.78],[0.207791,-0.977903,-0.0140051,-0.0182449],[0,-1,0,0],[9E+09,-0.00012646,0.00029674,9E+09,9E+09,9E+09]];
    CONST robtarget p100:=[[532.95,-423.63,522.37],[0.207792,-0.977903,-0.0140077,-0.0182438],[0,-1,0,0],[9E+09,-0.000295249,0.000247303,9E+09,9E+09,9E+09]];


    PROC rTuboSuperior1()

        ActUnit STN1;
        MoveJ Target_100,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveJ Reltool(Target_110,0,0,-20), v1000, fine, tWeldGun1\WObj:=WobjSTN1;
        !INICIO DA SOLDA
        !1°
        MoveL Target_110, v1000, fine, tWeldGun1\WObj:=WobjSTN1;
        !MoveL RelTool(Target_120,0,0,-15),v1000,fine,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_110, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd Target_120, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        
        MoveL RelTool(Target_121,0,0,-15),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !2°
        MoveL Target_130,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !MoveL RelTool(Target_140,0,0,-15),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_130, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd Target_140, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;

        !3°         
        MoveL RelTool(Target_140,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveL RelTool(Target_150,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_150,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !MoveL RelTool(Target_160,0,0,-15),v1000,z100,tWeldGun1\WObj:=WobjSTN1;  
        ArcLStart Target_150, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd Target_160, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        !4°
        MoveL RelTool(Target_160,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveL RelTool(Target_170,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;  
        ArcLStart Target_170, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd Target_180, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_190,v1000,fine,tWeldGun1\WObj:=WobjSTN1;
        !FIM DA SOLDA
        MoveJ Target_100,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
    ENDPROC
    PROC rTuboSuperior2()
        ActUnit STN1;
        MoveJ p10, v1000, z100, tWeldGun1\WObj:=WobjSTN1;
        MoveJ Reltool(p40,0,0,-20), v1000, z5, tWeldGun1\WObj:=WobjSTN1;
        !INICIO DA SOLDA
        !1°
        !MoveL p40, v1000, fine, tWeldGun1\WObj:=WobjSTN1;
        !MoveL RelTool(Target_120,0,0,-15),v1000,fine,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart p20, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd p30, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        
        MoveL RelTool(p30,0,0,-50),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !2°
        !MoveL Target_130,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveJ RelTool(p50,0,0,-55),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart p50, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd p60, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;

        !3°         
        MoveL RelTool(p60,0,0,-50),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !MoveL RelTool(Target_150,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_150,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveJ RelTool(p70,0,0,-50),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart p70, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd p80, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        !4°
        MoveL RelTool(p80,0,0,-50),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveJ RelTool(p90,0,0,-50),v1000,z100,tWeldGun1\WObj:=WobjSTN1;  
        ArcLStart p90, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd p100, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        !MoveL Target_190,v1000,fine,tWeldGun1\WObj:=WobjSTN1;
        MoveL RelTool(p100,0,0,-50),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !FIM DA SOLDA
        MoveJ p10, v1000, z100, tWeldGun1\WObj:=WobjSTN1;
    ENDPROC

ENDMODULE