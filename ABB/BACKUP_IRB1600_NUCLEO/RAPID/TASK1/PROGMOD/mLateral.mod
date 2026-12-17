MODULE mLateral
    CONST robtarget Target_200:=[[725.358014187,-43.051365304,997.848915311],[0.064377721,-0.886043325,0.436433589,0.142507745],[-1,0,-1,0],[9E9,-89.999982014,0,9E9,9E9,9E9]];
    CONST robtarget Target_210:=[[426.72,282.57,435.19],[0.653648,-0.656318,0.26799,-0.264901],[0,-1,0,0],[9E+09,-64.9966,0.00143379,9E+09,9E+09,9E+09]];
    CONST robtarget Target_214:=[[475.55,333.82,439.04],[0.735222,-0.518957,0.271492,-0.341209],[0,-1,0,0],[9E+09,-64.9969,0.000939418,9E+09,9E+09,9E+09]];

    CONST robtarget Target_220:=[[475.54,334.01,470.40],[0.735221,-0.51896,0.271479,-0.341217],[0,-1,0,0],[9E+09,-64.9961,0.00128548,9E+09,9E+09,9E+09]];
    CONST robtarget Target_230:=[[475.57,341.24,477.82],[0.223894,-0.864799,-0.0862619,-0.441082],[-1,0,-1,0],[9E+09,-44.997,0.00148322,9E+09,9E+09,9E+09]];
    CONST robtarget Target_240:=[[475.55,370.26,477.81],[0.223896,-0.864795,-0.0862653,-0.441088],[-1,0,-1,0],[9E+09,-44.9965,0.00168097,9E+09,9E+09,9E+09]];
    CONST robtarget Target_250:=[[478.63,377.01,472.16],[0.347836,0.871548,-0.149811,0.311401],[-1,0,-1,0],[9E+09,-19.9969,-5.00053,9E+09,9E+09,9E+09]];
    CONST robtarget Target_260:=[[478.64,377.05,447.90],[0.347852,0.871542,-0.149825,0.311392],[-1,0,-1,0],[9E+09,-19.9958,-5.00043,9E+09,9E+09,9E+09]];

    CONST robtarget Target_300:=[[723.107096616,89.417812422,568.720783127],[0.064380526,-0.886043973,0.436432442,0.142505965],[-1,0,-1,0],[9E9,-89.999982014,0,9E9,9E9,9E9]];
    CONST robtarget Target_301:=[[406.29,-86.01,120.69],[0.205026,-0.800169,-0.214426,-0.521262],[0,0,-1,0],[9E+09,-17.0675,0.00014843,9E+09,9E+09,9E+09]];

    CONST robtarget Target_310:=[[479.30,-43.59,5.80],[0.271038,-0.612203,-0.171385,-0.722754],[0,-1,-1,0],[9E+09,-13.2798,0.000395614,9E+09,9E+09,9E+09]];
    CONST robtarget Target_211:=[[469.72,365.83,421.02],[0.846251,-0.394942,0.162671,-0.318461],[0,-2,0,0],[9E+09,-64.9929,0.00222477,9E+09,9E+09,9E+09]];
    CONST robtarget Target_212:=[[478.65,364.58,436.23],[0.813612,-0.387549,0.251876,-0.352703],[0,-1,0,0],[9E+09,-64.9877,0.00326294,9E+09,9E+09,9E+09]];
    CONST robtarget Target_313:=[[478.65,340.79,436.21],[0.813606,-0.387556,0.251871,-0.352713],[0,-1,0,0],[9E+09,-64.9869,0.00316407,9E+09,9E+09,9E+09]];

    CONST robtarget Target_320:=[[479.30,-43.61,28.11],[0.271043,-0.612195,-0.171407,-0.722754],[0,-1,-1,0],[9E+09,-13.279,0.00029674,9E+09,9E+09,9E+09]];
    CONST robtarget Target_330:=[[480.02,-44.15,33.48],[0.209777,-0.913227,-0.0837635,-0.339108],[0,0,-1,0],[9E+09,-44.9994,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget Target_340:=[[479.561810415,-8.157643203,33.414372413],[0.001656582,-0.924896108,-0.006212691,-0.380165552],[0,0,-1,0],[9E9,-44.999991007,0,9E9,9E9,9E9]];
    CONST robtarget Target_350:=[[479.24,0.14,23.23],[0.213932,0.889779,-0.0725036,0.396573],[0,0,-1,0],[9E+09,-19.9979,-9.87538E-05,9E+09,9E+09,9E+09]];
    CONST robtarget Target_360:=[[479.23,0.15,3.66],[0.213951,0.889777,-0.0725128,0.396564],[0,0,-1,0],[9E+09,-19.9975,-0.000148191,9E+09,9E+09,9E+09]];
    CONST robtarget Target_390:=[[480.02,-44.16,33.48],[0.00316714,-0.96177,-0.00646995,-0.273764],[0,0,-1,0],[9E+09,-44.9996,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget Target_332:=[[483.08,-6.12,33.49],[0.00137989,-0.999845,-0.0070539,-0.0160972],[0,1,-2,0],[9E+09,-44.9984,0.000395614,9E+09,9E+09,9E+09]];
    CONST robtarget Target_331:=[[482.54,-34.04,33.47],[0.00137336,-0.999844,-0.0070664,-0.0161119],[0,1,-1,0],[9E+09,-44.9975,0.000247303,9E+09,9E+09,9E+09]];
    CONST robtarget Target_361:=[[424.59,10.34,52.21],[0.229569,0.815875,0.0211253,0.530283],[0,0,-1,0],[9E+09,-19.9973,0.000494487,9E+09,9E+09,9E+09]];
    CONST robtarget Target_520:=[[485.00,-140.26,389.55],[0.23641,0.903813,0.0494103,0.353258],[0,0,-1,0],[9E+09,-19.9971,0.000543924,9E+09,9E+09,9E+09]];
    CONST robtarget Target_362:=[[485.00,-140.26,389.55],[0.236409,0.903812,0.0494098,0.35326],[0,0,-1,0],[9E+09,-19.9974,0.000642797,9E+09,9E+09,9E+09]];

    PROC rLateral1()
        ActUnit STN1;
        MoveJ Target_200,v100,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_210,v100,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_211,v100,z100,tWeldGun1\WObj:=WobjSTN1;
        !1°
        MoveL Target_212, v100, fine, tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_212,v100,z100,tWeldGun1\WObj:=WobjSTN1;!Start
        !MoveL Target_313,v100,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_212, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start
        ArcLEnd Target_313, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        MoveL RelTool(Target_214,0,0,-20),v100,z100,tWeldGun1\WObj:=WobjSTN1;
        !2°
        MoveL Target_214, v100, fine, tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_214,v100,z100,tWeldGun1\WObj:=WobjSTN1;!Start
        !MoveL Target_220,v100,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_214, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start
        ArcLEnd Target_220, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        MoveL RelTool(Target_220,0,0,-20),v100,z100,tWeldGun1\WObj:=WobjSTN1;

        
        MoveL RelTool(Target_230,0,0,-20),v100,z100,tWeldGun1\WObj:=WobjSTN1;
        !3°
        MoveL Target_230, v100, fine, tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_230,v100,z100,tWeldGun1\WObj:=WobjSTN1;!Start
        !MoveL Target_240,v100,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_230, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start
        ArcLEnd Target_240, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;

        
        MoveL RelTool(Target_250,0,0,-20), v100, fine, tWeldGun1\WObj:=WobjSTN1;
        !4°
        MoveL Target_250,v100,z100,tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_250,v100,z100,tWeldGun1\WObj:=WobjSTN1;!Start
        !MoveL Target_260, v100, fine, tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_250, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start
        ArcLEnd Target_260, v100,seam1,weld1, fine, tWeldGun1\WObj:=WobjSTN1;

        
        MoveL Target_270,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        !Saída
        MoveL Target_200,v500,z100,tWeldGun1\WObj:=WobjSTN1;
    ENDPROC

    PROC rLateral3()
        ActUnit STN1;
        MoveJ Target_300,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_301,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        
        !1°
        MoveL RelTool(Target_310,0,0,-15), v1000, fine, tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_310, v100, fine, tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_310,v100,z100,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_320,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_310, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start
        ArcLEnd Target_320, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        MoveL RelTool(Target_330,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !2°
        MoveL Target_331,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_331,v1000,z100,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_332,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_331, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start Arc
        ArcLEnd Target_332, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        !3°
        MoveL Reltool(Target_350,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_350,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_350,v1000,z100,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_360,v1000,fine,tWeldGun1\WObj:=WobjSTN1;
        ArcLStart Target_350, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start ArcL
        ArcLEnd Target_360, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_361,v1000,fine,tWeldGun1\WObj:=WobjSTN1;
        MoveJ Target_362,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        
        !4°
        MoveJ Target_300,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
    ENDPROC
ENDMODULE