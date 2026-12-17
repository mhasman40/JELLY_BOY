MODULE MainModule
  
  !                                                                        
 !==================================================================================
 ! RobTarget                                                                  
 !==================================================================================

  !Ponto de Home Position

  PERS robtarget pHomePosition:=[[43.50,510.73,744.36],[0.772474,0.0292665,-0.0228224,0.633961],[0,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];

  !Pontos da Operacao Transferencia

  PERS robtarget pHomeTransferenc:=[[-459.46,-172.43,155.47],[0.991754,0.0361904,-0.0255193,0.120254],[0,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pTransferencia:=[[87.9,5.01,46.42],[0.999889,-0.00159847,-0.0145536,0.00254452],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo AIX9
  PERS robtarget pTransfereDianEs:=[[15.83,6.04,45.18],[0.999974,-0.00278582,-0.00612923,-0.00232379],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pTransfereDianDi:=[[15.50,6.51,46.15],[0.999952,0.00273342,-0.00845893,-0.00392524],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pTransfereTrasEs:=[[87.15,5.09,44.66],[0.999978,-0.0023674,-0.005924,0.00172788],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pTransfereTrasDi:=[[87.90,5.01,46.42],[0.999889,-0.00159847,-0.0145536,0.00254452],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo F3
  PERS robtarget pTransfereDianEs_F3:=[[157.34,6.43,238.37],[0.999958,-0.000649513,-0.00273175,-0.00865055],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pTransfereDianDi_F3:=[[157.34,6.43,238.37],[0.999958,-0.000647384,-0.0027295,-0.00865118],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pTransfereTrasEs_F3:=[[15.37,6.07,46.23],[0.999997,0.00182222,0.000925807,0.00037112],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pTransfereTrasDi_F3:=[[15.37,6.07,46.23],[0.999997,0.00181999,0.00092589,0.000369065],[1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];

  !Pontos da Operacao Roldana
 
  PERS robtarget pHomeRoldana:=[[-43.39,-233.05,531.02],[0.0178758,0.735493,0.677192,-0.0118557],[1,0,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldana:=[[-20.8,82.55,82.2],[0.0118483,0.376191,0.926242,-0.0203812],[0,-1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo AIX9
  PERS robtarget pRoldanDiantEsq1:=[[24.83,150.18,89.75],[0.0208632,-0.602958,-0.794968,0.0635008],[0,-1,-2,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanDiantEsq2:=[[105.52,-202.22,92.11],[0.0232522,0.99334,-0.11107,-0.0199722],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanDiantDir1:=[[100.04,-81.47,93.32],[0.0272076,0.977785,-0.205485,-0.0311781],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanDiantDir2:=[[-72.10,62.28,88.63],[0.0294041,0.536002,0.840444,-0.0740961],[0,-1,-2,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasEsq1:=[[120.59,227.94,78.04],[0.0188837,0.819144,0.57202,-0.0379365],[0,0,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasEsq2:=[[175.81,-144.77,106.68],[0.0340008,0.989695,-0.133846,-0.0378585],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasDir1:=[[190.24,-19.77,104.26],[0.0592059,0.994093,-0.0857758,-0.030283],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasDir2:=[[-20.80,82.55,82.20],[0.0118483,0.376191,0.926242,-0.0203812],[0,-1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo F3
  PERS robtarget pRoldanDiantEsq1_F3:=[[20.39,55.02,100.48],[0.0555442,-0.460043,-0.883099,0.073561],[0,-1,-2,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanDiantEsq2_F3:=[[95.47,-93.29,92.61],[0.0155379,0.988876,-0.143885,-0.0343472],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanDiantDir1_F3:=[[28.90,-101.42,106.08],[0.0313611,0.968082,-0.248617,0.00473685],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanDiantDir2_F3:=[[33.36,94.87,93.59],[0.0487114,-0.536791,-0.841589,0.0347975],[0,-1,-2,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasEsq1_F3:=[[95.36,-123.04,81.76],[0.0187023,0.982608,-0.180858,-0.037714],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasEsq2_F3:=[[76.06,204.86,88.31],[0.00601792,-0.817228,-0.574223,0.0486953],[0,0,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasDir1_F3:=[[1.77,236.12,83.08],[0.0288218,-0.803757,-0.592562,0.0448718],[0,0,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRoldanTrasDir2_F3:=[[132.52,-47.48,94.07],[0.0285869,0.991574,-0.125746,-0.0123278],[0,1,-3,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];

  !Pontos da Operacao Farafusadeira
 
  PERS robtarget pHomeParafuso:=[[-65.26,-3.63,378.33],[0.945885,0.0147516,0.00936986,0.324028],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafuso:=[[26.79,27.44,126.35],[0.903778,-0.0364801,-0.0373339,-0.424808],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Ponto Modelo AIX9
  PERS robtarget pParafDiantEsq1:=[[15.41,18.90,-17.08],[0.967508,0.0726048,0.149101,0.190853],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq2:=[[27.25,28.48,143.75],[0.905989,-0.0106955,-0.0227124,-0.422555],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq3:=[[15.74,22.00,-17.60],[0.968912,-0.213794,-0.0919517,-0.0839338],[-1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]]; 
  PERS robtarget pParafDiantDir1:=[[51.54,-92.88,156.30],[0.855182,-0.00934637,0.03146,-0.517287],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantDir2:=[[29.94,23.00,144.49],[0.902471,-0.0128215,-0.0363482,-0.429022],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantDir3:=[[25.31,27.03,135.43],[0.442898,-0.566161,0.491502,-0.491659],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq1:=[[15.90,19.61,-16.60],[0.855598,0.00219915,0.0193127,-0.517274],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq2:=[[16.49,21.19,-22.19],[0.943963,0.0193373,0.0452022,-0.326368],[0,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasDir1:=[[24.84,20.84,142.70],[0.963385,-0.0102523,-0.00342261,-0.267902],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasDir2:=[[26.79,27.44,126.35],[0.903778,-0.0364801,-0.0373339,-0.424808],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq1_3:=[[18.45,19.53,-17.65],[0.967606,0.0169895,0.153256,0.199906],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq3_1:=[[23.38,26.66,130.58],[0.960168,-0.230119,-0.0731676,-0.140602],[-1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq1_2:=[[22.53,24.50,136.19],[0.867146,-0.00885388,0.0322822,-0.496927],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq2_1:=[[24.33,26.24,140.83],[0.967379,0.0218156,0.0225225,-0.251385],[-1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Ponto Modelo F3
  PERS robtarget pParafDiantEsq1_F3:=[[15.41,18.90,-17.08],[0.967508,0.0726048,0.149101,0.190853],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq2_F3:=[[-112.74,-81.80,112.15],[0.179637,0.0584643,-0.0497879,0.980731],[0,1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq3_F3:=[[15.74,22.00,-17.60],[0.968912,-0.213794,-0.0919517,-0.0839338],[-1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]]; 
  PERS robtarget pParafDiantDir1_F3:=[[-28.85,51.64,133.19],[0.922937,-0.0148104,0.0151077,-0.384368],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantDir2_F3:=[[-213.26,-80.02,113.49],[0.233456,0.0763549,-0.0494887,0.9681],[0,1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantDir3_F3:=[[22.88,26.32,-25.70],[0.427376,-0.577058,0.479913,-0.504021],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq1_F3:=[[15.90,19.61,-16.60],[0.855598,0.00219915,0.0193127,-0.517274],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq2_F3:=[[16.49,21.19,-22.19],[0.943963,0.0193373,0.0452022,-0.326368],[0,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasDir1_F3:=[[-20.86,17.48,143.11],[0.907264,-0.0560422,0.0518468,-0.413571],[0,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasDir2_F3:=[[-1.39,-9.28,138.43],[0.907938,-0.074619,-0.0545381,-0.408787],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq1_3_F3:=[[18.45,19.53,-17.65],[0.967606,0.0169895,0.153256,0.199906],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafDiantEsq3_1_F3:=[[129.25,39.28,135.31],[0.952657,-0.256394,-0.0472641,-0.156433],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq1_2_F3:=[[32.39,-20.91,131.06],[0.770287,-0.069563,-0.0308504,-0.633141],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pParafTrasEsq2_1_F3:=[[13.02,-14.60,157.76],[0.88424,-0.0352107,0.032435,-0.464572],[0,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];

  
  !Pontos de Saida de Pecas Ok
 
  PERS robtarget pHomeSaida:=[[-233.19,184.35,242.54],[0.995097,-0.0118828,-0.0302604,0.0934001],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pSaida:=[[254.05,119.57,70.51],[0.998262,0.00727681,-0.0157865,-0.0563077],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo AIX9
  PERS robtarget pSaidaDianDireit:=[[209.50,120.31,72.51],[0.99893,0.011898,-0.0338184,0.0292231],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pSaidaDianEsquer:=[[194.53,199.50,76.01],[0.998703,0.0120317,-0.0470331,-0.0153485],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pSaidaTrasEsquer:=[[278.62,185.92,82.00],[0.998364,0.031908,-0.0259058,0.0397483],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pSaidaTrasDireit:=[[254.05,119.57,70.51],[0.998262,0.00727681,-0.0157865,-0.0563077],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo F3
  PERS robtarget pSaidaDianDireit_F3:=[[176.39,214.87,71.65],[0.999202,-0.0111993,0.0177798,-0.0339565],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pSaidaDianEsquer_F3:=[[171.85,162.98,78.52],[0.999595,0.0254028,0.00168146,-0.0126559],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pSaidaTrasEsquer_F3:=[[195.35,176.63,89.11],[0.998428,0.0183148,-0.043638,-0.0300151],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pSaidaTrasDireit_F3:=[[225.11,162.42,83.45],[0.999412,0.0200245,-0.0194149,-0.0199508],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];

  !Pontos de Saida de NaoOk  
  
  PERS robtarget pHomeRejeito:=[[-14.13,486.18,867.29],[0.70516,0.0121603,0.0473816,0.707359],[0,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRejeito:=[[-254.3,619.88,134.63],[0.226447,-0.156596,0.0300802,0.960882],[1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo AIX9
  PERS robtarget pRejeitoTrasEsq:=[[-234.42,749.78,112.30],[0.202575,-0.273067,0.222782,0.913655],[1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRejeitoTrasDir:=[[-179.02,853.82,48.39],[0.266548,-0.428052,-0.0847526,0.859384],[1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRejeitoDianEsq:=[[-254.30,619.88,134.63],[0.226447,-0.156596,0.0300802,0.960882],[1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRejeitoDianDit:=[[-175.31,744.19,94.18],[0.186481,-0.248351,0.0860574,0.946647],[0,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !Pontos Modelo F3
  PERS robtarget pRejeitoTrasEsq_F3:=[[-280.00,638.49,128.54],[0.186342,-0.232607,0.176703,0.938054],[1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRejeitoTrasDir_F3:=[[-232.69,735.63,139.67],[0.28314,-0.187011,-0.112023,0.933975],[1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRejeitoDianEsq_F3:=[[-170.91,756.11,100.51],[0.217111,-0.254782,0.0552124,0.940691],[1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRejeitoDianDit_F3:=[[-202.80,708.77,101.65],[0.198294,-0.130153,0.0590695,0.969665],[1,-1,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  
  !Pontos para Retornar a Posição de Home Position
 
  PERS robtarget pHomeRetorno:=[[552.77,49.56,752.11],[0.996973,0.0714131,-0.0214588,0.0219942],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pRetorno1:=[[43.48,510.73,744.37],[0.772463,0.0292716,-0.0228251,0.633973],[0,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]]; 
  
  !Ponto de calibracao do robo
 
  CONST jointtarget pPosCalib:=[[0,0,0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  
  !==================================================================================
  ! Dados de planos cartesianos
  !==================================================================================
  PERS wobjdata wobjLaser:=[FALSE,TRUE,"",[[1205.05,1573.73,815.084],[0.976847,0.00152,0.000211,0.213934]],[[-0.020981,-0.005603,0.013232],[1,-4.2E-05,-3.1E-05,-0.00011]]];
  PERS wobjdata wobjTransfe:=[FALSE,TRUE,"",[[-413.231,919.29,575.484],[0.610304,0.0118599,0.000113136,0.792078]],[[0.00476837,-0.00350177,-0.000953674],[1,-2.88485E-07,-7.85109E-06,2.76491E-05]]];
  PERS wobjdata wobjRoldana:=[FALSE,TRUE,"",[[210.358,774.452,306.086],[0.978766,0.00518655,0.000102946,-0.204916]],[[-0.00294298,0.00113249,0.0013113],[1,-1.35621E-05,6.32592E-07,1.56879E-06]]];
  PERS wobjdata wobjParafusadeir:=[FALSE,TRUE,"",[[773.44,-54.624,368.726],[0.93711,-0.00866886,0.00174964,-0.348921]],[[-0.002563,-0.000357628,-0.00038743],[1,7.53675E-06,-1.54901E-05,-2.18428E-05]]];
  PERS wobjdata wobjSaida:=[FALSE,TRUE,"",[[425.526,-625.509,526.704],[0.763452,0.0419719,0.0321708,-0.643696]],[[0.000715256,2.98023E-05,-0.000119209],[1,2.21443E-06,-1.47375E-06,-4.40852E-08]]];
  PERS wobjdata wobjRejeito:=[FALSE,TRUE,"",[[-380.096,664.554,265.918],[4.38168E-06,-2.98748E-06,-3.81385E-06,-1]],[[-0.000625849,0.00143051,0.00104308],[1,-7.77773E-06,4.6804E-06,-4.1825E-06]]];
  
  !==================================================================================
  ! Dados da Ferramenta  
  !==================================================================================
  PERS tooldata ToolGarra:=[TRUE,[[40.0126,53.1218,175.985],[0.699922,0.00752711,-0.714024,0.0148898]],[2,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata ToolGarraAI9X:=[TRUE,[[40.0126,53.1218,175.985],[0.699922,0.00752711,-0.714024,0.0148898]],[2,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata ToolGarraF3_Diant:=[TRUE,[[35.081,55.9299,136.059],[0.699922,0.00752711,-0.714024,0.0148898]],[2,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata ToolGarraF3_Trase:=[TRUE,[[40.0126,53.1218,175.985],[0.699922,0.00752711,-0.714024,0.0148898]],[2,[20,0,80],[1,0,0,0],0,0,0]];

  !Ferramentas Modoleo AIX9
  PERS tooldata tool_DiantEsq01:=[TRUE,[[51.833,133.921,147.12],[0.773133,0.177252,-0.598746,-0.111132]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantEsq02:=[TRUE,[[66.512,58.5671,245.329],[0.408843,0.561581,-0.412109,-0.58961]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantEsq03:=[TRUE,[[50.6081,-270.701,162.217],[0.551308,0.363901,-0.338979,-0.669872]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantDir01:=[TRUE,[[52.01,-133.991,148.838],[0.33814,0.635828,-0.293916,-0.628488]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantDir02:=[TRUE,[[65.332,-65.3405,244.396],[0.364704,0.566692,-0.387578,-0.628995]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantDir03:=[TRUE,[[55.7773,270.015,160.158],[0.541381,0.241132,0.381413,-0.709427]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasDir01:=[TRUE,[[51.2646,-168.058,124.225],[0.392717,0.621956,-0.275442,-0.618931]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasDir02:=[TRUE,[[54.5864,278.42,89.0513],[0.429625,0.453387,-0.516396,-0.585832]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasEsq01:=[TRUE,[[53.4289,166.223,125.991],[0.355219,0.55878,-0.392175,-0.638579]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasEsq02:=[TRUE,[[51.0544,-280.46,86.0669],[0.323045,0.668064,-0.222379,-0.632361]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  !Ferramentas Modelo F3
  PERS tooldata tool_DiantEsq01_F3:=[TRUE,[[51.833,133.921,147.12],[0.773133,0.177252,-0.598746,-0.111132]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantEsq02_F3:=[TRUE,[[66.512,58.5671,245.329],[0.408843,0.561581,-0.412109,-0.58961]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantEsq03_F3:=[TRUE,[[50.6081,-270.701,162.217],[0.551308,0.363901,-0.338979,-0.669872]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantDir01_F3:=[TRUE,[[52.01,-133.991,148.838],[0.33814,0.635828,-0.293916,-0.628488]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantDir02_F3:=[TRUE,[[65.332,-65.3405,244.396],[0.364704,0.566692,-0.387578,-0.628995]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_DiantDir03_F3:=[TRUE,[[55.7773,270.015,160.158],[0.541381,0.241132,0.381413,-0.709427]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasDir01_F3:=[TRUE,[[51.2646,-168.058,124.225],[0.392717,0.621956,-0.275442,-0.618931]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasDir02_F3:=[TRUE,[[54.5864,278.42,89.0513],[0.429625,0.453387,-0.516396,-0.585832]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasEsq01_F3:=[TRUE,[[53.4289,166.223,125.991],[0.355219,0.55878,-0.392175,-0.638579]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];
  PERS tooldata tool_TrasEsq02_F3:=[TRUE,[[51.0544,-280.46,86.0669],[0.323045,0.668064,-0.222379,-0.632361]],[3.8,[20,0,80],[1,0,0,0],0,0,0]];

  !==================================================================================
  ! Flags de controle do sistema
  !==================================================================================
  VAR bool fStart:=FALSE;
  VAR bool fAutoReset:=FALSE;
  VAR bool fDescarte:=FALSE;
   
  !==================================================================================
  ! Variaveis numericas
  !==================================================================================
  PERS num nNumeroPecas:=0;
  PERS num nTempoCicloTrans:=66.855;
  PERS num nTempoCicloRolda:=66.855;
  PERS num nTempoCicloParaf:=66.855;
  PERS num nModelo:=1;
  PERS num nOperacao:=0;
  PERS num nTempoCiclo:=28.663;
  PERS num nEntradaZ1:=100;
  PERS num nEntradaZ2:=50;
  PERS num nEntradaZ3:=30;
  PERS num nEntradaY1:=0;
  PERS num nEntradaY2:=0;
  PERS num nEntradaX1:=-200;
  PERS num nEntradaX2:=0;
    
  !==================================================================================
  ! Declaracao de temporizadores
  !==================================================================================
  VAR clock clTempoCiclo;
  
  !==================================================================================
  ! Strings de mensagens
  !==================================================================================
  CONST string stMensagens{19}:=["      Robô em Home Position     ",
                                 "     Aguardando Garra Abrir     ",
                                 "     Aguardando Garra Fechar    ",
                                 "   Aguardando Transferencia OK  ",
                                 "      Aguardando Roldana OK     ",
                                 "     Aguardando Parafuso OK     ",
                                 "      Descarregando Roldana     ",
                                 "      Aguardando Saida OK       ",
                                 "      Aguardando Rejeito OK     ",
                                 "    Aguardando Prensa Pronta    ",
                                 "   Aguardando Start ou Modelo   ",
                                 "Aguardando Parafusadeira Pronta ",
                                 "  Modelo Rejeitado Inexistente  ",
                                 "                                ",
                                 "                                ", 
                                 "                                ",
                                 "                                ",
                                 "                                ",                                                                                                                                                                    
                                 "                                "];
  PERS robtarget pTeste:=[[-184.26,-74.89,371.04],[0.760234,-0.00259827,-0.00554557,0.64962],[-1,-1,0,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  PERS robtarget pHomeParafuso2:=[[108.17,-175.50,374.83],[0.930044,0.00514294,0.0167026,-0.36703],[-1,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
  !==================================================================================
  ! Rotinas 
  !==================================================================================
  
  !==================================================================================  
  !Rotina de Mensagens
  !================================================================================== 
  PROC rMensagem(
    num nIndexMensagem)
    TPErase;
    TPWrite "Manipulacao Maquina de Vidro - Iramec ";
    TPWrite " ";  
    TPWrite "  Tempo de Ciclo             = "\Num:=nTempoCiclo;
    TPWrite "----------- Status do Robo -----------";
    TPWrite stMensagens{nIndexMensagem};
    TPWrite " ";
    TPWrite "----SERVNEWS INDUSTRIA E AUTOMACAO----";
    TPWrite "--------- www.servnews.com.br-------- ";
    WaitTime 0.06;
  ENDPROC
  
   !==================================================================================
   !Rotina de Controle da Garra	
   !==================================================================================
  PROC rCtrlFerramenta(
    \switch AbreGarra
    |switch FechaGarra)
    IF Present(AbreGarra)=TRUE THEN
      Reset do16_FechaGarra;
      PulseDO do15_AbreGarra;
      WaitTime 0.2;
      WHILE di15_GarraAberta = 0 DO
        ! Espera Garra Abrir
        rMensagem 2;
        WaitTime 0.06;
      ENDWHILE
    ENDIF
    IF Present(FechaGarra)=TRUE THEN
      Reset do15_AbreGarra;
      PulseDO do16_FechaGarra;
      WHILE di16_GarraFechad = 0 DO
         !Espera Garra Fechar
        rMensagem 3;
        WaitTime 0.06;
      ENDWHILE
    ENDIF
  ENDPROC
  
   !==================================================================================
   !Rotina para Colocar o Robo em Home Position
   !==================================================================================
  PROC rHomePosition()
      ToolGarra:=ToolGarraAI9X;
      rCtrlFerramenta\AbreGarra;
      MoveJ pHomePosition, v3000, fine, ToolGarra;
      Set do04_HomePositio;
      rMensagem 1;
  ENDPROC
   !==================================================================================   
   !Rotina para descarregar mesa de transferencia 	
   !================================================================================== 
 PROC rTransferencia()
    ToolGarra:=ToolGarraAI9X;     
    Reset do04_HomePositio;
    MoveJ pHomeTransferenc, v3000, z10, ToolGarra\WObj:=WobjTransfe;
    TEST nModelo
        CASE 0:
         pTransferencia:=pTransfereTrasEs;
         nEntradaZ1:=15;
         nEntradaZ2:=80;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 1:
         pTransferencia:=pTransfereTrasDi;
         nEntradaZ1:=15;
         nEntradaZ2:=80;
         nEntradaX1:=-200;
         nEntradaX2:=0;
       CASE 2:
         pTransferencia:=pTransfereDianEs;
         nEntradaZ1:=20;
         nEntradaZ2:=100;
         nEntradaX1:=-200;
         nEntradaX2:=0;
       CASE 3:
         pTransferencia:=pTransfereDianDi;
         nEntradaZ1:=20;
         nEntradaZ2:=100;
         nEntradaX1:=-200;
         nEntradaX2:=0; 
       CASE 4:
         ToolGarra:= toolGarraF3_Trase;
         pTransferencia:=pTransfereTrasEs_F3;
         nEntradaZ1:=10;
         nEntradaZ2:=100;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 5:
         ToolGarra:= toolGarraF3_Trase;
         pTransferencia:=pTransfereTrasDi_F3;
         nEntradaZ1:=10;
         nEntradaZ2:=100;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 6:
         ToolGarra:= toolGarraF3_Diant;
         pTransferencia:=pTransfereDianEs_F3;
         nEntradaZ1:=10;
         nEntradaZ2:=50;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 7:
         ToolGarra:= toolGarraF3_Diant;
         pTransferencia:=pTransfereDianDi_F3;
         nEntradaZ1:=10;
         nEntradaZ2:=50;
         nEntradaX1:=-200;
         nEntradaX2:=0;
     ENDTEST
    Reset do06_DesTransfOK;
    CLkReset clTempoCiclo;
    ClkStart clTempoCiclo; 
    MoveJ Offs(pTransferencia,nEntradaX1,0,nEntradaZ1), V2500, z5, ToolGarra\WObj:=WobjTransfe;
        WHILE di15_GarraAberta=0 DO
	   rMensagem 2;
        ENDWHILE
    MoveL Offs(pTransferencia,0,0,nEntradaZ1), v800, z1, ToolGarra\WObj:=WobjTransfe;
    MoveL pTransferencia, v500, fine, ToolGarra\WObj:=WobjTransfe;
    rCtrlFerramenta\FechaGarra;
    WaitTime 0.3;
    MoveL Offs(pTransferencia,0,0,nEntradaZ2), V1500, z1, ToolGarra\WObj:=WobjTransfe;
    MoveL Offs(pTransferencia,nEntradaX1,0,nEntradaZ2), V2500, z5, ToolGarra\WObj:=WobjTransfe;
    ToolGarra:=ToolGarraAI9X;
    MoveJ pHomeTransferenc, v3000, fine, ToolGarra\WObj:=WobjTransfe; 
    Set do05_RoboComPeca;
    WaitUntil\InPos, TRUE;
    Set do06_DesTransfOK;      
 ENDPROC

   !==================================================================================
   !Rotina para fixacao das roldanas e rebites
   !==================================================================================
 PROC rRoldana()
     ToolGarra:=ToolGarraAI9X;       
      MoveJ pHomeRoldana, v3000, z10, ToolGarra\WObj:=WobjRoldana;
      TEST nModelo
        CASE 0:
         pRoldana:=pRoldanTrasEsq1;
         nEntradaZ1:=15;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 1:
         pRoldana:=pRoldanTrasDir1;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
       CASE 2:
         pRoldana:=pRoldanDiantEsq1;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-100;
         nEntradaX2:=0;
       CASE 3:
         pRoldana:=pRoldanDiantDir1;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-100;
         nEntradaX2:=0;
       CASE 4:
         ToolGarra:= toolGarraF3_Trase;
         pRoldana:=pRoldanTrasEsq1_F3;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 5:
         ToolGarra:= toolGarraF3_Trase;
         pRoldana:=pRoldanTrasDir1_F3;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 6:
         ToolGarra:= toolGarraF3_Diant;
         pRoldana:=pRoldanDiantEsq1_F3;
         nEntradaZ1:=25;
         nEntradaZ2:=0;
         nEntradaX1:=-100;
         nEntradaX2:=0;
        CASE 7:
         ToolGarra:= toolGarraF3_Diant;
         pRoldana:=pRoldanDiantDir1_F3;
         nEntradaZ1:=25;
         nEntradaZ2:=0;
         nEntradaX1:=-100;
         nEntradaX2:=0;
     ENDTEST
      !
      !Inicio da primeira polia
      !
      MoveL Offs(pRoldana,nEntradaX1,0,nEntradaZ1), v3000, z10, ToolGarra\WObj:=WobjRoldana;
      WaitUntil\InPos, TRUE;
      Reset do07_PosRebi01OK;
      MoveL Offs(pRoldana,0,0,nEntradaZ1), v1000, z1, ToolGarra\WObj:=WobjRoldana;
      MoveL pRoldana, v50, fine, ToolGarra\WObj:=WobjRoldana;
      Set do07_PosRebi01OK;
          WHILE di05_Rebite01=1 DO
      	  rMensagem 5;
      	  ENDWHILE
      Reset do07_PosRebi01OK;
      MoveL Offs(pRoldana,0,0,nEntradaZ1), v800, z1, ToolGarra\WObj:=WobjRoldana;
      MoveL Offs(pRoldana,nEntradaX1,0,nEntradaZ1), V2500, z10, ToolGarra\WObj:=WobjRoldana;
      WaitUntil\InPos, TRUE;
      Set do07_PosRebi01OK;
      !
      ! fim da primeira polia
      !
      MoveL pHomeRoldana, v3000, z10, ToolGarra\WObj:=WobjRoldana;
      TEST nModelo
        CASE 0:
         pRoldana:=pRoldanTrasEsq2;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 1:
         pRoldana:=pRoldanTrasDir2;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
       CASE 2:
         pRoldana:=pRoldanDiantEsq2;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaZ3:=-100;
         nEntradaX2:=0;
       CASE 3:
         pRoldana:=pRoldanDiantDir2;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
       CASE 4:
         ToolGarra:= toolGarraF3_Trase;
         pRoldana:=pRoldanTrasEsq2_F3;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 5:
         ToolGarra:= toolGarraF3_Trase;
         pRoldana:=pRoldanTrasDir2_F3;
         nEntradaZ1:=20;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
        CASE 6:
         ToolGarra:= toolGarraF3_Diant;
         pRoldana:=pRoldanDiantEsq2_F3;
         nEntradaZ1:=25;
         nEntradaZ2:=0;
         nEntradaZ3:=-100;
         nEntradaX2:=0;
        CASE 7:
         ToolGarra:= toolGarraF3_Diant;
         pRoldana:=pRoldanDiantDir2_F3;
         nEntradaZ1:=25;
         nEntradaZ2:=0;
         nEntradaX1:=-200;
         nEntradaX2:=0;
     ENDTEST
      MoveL Offs(pRoldana,nEntradaX1,0,nEntradaZ1), v3000, z10, ToolGarra\WObj:=WobjRoldana;
      WHILE di06_Rebite02 = 0 DO
        rMensagem 10;
        !AGUARDANDO PRENSA PRONTA
        WAITTIME 0.06;
      ENDWHILE
      !
      !Inicio da segunda polia
      !
      WaitUntil\InPos, TRUE;
      Reset do08_PosRebi02OK;
      MoveL Offs(pRoldana,0,0,nEntradaZ1), v1000, z1, ToolGarra\WObj:=WobjRoldana;
      MoveL pRoldana, v50, fine, ToolGarra\WObj:=WobjRoldana;
      Set do08_PosRebi02OK;
          WHILE di06_Rebite02=1 DO
      	  rMensagem 5;
      	  ENDWHILE
      Reset do08_PosRebi02OK;
      MoveL Offs(pRoldana,0,0,nEntradaZ1), v800, z1, ToolGarra\WObj:=WobjRoldana;
      MoveL Offs(pRoldana,nEntradaX1,0,nEntradaZ1), V2500, z10, ToolGarra\WObj:=WobjRoldana;
      WaitUntil\InPos, TRUE;
      Set do08_PosRebi02OK;
      ToolGarra:=ToolGarraAI9X; 
      MoveL pHomeRoldana, v3000, z10, ToolGarra\WObj:=WobjRoldana;
  ENDPROC
        
   !==================================================================================
   !Rotina para fixacao da primeira porca 
   !==================================================================================
 PROC rParafuso1()
      ToolGarra:=ToolGarraAI9X;           
      MoveJ pHomeParafuso, v3000, z10, ToolGarra\WObj:=wobjParafusadeir;
      TEST nModelo
        CASE 0:
         ToolGarra:=tool_TrasEsq02;
         pParafuso:=pParafTrasEsq2_1;
         nEntradaZ1:=100;
         nEntradaZ2:=20;
         !nEntradaY1:=;
         nEntradaY2:=0;
        CASE 1:
         ToolGarra:=tool_TrasDir01;
         pParafuso:=pParafTrasDir1;
         nEntradaZ1:=100;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
       CASE 2:
         ToolGarra:=tool_DiantEsq03;
         pParafuso:=pParafDiantEsq3_1;
         nEntradaZ1:=100;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
       CASE 3:
         ToolGarra:=tool_DiantDir01;
         pParafuso:=pParafDiantDir1;
         nEntradaZ1:=100;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
       CASE 4:
         ToolGarra:=tool_TrasEsq02_F3;
         pParafuso:=pParafTrasEsq2_1_F3;
         nEntradaZ1:=150;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
        CASE 5:
         ToolGarra:=tool_TrasDir01_F3;
         pParafuso:=pParafTrasDir1_F3;
         nEntradaZ1:=100;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
        CASE 6:
         ToolGarra:=tool_DiantEsq03_F3;
         pParafuso:=pParafDiantEsq3_1_F3;
         nEntradaZ1:=100;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
        CASE 7:
         ToolGarra:=tool_DiantDir01_F3;
         pParafuso:=pParafDiantDir1_F3;
         nEntradaZ1:=150;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
     ENDTEST
      Reset do09_Parafus01OK;
      MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ1), v3000, z10, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ2), v1000, z1, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,0,nEntradaZ2),V800, z1, ToolGarra\WObj:=WobjParafusadeir;
      MoveL pParafuso, v20, fine, ToolGarra\WObj:=WobjParafusadeir;
      Set do09_Parafus01OK;
        WHILE di07_Parafuso01 = 1 DO
          rMensagem 6;
        ENDWHILE
      Reset do09_Parafus01OK;
      MoveL Offs(pParafuso, 0,0,nEntradaZ2),V100, z1, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ2),V100, z1, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ1),V2500, z10, ToolGarra\WObj:=WobjParafusadeir;
      WaitUntil\InPos, TRUE;
      ToolGarra:=ToolGarraAI9X;
      MoveJ pHomeParafuso, v3000, z10, ToolGarra\WObj:=wobjParafusadeir;
  ENDPROC
      
   !==================================================================================
   !Rotina para fixacao da segunda porca 
   !==================================================================================
 PROC rParafuso2()
     ToolGarra:=ToolGarraAI9X;    
     MoveJ pHomeParafuso, v3000, z10, ToolGarra\WObj:=wobjParafusadeir;
       TEST nModelo
         CASE 0:
          ToolGarra:=tool_TrasEsq01;
          pParafuso:=pParafTrasEsq1_2;
          nEntradaZ1:=100;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;
         CASE 1:
          ToolGarra:=tool_TrasDir02;
          pParafuso:=pParafTrasDir2;
          nEntradaZ1:=100;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;
        CASE 2:
          ToolGarra:=tool_DiantEsq02;
          pParafuso:=pParafDiantEsq2;
          nEntradaZ1:=100;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;
        CASE 3:
          ToolGarra:=tool_DiantDir02;
          pParafuso:=pParafDiantDir2;
          nEntradaZ1:=100;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;
        CASE 4:
          ToolGarra:=tool_TrasEsq01_F3;
          pParafuso:=pParafTrasEsq1_2_F3;
          nEntradaZ1:=100;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;
         CASE 5:
          ToolGarra:=tool_TrasDir02_F3;
          pParafuso:=pParafTrasDir2_F3;
          nEntradaZ1:=100;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;
         CASE 6:
          MoveJ pHomeParafuso2, v3000, z10, ToolGarra\WObj:=wobjParafusadeir;
          ToolGarra:=tool_DiantEsq02_F3;
          pParafuso:=pParafDiantEsq2_F3;
          nEntradaZ1:=20;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;
         CASE 7:
          MoveJ pHomeParafuso2, v3000, z10, ToolGarra\WObj:=wobjParafusadeir;
          ToolGarra:=tool_DiantDir02_F3;
          pParafuso:=pParafDiantDir2_F3;
          nEntradaZ1:=30;
          nEntradaZ2:=20;
          nEntradaY1:=0;
          nEntradaY2:=0;          
      ENDTEST
       Reset do10_Parafus02OK;
       MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ1), V2500, z10, ToolGarra\WObj:=WobjParafusadeir;
       !MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ2),V800, z1, ToolGarra\WObj:=WobjParafusadeir;
       MoveL Offs(pParafuso,0,0,nEntradaZ2),V800, z1, ToolGarra\WObj:=WobjParafusadeir;
       MoveL pParafuso, v20, fine, ToolGarra\WObj:=WobjParafusadeir;
       Set do10_Parafus02OK;
         WHILE di08_Parafuso02 = 1 DO
           rMensagem 6;
         ENDWHILE
       Reset do10_Parafus02OK;
       MoveL Offs(pParafuso,0,0,nEntradaZ2),V100, z1, ToolGarra\WObj:=WobjParafusadeir;
       !MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ2),V100, z1, ToolGarra\WObj:=WobjParafusadeir;
       MoveL Offs(pParafuso,0,nEntradaY1,nEntradaZ1),V2500, z10, ToolGarra\WObj:=WobjParafusadeir;
       WaitUntil\InPos, TRUE;
       ToolGarra:=ToolGarraAI9X;
       MoveJ pHomeParafuso, v3000, z50, ToolGarra\WObj:=wobjParafusadeir;
  ENDPROC

   !==================================================================================
   !Rotina para fixacao da terceira porca 
   !==================================================================================
 PROC rParafuso3()
      ToolGarra:=ToolGarraAI9X;
      MoveJ pHomeParafuso, v3000, z50, ToolGarra\WObj:=wobjParafusadeir;
      TEST nModelo
       CASE 2:
         ToolGarra:=tool_DiantEsq01;
         pParafuso:=pParafDiantEsq1_3;
         nEntradaZ1:=200;
         nEntradaZ2:=10;
         nEntraday1:=-15;
         nEntraday2:=0;
       CASE 3:
         ToolGarra:=tool_DiantDir03;
         pParafuso:=pParafDiantDir3;
         nEntradaZ1:=150;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
        CASE 6:
         ToolGarra:=tool_DiantEsq01_F3;
         pParafuso:=pParafDiantEsq1_3_F3;
         nEntradaZ1:=200;
         nEntradaZ2:=10;
         nEntraday1:=-15;
         nEntraday2:=0;
        CASE 7:
         ToolGarra:=tool_DiantDir03_F3;
         pParafuso:=pParafDiantDir3_F3;
         nEntradaZ1:=200;
         nEntradaZ2:=20;
         nEntradaY1:=0;
         nEntradaY2:=0;
     ENDTEST
      Reset do11_Parafus03OK;
      MoveL Offs(pParafuso,0,nEntradaY1 - 10,nEntradaZ1),V2500, z10, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,nEntradaY1 - 5,nEntradaZ2),V800, z1, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,0,nEntradaZ2), v800, z1, ToolGarra\WObj:=WobjParafusadeir;
      MoveL pParafuso, v20, fine, ToolGarra\WObj:=WobjParafusadeir;
      Set do11_Parafus03OK;
        WHILE di09_Parafuso03 = 1 DO
          rMensagem 6;
        ENDWHILE
      Reset do11_Parafus03OK;
      MoveL Offs(pParafuso,0,0,nEntradaZ2), v100, z1, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,nEntraday1,nEntradaZ2), v100, z10, ToolGarra\WObj:=WobjParafusadeir;
      MoveL Offs(pParafuso,0,nEntraday1,nEntradaZ1),V2500, z10, ToolGarra\WObj:=WobjParafusadeir;
      WaitUntil\InPos, TRUE;
      ToolGarra:=ToolGarraAI9X;
      MoveJ pHomeParafuso, v3000, z50, ToolGarra\WObj:=wobjParafusadeir;
  ENDPROC

   !==================================================================================
   !Rotina para descarregar peca OK 
   !==================================================================================
 PROC rSaida()
     ToolGarra:=ToolGarraAI9X;
     MoveJ pHomeSaida, v3000, fine, ToolGarra\WObj:=wobjSaida;
     TEST nModelo
        CASE 0:
         pSaida:=pSaidatrasEsquer;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=30;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=0;
         nEntradaY2:=0;
        CASE 1:
         pSaida:=pSaidatrasDireit;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=30;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=0;
         nEntradaY2:=0;
       CASE 2:
         pSaida:=pSaidaDianEsquer;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=30;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=-20;
         nEntradaY2:=0;
       CASE 3:
         pSaida:=pSaidaDianDireit;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=30;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=0;
         nEntradaY2:=0;
       CASE 4:
         ToolGarra:= toolGarraF3_Trase;
         pSaida:=pSaidatrasEsquer_F3;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=25;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=0;
         nEntradaY2:=0;
        CASE 5:
         ToolGarra:= toolGarraF3_Trase;
         pSaida:=pSaidatrasDireit_F3;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=25;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=0;
         nEntradaY2:=0;
        CASE 6:
         ToolGarra:= toolGarraF3_Diant;
         pSaida:=pSaidaDianEsquer_F3;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=30;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=-20;
         nEntradaY2:=0;
        CASE 7:
         ToolGarra:= toolGarraF3_Diant;
         pSaida:=pSaidaDianDireit_F3;
         nEntradaZ1:=100;
         nEntradaZ2:=50;
         nEntradaZ3:=30;
         nEntradaX1:=-200;
         nEntradaX2:=0;
         nEntradaY1:=0;
         nEntradaY2:=0;
     ENDTEST
     Reset do13_DescPecaOK;
     MoveJ Offs(pSaida,0,0,nEntradaZ1), v2000, z5, ToolGarra\WObj:=wobjSaida;
     MoveJ Offs(pSaida,0,0,nEntradaZ2), v600, z15, ToolGarra\WObj:=wobjSaida;
     MoveJ pSaida, v100, z1, ToolGarra\WObj:=wobjSaida;
     WaitTime 1;
     !WaitUntil\InPos, TRUE;
     rCtrlFerramenta\AbreGarra;
     ClkStop clTempoCiclo;
     MoveJ Offs(pSaida,0,0,nEntradaZ3), v600, z1, ToolGarra\WObj:=wobjSaida;
     !WaitTime 1;
     MoveJ Offs(pSaida,0,nEntradaY1,nEntradaZ3), v1500, z50, ToolGarra\WObj:=wobjSaida; 
     MoveJ Offs(pSaida,nEntradaX1,nEntradaY1,nEntradaZ3), v1500, z50, ToolGarra\WObj:=wobjSaida; 
     ToolGarra:=ToolGarraAI9X;
     MoveJ pHomeSaida, v3000, fine, ToolGarra\WObj:=wobjSaida;
     Reset do05_RoboComPeca;
     WaitUntil\InPos, TRUE;
     Set do13_DescPecaOK;     
     rRetorno;
 ENDPROC
 	
  !======================================================================= 
  !Rotina para descarregar pecas nao OK
  !======================================================================= 
 PROC rDescarte()
    ToolGarra:=ToolGarraAI9X;
    MoveJ pHomeRejeito, v4000, fine, ToolGarra;
    TEST nModelo
        CASE 0:
         pRejeito:=pRejeitoTrasEsq;
        CASE 1:
         pRejeito:=pRejeitoTrasDir;
        CASE 2:
         pRejeito:=pRejeitoDianEsq;
        CASE 3:
         pRejeito:=pRejeitoDianDit;
        CASE 4:
         ToolGarra:= toolGarraF3_Trase;
         pRejeito:=pRejeitoTrasEsq_F3;
        CASE 5:
         ToolGarra:= toolGarraF3_Trase;
         pRejeito:=pRejeitoTrasDir_F3;
        CASE 6:
         ToolGarra:= toolGarraF3_Diant;
         pRejeito:=pRejeitoDianEsq_F3;
        CASE 7:
         ToolGarra:= toolGarraF3_Diant;
         pRejeito:=pRejeitoDianDit_F3;
     ENDTEST
    Reset do13_DescPecaOK;
    MoveJ Offs(pRejeito,0,0,200), v1500, z5, ToolGarra;
    MoveJ pRejeito, v600, fine, ToolGarra; 
    rCtrlFerramenta\AbreGarra;
    WaitTime 1;
    MoveJ Offs(pRejeito,0,0,200), v1500, fine, ToolGarra;
    MoveJ pRejeito, v600, fine, ToolGarra;
    ToolGarra:=ToolGarraAI9X;
    MoveJ pHomeRejeito, v3000, fine, ToolGarra;
    WaitUntil\InPos, TRUE;
    Set do13_DescPecaOK;
    Reset do05_RoboComPeca;
    ClkStop clTempoCiclo;
    ClkReset clTempoCiclo;    
    rHomeposition;
    EXITCYCLE;
 ENDPROC

  !======================================================================= 
  !Rotina para Retornar ao ponto de Home Position
  !======================================================================= 
 PROC rRetorno()
    ToolGarra:=ToolGarraAI9X;
    MoveJ pHomeRetorno, v3000, z20, ToolGarra;
    MoveJ pRetorno1, v3000, z20, ToolGarra; 
    rHomePosition;
 ENDPROC	  	 

   !================================================================================== 	  
   !Rotina de Auto Reset
   !==================================================================================
 PROC rAutoReset()
      Reset do04_HomePositio;
      Reset do05_RoboComPeca;
      Set do06_DesTransfOK;
      Set do07_PosRebi01OK;
      Set do08_PosRebi02OK;
      Reset do09_Parafus01OK;
      Reset do10_Parafus02OK;
      Reset do11_Parafus03OK;
      Set do12_DescPecaNOK;
      Set do13_DescPecaOK;
 ENDPROC
 	
   !================================================================================== 	
   !Rotina Principal
   !==================================================================================
 PROC main()     
       IF fAutoReset=FALSE THEN
          ToolGarra:=ToolGarraAI9X;
          rAutoReset;
          fAutoReset:=TRUE;
          rHomePosition;
       ENDIF         
       !
       !Aguarda Start 
       WHILE di02_StartComando=0 DO
         rMensagem 11;
	 WaitTime 0.1;
       ENDWHILE    
       nTempoCiclo:=ClkRead(clTempoCiclo);
       nModelo:=GInput(GI_Modelo);
       !Definicao de qual modelo sera montado na celula
       !
       nOperacao:=GInput(GI_Operacao);
       ! Definicao da operacao que sera executada
       !     
      TEST nOperacao
       CASE 1:
         rTransferencia;
       CASE 2:
         rRoldana;
       CASE 8:
         rParafuso1;
       CASE 16:
         rParafuso2;
       CASE 32:
         rParafuso3;
       CASE 64:
         rDescarte;
       CASE 128:
         rSaida;
     ENDTEST
 ENDPROC
	PROC rTeste()
        ToolGarra:=ToolGarraAI9X;
		MoveJ pTeste, v1000, z50, ToolGarra\WObj:=wobjParafusadeir;
	ENDPROC
	PROC rCalibracao()
        ToolGarra:=ToolGarraAI9X;
		MoveJ [[376.89,424.48,900.81],[0.922467,0.0604259,-0.126618,0.35968],[0,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]], v3000, z50, ToolGarra;
		MoveAbsJ [[0,0,0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]]\NoEOffs, v3000, z50, ToolGarra;
		Stop;
		MoveJ [[376.89,424.48,900.81],[0.922467,0.0604259,-0.126618,0.35968],[0,0,-1,1],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]], v3000, z50, ToolGarra;
		MoveJ pHomePosition, v3000, fine, ToolGarra;
		Stop;
	ENDPROC
ENDMODULE