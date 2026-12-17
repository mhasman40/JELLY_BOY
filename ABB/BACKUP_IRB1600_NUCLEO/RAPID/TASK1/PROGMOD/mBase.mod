MODULE mBase
	CONST robtarget Target_270:=[[498.043195008,515.772723399,667.009014652],[0.2796252,0.924981967,-0.255992143,0.026194115],[-1,0,-1,0],[9E9,-20.000007956,0,9E9,9E9,9E9]];
	CONST robtarget Target_400:=[[559.92,87.08,832.16],[0.303118,0.186991,-0.92892,-0.101301],[-1,0,-1,0],[9E+09,-89.9972,0.000791108,9E+09,9E+09,9E+09]];
	CONST robtarget Target_410:=[[528.155040716,302.728429991,952.215173675],[0.313592726,0.25758591,-0.913906117,-0.009203801],[0,0,-1,0],[9E9,-89.999982014,0,9E9,9E9,9E9]];
	CONST robtarget Target_420:=[[783.503999154,480.942052447,954.737827806],[0.313593835,0.257585804,-0.913905769,-0.009203565],[0,0,0,0],[9E9,-89.999982014,0,9E9,9E9,9E9]];
	CONST robtarget Target_430:=[[482.77,-397.76,-69.96],[0.666363,-0.652464,0.18429,-0.310303],[0,0,0,0],[9E+09,-89.9972,0.000642797,9E+09,9E+09,9E+09]];
	CONST robtarget Target_440:=[[483.73,-414.64,-72.55],[0.508454,-0.8053,0.200553,-0.229661],[0,0,0,0],[9E+09,-89.998,0.00029674,9E+09,9E+09,9E+09]];
	CONST robtarget Target_450:=[[488.05,-420.78,-71.57],[0.522282,-0.798227,-0.253905,-0.159959],[0,0,-1,0],[9E+09,-89.999,0.00014843,9E+09,9E+09,9E+09]];
	CONST robtarget Target_460:=[[527.340440222,-425.752767847,-67.111554354],[0.458689674,-0.698455974,-0.462378249,-0.296596343],[0,0,-1,0],[9E9,-89.999982014,0,9E9,9E9,9E9]];
	CONST robtarget Target_470:=[[527.70,-419.51,-72.25],[0.458687,-0.698463,-0.46238,-0.296583],[0,0,-1,0],[9E+09,-89.999,9.89932E-05,9E+09,9E+09,9E+09]];
	CONST robtarget Target_480:=[[529.25,-371.14,-72.05],[0.64664,-0.344874,-0.680086,0.0200462],[0,1,-2,0],[9E+09,-89.9987,0.000247303,9E+09,9E+09,9E+09]];
	CONST robtarget Target_490:=[[533.00,-413.28,-72.10],[0.606957,-0.448553,-0.65605,-0.00139842],[0,1,-2,0],[9E+09,-89.9958,0.000692234,9E+09,9E+09,9E+09]];
	CONST robtarget Target_500:=[[573.88,97.56,841.66],[0.305251,0.190813,-0.927946,-0.0965859],[-1,0,-1,0],[9E+09,-89.9963,0.00103829,9E+09,9E+09,9E+09]];
	CONST robtarget Target_510:=[[573.88,97.56,841.66],[0.30525,0.190811,-0.927946,-0.0965848],[-1,0,-1,0],[9E+09,-89.9963,0.000939418,9E+09,9E+09,9E+09]];
	PROC rBase1()
	    ActUnit STN1;
	    MoveJ Target_400, v1000, z100, tWeldGun1\WObj:=wobj0;
	    MoveJ Target_420, v100, z100, tWeldGun1\WObj:=wobj0;
	    MoveL Reltool(Target_440,0,0,-10),v100,z100,tWeldGun1\WObj:=WobjSTN1;
	    MoveL Target_440, v100, fine, tWeldGun1\WObj:=WobjSTN1;
        !1°
	    !MoveL Target_430,v1000,z100,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
	    ArcLStart Target_440, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start ArcL
	    ArcLEnd Target_430, v100, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
	    MoveL RelTool(Target_450,0,0,-20),v1000,z100,tWeldGun1\WObj:=WobjSTN1;
        !2°
	    !MoveL Target_450,v1000,z100,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
	    !MoveL Target_470,v1000,z100,tWeldGun1\WObj:=WobjSTN1;
	    ArcLStart Target_450, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start ArcL
	    ArcLEnd Target_470, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
	    MoveL RelTool(Target_490,0,0,-20), v1000, z100, tWeldGun1\WObj:=WobjSTN1;
        
        !3°
	    !MoveL Target_490, v1000, z100, tWeldGun1\WObj:=WobjSTN1;!Start MoveL
	    !MoveL Target_480, v1000, fine, tWeldGun1\WObj:=WobjSTN1;
	    ArcLStart Target_490, v1000, seam1, weld1, fine, tWeldGun1\WObj:=WobjSTN1;!Start ArcL
	    ArcLEnd Target_480, v1000,seam1,weld1, fine, tWeldGun1\WObj:=WobjSTN1;
        
	    MoveJ Target_400,v1000,z100,tWeldGun1\WObj:=wobj0;
	ENDPROC
ENDMODULE