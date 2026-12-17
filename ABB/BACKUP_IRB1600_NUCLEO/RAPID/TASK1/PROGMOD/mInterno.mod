MODULE mInterno
    CONST robtarget Target_600:=[[793.544138752,-19.356914295,510.305672598],[0.576760557,-0.778433257,0.178132584,-0.17221413],[0,-1,-1,0],[9E9,-45,0,9E9,9E9,9E9]];
    CONST robtarget Target_610:=[[439.98,252.34,120.36],[0.358743,-0.80561,-0.126664,-0.454149],[0,-1,-1,0],[9E+09,-29.8485,0.330435,9E+09,9E+09,9E+09]];
    CONST robtarget Target_620:=[[475.27,337.02,32.50],[0.315089,-0.838132,-0.11742,-0.429494],[0,-1,-1,0],[9E+09,-29.8431,0.328705,9E+09,9E+09,9E+09]];
    CONST robtarget Target_621:=[[475.25,337.00,1.41],[0.315082,-0.838129,-0.117449,-0.429498],[0,-1,-1,0],[9E+09,-29.8413,0.328408,9E+09,9E+09,9E+09]];
    CONST robtarget Target_620_1:=[[478.04,329.93,34.36],[0.184689,-0.874018,-0.0468877,-0.446972],[0,0,-1,0],[9E+09,-29.8435,0.329199,9E+09,9E+09,9E+09]];
    CONST robtarget Target_621_1:=[[478.02,329.91,-4.39],[0.184686,-0.874019,-0.0469041,-0.44697],[0,0,-1,0],[9E+09,-29.8424,0.328705,9E+09,9E+09,9E+09]];
    CONST robtarget Target_631:=[[488.55,324.35,37.20],[0.385024,-0.845589,0.0930683,-0.357876],[0,-1,-1,0],[9E+09,-44.9968,0.000642797,9E+09,9E+09,9E+09]];
    CONST robtarget Target_632:=[[513.72,324.95,38.13],[0.385027,-0.845587,0.0930528,-0.357879],[0,-1,-1,0],[9E+09,-44.9962,0.000642797,9E+09,9E+09,9E+09]];
    CONST robtarget Target_642:=[[365.89024797,-137.888198373,425.416054305],[0.18926976,0.971491721,0.058326397,-0.130302821],[-1,1,-1,0],[9E9,-45,0,9E9,9E9,9E9]];
    CONST robtarget Target_652:=[[483.86,-388.04,33.24],[0.295373,0.883009,0.186194,0.313658],[0,0,-1,0],[9E+09,-44.9973,0.000494487,9E+09,9E+09,9E+09]];
    CONST robtarget Target_653:=[[484.70,-416.74,33.24],[0.295378,0.883007,0.186184,0.313666],[0,0,-1,0],[9E+09,-44.9957,0.000543924,9E+09,9E+09,9E+09]];
    CONST robtarget Target_663:=[[519.78,-371.01,32.94],[0.330714,0.888949,-0.012585,-0.316606],[0,2,-2,0],[9E+09,-44.9949,0.000543924,9E+09,9E+09,9E+09]];
    CONST robtarget Target_664:=[[494.61,-370.72,32.94],[0.330722,0.888947,-0.0125919,-0.316603],[0,2,-2,0],[9E+09,-44.9941,0.000642797,9E+09,9E+09,9E+09]];
    CONST robtarget Target_674:=[[484.05,-381.70,29.76],[0.31604,0.897749,0.106525,0.287781],[0,0,-1,0],[9E+09,-44.9984,0.000642797,9E+09,9E+09,9E+09]];
    CONST robtarget Target_675:=[[484.03,-381.68,0.88],[0.316052,0.897753,0.106512,0.287761],[0,0,-1,0],[9E+09,-44.9976,0.000889981,9E+09,9E+09,9E+09]];
    CONST robtarget Target_674_1:=[[484.94,-373.71,31.87],[0.177598,0.831094,0.0659261,0.522873],[0,0,-1,0],[9E+09,-44.9963,0.00143379,9E+09,9E+09,9E+09]];
    CONST robtarget Target_675_1:=[[484.94,-373.72,-0.44],[0.177603,0.831094,0.0659284,0.52287],[0,0,-1,0],[9E+09,-44.9957,0.00143379,9E+09,9E+09,9E+09]];

    CONST robtarget Target_676:=[[484.244083112,-376.130244783,32.036398518],[0.316022221,0.897748982,0.106551912,0.287790568],[0,0,-1,0],[9E9,-45,0,9E9,9E9,9E9]];
    CONST robtarget Target_677:=[[484.048672609,-376.193953831,-3.963318438],[0.316022221,0.897748982,0.106551912,0.287790568],[0,0,-1,0],[9E9,-45,0,9E9,9E9,9E9]];
    CONST robtarget Target_620_11:=[[478.63,326.00,33.57],[0.122994,-0.883894,-0.0170962,-0.4509],[-1,0,-1,0],[9E+09,-29.8449,0.329447,9E+09,9E+09,9E+09]];

    PROC rInterno1()
        ActUnit STN1;
        MoveJ Target_600,v100,fine,tWeldGun1\WObj:=WobjSTN1;

        !1°
        MoveL Target_610,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_620,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_620,v100,fine,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_621,v100,fine,tWeldGun1\WObj:=WobjSTN1;

        ArcLStart Target_620,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;!Start ArcL
        ArcLEnd Target_621,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;
        
        !2°
        MoveL Target_610,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_631,v100,fine,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_632,v100,fine,tWeldGun1\WObj:=WobjSTN1;

        ArcLStart Target_631,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;!Start ArcL
        ArcLEnd Target_632,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;
        
        !2° Topo
        MoveL Target_610,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_620_1,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        !MoveL Target_620_1,v100,fine,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_621_1,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        ArcLStart Target_620_1,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;!Start ArcL
        ArcLEnd Target_621_1,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_610,v100,fine,tWeldGun1\WObj:=WobjSTN1;
       

        !3°
        MoveL Target_600,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_642,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_652,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_653,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        ArcLStart Target_652,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;
        ArcLEnd Target_653,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;

        !4°
        MoveL Target_642,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_663,v100,fine,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_664,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        ArcLStart Target_663,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;!Start ArcL
        ArcLEnd Target_664,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;

        !5°
        MoveL Target_642,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        MoveL Target_674,v100,fine,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_675,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        ArcLStart Target_674,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;!Start ArcL
        ArcLEnd Target_675,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;

        !5Topo°
        MoveL Target_642,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_674_1,v100,fine,tWeldGun1\WObj:=WobjSTN1;!Start MoveL
        !MoveL Target_675_1,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        
        ArcLStart Target_674_1,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;!Start ArcL
        ArcLEnd Target_675_1,v100,seam1,weld1,fine,tWeldGun1\WObj:=WobjSTN1;

        !6°
        !MoveL Target_642,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_676,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        !MoveL Target_677,v100,fine,tWeldGun1\WObj:=WobjSTN1;

        !7°
        MoveL Target_642,v100,fine,tWeldGun1\WObj:=WobjSTN1;
        MoveL Target_600,v100,fine,tWeldGun1\WObj:=WobjSTN1;
    ENDPROC
ENDMODULE