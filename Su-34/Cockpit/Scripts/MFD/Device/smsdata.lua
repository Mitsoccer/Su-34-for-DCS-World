WEAPLIST = {} 			   

Pylons_enumeration = {6, 7, 5, 8, 4, 9, 3,  10, 2, 11, 1, 12}
-- Pylons_station     = {0,2, 4, 6, 8, 10, 11, 9,  7,  5,  3,  1}
Pylons_station     = {0,1, 2, 3, 4, 5, 6, 7, 8,  9,  10,  11}
 -- ns_station     = {1,2, 3, 4, 5,  6,  7, 8,  9, 10, 11, 12}
 ns_station     = {1,2, 3, 4, 5,  6,  7, 8,  9, 10, 12, 11}
 
for i=0,1010 do
	WEAPLIST[i]={NAME='', ABR='', TYPE='', ID=""}  
end

WEAPLIST[1]={NAME=getLocale('R-73A'), ABR=getLocale('R73A'), MODE="AA", TYPE="AA", ID="{FBC29BFE-3D24-4C64-B81D-941239D12249}", FS='SW'}  
WEAPLIST[2]={NAME=getLocale('R-27R'), ABR=getLocale('R27R'), MODE="AA", TYPE="AA", ID="{SU30_R27R}", FS='SW'}  
WEAPLIST[3]={NAME=getLocale('R-27T'), ABR=getLocale('R27T'), MODE="AA", TYPE="AA", ID="{SU30_R27T}", FS='SW'}  
WEAPLIST[4]={NAME=getLocale('R-27EA'), ABR=getLocale('R27EA'), MODE="AA", TYPE="AA", ID="{SU30_R27EA}", FS='SW'}  
WEAPLIST[5]={NAME=getLocale('R-27ER'), ABR=getLocale('R27ER'), MODE="AA", TYPE="AA", ID="{SU30_R27ER}", FS='SW'}  
WEAPLIST[6]={NAME=getLocale('R-27ET'), ABR=getLocale('R27ET'), MODE="AA", TYPE="AA", ID="{SU30_R27ET}", FS='SW'}    
WEAPLIST[7]={NAME=getLocale('R-27EP'), ABR=getLocale('R27EP'), MODE="AA", TYPE="AA", ID="{SU30_R27EP}", FS='SW'}    
WEAPLIST[8]={NAME=getLocale('R-73L'), ABR=getLocale('R73L'), MODE="AA", TYPE="AA", ID="{Su30-R-73L-AA}", FS='SW'}  
WEAPLIST[9]={NAME=getLocale('R-73M'), ABR=getLocale('R73M'), MODE="AA", TYPE="AA", ID="{Su30-R-73M-AA}", FS='SW'}  
WEAPLIST[10]={NAME=getLocale('ASTRA'), ABR=getLocale('ASTRA'), MODE="AA", TYPE="AA", ID="{Su30_AstraMk}", FS='SW'}  
WEAPLIST[409]={NAME=getLocale('ASTRA'), ABR=getLocale('ASTRA'), MODE="AA", TYPE="AA", ID="{Su30_ASTRA}", FS='SW'}
WEAPLIST[11]={NAME=getLocale('SMOKE'), ABR=getLocale('SMK'), MODE="", TYPE="PO", ID="SMOKE", FS='SW'}  
WEAPLIST[12]={NAME=getLocale('GSh-30'), ABR=getLocale('G30'), MODE="", TYPE="GN", ID="{GSh_30_1}", FS='SW'}  
WEAPLIST[13]={NAME=getLocale('DERBY'), ABR=getLocale('DERBY'), MODE="AA", TYPE="AA", ID="{Su30_DERBY_ER}", FS='SW'}  
WEAPLIST[14]={NAME=getLocale('RVV-MD2'), ABR=getLocale('MD2'), MODE="AA", TYPE="AA", ID="{Su30-RVV-MD2-AA}", FS='SW'}  
WEAPLIST[15]={NAME=getLocale('R-27P'), ABR=getLocale('R27P'), MODE="AA", TYPE="AA", ID="{SU30_R27P}", FS='SW'}    
WEAPLIST[16]={NAME=getLocale('R-74M'), ABR=getLocale('R74M'), MODE="AA", TYPE="AA", ID="{Su30-R-74M2-AA}", FS='SW'}    
WEAPLIST[16]={NAME=getLocale('R-74M2'), ABR=getLocale('R74M2'), MODE="AA", TYPE="AA", ID="{Su30-R-74M2-AA}", FS='SW'}
WEAPLIST[17]={NAME=getLocale('PL-8B'), ABR=getLocale('PL8'), MODE="AA", TYPE="AA", ID="DIS_PL-8B", FS='SW'}    
WEAPLIST[18]={NAME=getLocale('PL-10E'), ABR=getLocale('PL10E'), MODE="AA", TYPE="AA", ID="{J16_PL-10E}", FS='SW'}    

WEAPLIST[100]={NAME=getLocale('KAB-500Kr'), ABR=getLocale('K500Kr'), MODE="AG", TYPE="GB", ID="{E2C426E3-8B10-4E09-B733-9CDC26520F48}", FS='FC3'}  
WEAPLIST[101]={NAME=getLocale('KAB-500S'), ABR=getLocale('K500S'), MODE="AG", TYPE="GB", ID="{SU30_KAB_500S_LOADOUT}", FS='FC3'}  
WEAPLIST[102]={NAME=getLocale('KAB-1500Kr'), ABR=getLocale('K1500Kr'), MODE="AG", TYPE="GB", ID="{SU30_KAB_1500Kr_LOADOUT}", FS='FC3'}  
WEAPLIST[103]={NAME=getLocale('KAB-1500LG'), ABR=getLocale('K1500LG'), MODE="AG", TYPE="GB", ID="{SU30_KAB_1500LG_LOADOUT}", FS='FC3'}  
WEAPLIST[104]={NAME=getLocale('KAB-1500L'), ABR=getLocale('K1500L'), MODE="AG", TYPE="GB", ID="{39821727-F6E2-45B3-B1F0-490CC8921D1E}", FS='FC3'}  

WEAPLIST[105]={NAME=getLocale('KMGU-2-96PTAB-2.5KO'), ABR=getLocale('96PTABKo'), MODE="AG", TYPE="BB", ID="{96A7F676-F956-404A-AD04-F33FB2C74881}"}  
WEAPLIST[106]={NAME=getLocale('KMGU-2-96PTAB-2.5KO'), ABR=getLocale('96PTABRT'), MODE="AG", TYPE="BB", ID="{96A7F676-F956-404A-AD04-F33FB2C74884}"}  
WEAPLIST[107]={NAME=getLocale('P-50t'), ABR=getLocale('P50t'), MODE="AG", TYPE="BB", ID="{P-50T}"}  
WEAPLIST[108]={NAME=getLocale('BetAB-500'), ABR=getLocale('B-500'), MODE="AG", TYPE="BB", ID="{35B698AC-9FEF-4EC4-AD29-484A0085F62B}"}  
WEAPLIST[109]={NAME=getLocale('BetAB-500Shp'), ABR=getLocale('B-500Shp'), MODE="AG", TYPE="BB", ID="{BD289E34-DF84-4C5E-9220-4B14C346E79D}"}  
WEAPLIST[110]={NAME=getLocale('FAB-250 M62'), ABR=getLocale('FB250'), MODE="AG", TYPE="BB", ID="{Su30_FAB250M62}"}  
WEAPLIST[110]={NAME=getLocale('FAB-250'), ABR=getLocale('FB250'), MODE="AG", TYPE="BB", ID="{3C612111-C7AD-476E-8A8E-2485812F4E5C}"}  
WEAPLIST[111]={NAME=getLocale('RBK-250 PTAB-2.5M'), MODE="AG", ABR=getLocale('RB250'), TYPE="BB", ID="{4203753F-8198-4E85-9924-6F8FF679F9FF}"}  
WEAPLIST[112]={NAME=getLocale('FAB-500 M54'), ABR=getLocale('FB500'), MODE="AG", TYPE="BB", ID="{Su30_FAB500M54}"}  
WEAPLIST[113]={NAME=getLocale('RBK-500 PTAB-10-5'), ABR=getLocale('RB500'), MODE="AG", TYPE="BB", ID="{D5435F26-F120-4FA3-9867-34ACE562EF1B}"}  
WEAPLIST[114]={NAME=getLocale('Mk-82'), ABR=getLocale('Mk82'), MODE="AG", TYPE="BB", ID="{BCE4E030-38E9-423E-98ED-24BE3DA87C32}"}  
WEAPLIST[115]={NAME=getLocale('GBU-12-LGB'), ABR=getLocale('GBU12'), MODE="AG", TYPE="BB", ID="{DB769D48-67D7-42ED-A2BE-108D566C8B1E}"}  
WEAPLIST[116]={NAME=getLocale('GBU-12*3LGB'), ABR=getLocale('GBU12'), MODE="AG", TYPE="BB", ID="{BRU-42_3*GBU-12}"}  
WEAPLIST[117]={NAME=getLocale('Mk-82*3'), ABR=getLocale('GBU12'), MODE="AG", TYPE="BB", ID="{60CC734F-0AFA-4E2E-82B8-93B941AB11CF}"}  
WEAPLIST[118]={NAME=getLocale('GBU-38'), ABR=getLocale('GBU38'), MODE="AG", TYPE="BB", ID="{SU30_GBU-38}"}  
WEAPLIST[119]={NAME=getLocale('GBU-38*2'), ABR=getLocale('GBU38'), MODE="AG", TYPE="BB", ID="{BRU55_2*GBU-38}"}  
WEAPLIST[120]={NAME=getLocale('KAB-500L'), ABR=getLocale('K500L'), MODE="AG", TYPE="BB", ID="{BA565F89-2373-4A84-9502-A0E017D3A44A}" }  
WEAPLIST[121]={NAME=getLocale('SAB-100'), ABR=getLocale('S100'), MODE="AG", TYPE="GB", ID="{0511E528-EA28-4caf-A212-00D1408DF10A}" }  
WEAPLIST[122]={NAME=getLocale('FAB-500 NV'), ABR=getLocale('FAB500NV'), MODE="AG", TYPE="GB", ID="{Su30_FAB500M62NV}" }  
WEAPLIST[123]={NAME=getLocale('FAB-500 UMPK'), ABR=getLocale('FAB500UMPK'), MODE="AG", TYPE="GB", ID="{Su30_UMPKFAB500M62}" }  
WEAPLIST[124]={NAME=getLocale('RN-244'), ABR=getLocale('244N'), MODE="AG", TYPE="BB", ID="{SU30_244N}" }  
WEAPLIST[125]={NAME=getLocale('FAB-500 M62'), ABR=getLocale('FB500'), MODE="AG", TYPE="BB", ID="{Su30_FAB500M62}"} 

WEAPLIST[270]={NAME=getLocale('6*FAB-250'), ABR=getLocale('FB2506'), MODE="AG", TYPE="BB", ID="{Su30_MBD3-U6-68-250}"}  
WEAPLIST[270]={NAME=getLocale('6*FAB-250'), ABR=getLocale('FB2506'), MODE="AG", TYPE="BB", ID="{53BE25A4-C86C-4571-9BC0-47D668349595}"}  
WEAPLIST[271]={NAME=getLocale('6*FAB-100'), ABR=getLocale('FB1006'), MODE="AG", TYPE="BB", ID="{Su30_MBD3-U6-68-100}"}  
WEAPLIST[271]={NAME=getLocale('6*FAB-100'), ABR=getLocale('FB1006'), MODE="AG", TYPE="BB", ID="{F99BEC1A-869D-4AC7-9730-FBA0E3B1F5FC}"}  
WEAPLIST[272]={NAME=getLocale('RBK-500U OAB-2.5RT'), ABR=getLocale('RB500U'), MODE="AG", TYPE="BB", ID="{RBK_500U_OAB_2_5RT}"}  
WEAPLIST[273]={NAME=getLocale('RBK-500 PTAB-1M'), ABR=getLocale('RB500M'), MODE="AG", TYPE="BB", ID="{7AEC222D-C523-425e-B714-719C0D1EB14D}"}  

WEAPLIST[200]={NAME=getLocale('Kh-31P'), 	ABR=getLocale('X31P'), MODE="AG", TYPE="AG", ID="{SU30_KH31P}", FS='FC3'}  
WEAPLIST[201]={NAME=getLocale('Kh-36'), 	ABR=getLocale('X36'), MODE="AG", TYPE="AG", ID="{SU30_KH36}", FS='FC3'}  
WEAPLIST[202]={NAME=getLocale('Kh-38MTE'), ABR=getLocale('X38MTE'), MODE="AG", TYPE="AG", ID="{SU30_KH38MTE}", FS='FC3'}  
WEAPLIST[203]={NAME=getLocale('Kh-38MLE'), ABR=getLocale('X38MLE'), MODE="AG", TYPE="AG", ID="{SU30_KH38MLE}", FS='FC3'}  
WEAPLIST[204]={NAME=getLocale('Kh-38MAE'), ABR=getLocale('X38MAE'), MODE="AG", TYPE="AG", ID="{SU30_KH38MAE}", FS='FC3'}  
WEAPLIST[205]={NAME=getLocale('Kh-29T'), 	ABR=getLocale('X29T'), MODE="AG", TYPE="AG", ID="{601C99F7-9AF3-4ed7-A565-F8B8EC0D7AAC}", FS='FC3'}  
WEAPLIST[206]={NAME=getLocale('Kh-29T'), 	ABR=getLocale('X29T'), MODE="AG", TYPE="AG", ID="{SU30_KH29T}", FS='FC3'}  
WEAPLIST[207]={NAME=getLocale('Kh-29TE'), 	ABR=getLocale('X29TE'), MODE="AG", TYPE="AG", ID="{SU30_KH29TE}", FS='FC3'}  
WEAPLIST[208]={NAME=getLocale('Kh-59M'), 	ABR=getLocale('X59M'), MODE="AG", TYPE="AG", ID="{SU30_KH59M}", FS='FC3'}  
WEAPLIST[209]={NAME=getLocale('Kh-59MK'), 	ABR=getLocale('X59MK'), MODE="AG",TYPE="AG", ID="{SU30_KH59MK}", FS='FC3'}  
WEAPLIST[210]={NAME=getLocale('Kh-31A'), 	ABR=getLocale('X31A'), MODE="AG", TYPE="AG", ID="{SU30_KH_31A}", FS='FC3'}  
WEAPLIST[211]={NAME=getLocale('Kh-35A'), 	ABR=getLocale('X35A'), MODE="AG", TYPE="AG", ID="{SU30_KH_35A}", FS='FC3'}  
WEAPLIST[212]={NAME=getLocale('RudraM1'), 	ABR=getLocale('R-M1'), MODE="AG", TYPE="AG", ID="{SU30_RudraM1}", FS='FC3'}  
WEAPLIST[213]={NAME=getLocale('SAAW'), 	ABR=getLocale('SAAW'), MODE="AG", TYPE="AG", ID="{SU30_SAAW}", FS='FC3'}  
WEAPLIST[214]={NAME=getLocale('BRAHMOS'), ABR=getLocale('BRAHMOS'), MODE="AG", TYPE="AG", ID="{BRAHMOS}", FS='FC3'}  
WEAPLIST[215]={NAME=getLocale('BRAHMOS'), ABR=getLocale('BRAHMOS SEAD'), MODE="AG", TYPE="AG", ID="{BRAHMOS_SEAD}", FS='FC3'}  
WEAPLIST[215]={NAME=getLocale('BRAHMOS'), ABR=getLocale('BRAHMOS AG'), MODE="AG", TYPE="AG", ID="{BRAHMOS_AG}", FS='FC3'}  
WEAPLIST[216]={NAME=getLocale('Kh-35UE'), 	ABR=getLocale('X35UE'), MODE="AG", TYPE="AG", ID="{SU30_KH_35UE}", FS='FC3'}  
WEAPLIST[217]={NAME=getLocale('Kh-31AD'), 	ABR=getLocale('X31AD'), MODE="AG", TYPE="AG", ID="{SU30_KH31AD}", FS='FC3'}  
WEAPLIST[218]={NAME=getLocale('Kh-31PD'), 	ABR=getLocale('X31PD'), MODE="AG", TYPE="AG", ID="{SU30_KH31PD}", FS='FC3'}  
WEAPLIST[219]={NAME=getLocale('Kh-59MK2'), ABR=getLocale('X59MK2'), MODE="AG", TYPE="AG", ID="{SU30_KH59MK2}", FS='FC3'}  
WEAPLIST[220]={NAME=getLocale('Kh-29L')  ,	ABR=getLocale('X29L'), MODE="AG", TYPE="AG", ID="{D4A8D9B9-5C45-42e7-BBD2-0E54F8308432}"  , FS='FC3'}  
WEAPLIST[220]={NAME=getLocale('Kh-29L')  ,	ABR=getLocale('X29L'), MODE="AG", TYPE="AG", ID="{SU30_KH29L}"  , FS='FC3'}  
WEAPLIST[221]={NAME=getLocale('CM-2')  ,	ABR=getLocale('CM2'), MODE="AG", TYPE="AG", ID="{SU30_CM2}"  , FS='FC3'}  

WEAPLIST[301]={NAME=getLocale('R-77'), ABR=getLocale('R77'), MODE="AA", TYPE="AA", ID="{SU30_R77}", FS='SW'}  
WEAPLIST[302]={NAME=getLocale('R-77-1'), ABR=getLocale('R77-1'), MODE="AA", TYPE="AA", ID="{SU30_R771}", FS='SW'}  
WEAPLIST[303]={NAME=getLocale('R-77M'), ABR=getLocale('R77-M'), MODE="AA", TYPE="AA", ID="{SU30_R77M}", FS='SW'}  
WEAPLIST[304]={NAME=getLocale('RVV-AE'), ABR=getLocale('VVAE'), MODE="AA", TYPE="AA", ID="{SU30_RVVAE}", FS='SW'}  
WEAPLIST[305]={NAME=getLocale('RVV-SD'), ABR=getLocale('VVSD'), MODE="AA", TYPE="AA", ID="{SU30_RVVSD}", FS='SW'}  
WEAPLIST[306]={NAME=getLocale('R-77PD'), ABR=getLocale('77PD'), MODE="AA", TYPE="AA", ID="{SU30_R77PD}", FS='SW'}  
WEAPLIST[307]={NAME=getLocale('R-37M'), ABR=getLocale('R37M'), MODE="", TYPE="AA", ID="{SU30-R37M-AA}"}  
WEAPLIST[308]={NAME=getLocale('PL-12') , ABR=getLocale('PL12'), MODE="AA", TYPE="AA", ID="DIS_PL-12", FS='FC3'}  
WEAPLIST[309]={NAME=getLocale('PL-15') , ABR=getLocale('PL15'), MODE="AA", TYPE="AA", ID="{J16_PL-15}", FS='FC3'}  
WEAPLIST[310]={NAME=getLocale('PL-20') , ABR=getLocale('PL20'), MODE="AA", TYPE="AA", ID="{J16_PL-15}", FS='FC3'}  

WEAPLIST[230]={NAME=getLocale('ELINT'), ABR=getLocale('ELINT'), MODE="", TYPE="PO", ID="{0519A264-0AB6-11d6-9193-00A0249B6F00}"}  
WEAPLIST[231]={NAME=getLocale('APK-9'), ABR=getLocale('APK9'), MODE="", TYPE="PO", ID="{SU30_APK-9}"}  
WEAPLIST[232]={NAME=getLocale('Kopyo radar'), ABR=getLocale('Kopyo'), MODE="", TYPE="PO", ID="{F4920E62-A99A-11d8-9897-000476191836}"}  

WEAPLIST[400]={NAME=getLocale('R-77')  , ABR=getLocale('R77'), MODE="AA", TYPE="AA", ID="{SU30_R77}" , FS='SW'}  
WEAPLIST[401]={NAME=getLocale('R-77-1'), ABR=getLocale('R77-1'), MODE="AA", TYPE="AA", ID="{SU30_R771}", FS='SW'}  
WEAPLIST[402]={NAME=getLocale('R-77M') , ABR=getLocale('R77-M'), MODE="AA", TYPE="AA", ID="{SU30_R77M}", FS='SW' }
WEAPLIST[403]={NAME=getLocale('R-77PD'), ABR=getLocale('77PD'), MODE="AA", TYPE="AA", ID="{SU30_R77PD}", FS='SW'}  
WEAPLIST[404]={NAME=getLocale('RVV-AE'), ABR=getLocale('VVAE'), MODE="AA", TYPE="AA", ID="{SU30_RVVAE}", FS='SW'}  
WEAPLIST[405]={NAME=getLocale('RVV-SD'), ABR=getLocale('VVSD'), MODE="AA", TYPE="AA", ID="{SU30_RVVSD}", FS='SW'}  

WEAPLIST[406]={NAME=getLocale('Mercury LLTV'), ABR=getLocale('FLIR'), MODE="", TYPE="PO", ID="{B1EF6B0E-3D91-4047-A7A5-A99E7D8B4A8B}"}  

WEAPLIST[411]={NAME=getLocale('R-37M'), ABR=getLocale('R37M'), MODE="", TYPE="AA", ID="{SU30-R37M-AA}"}  
WEAPLIST[412]={NAME=getLocale('PL-12') , ABR=getLocale('PL12'), MODE="AA", TYPE="AA", ID="DIS_PL-12", FS='FC3'}  
WEAPLIST[413]={NAME=getLocale('PL-15') , ABR=getLocale('PL15'), MODE="AA", TYPE="AA", ID="{J16_PL-15}", FS='FC3'}  
WEAPLIST[414]={NAME=getLocale('PL-20') , ABR=getLocale('PL20'), MODE="AA", TYPE="AA", ID="{J16_PL-20}", FS='FC3'}  

WEAPLIST[700]={NAME=getLocale('DAMOCLES'), ABR=getLocale('FLIR'), MODE="", TYPE="PO", ID="{SU30_DAMOCLES}"}  
WEAPLIST[710]={NAME=getLocale('LITENING'), ABR=getLocale('FLIR'), MODE="", TYPE="PO", ID="{SU30_LITENING_POD}"}  
WEAPLIST[720]={NAME=getLocale('T220'), ABR=getLocale('FLIR'), MODE="", TYPE="PO", ID="{Su30SM_T220}"}  

WEAPLIST[1001]={NAME=getLocale('2 x B-13L'), ABR=getLocale('B13L-2'), MODE="AG", TYPE="RK", ID="{TWIN_B13L_5OF}"  , FS='SW'}  
WEAPLIST[1002]={NAME=getLocale('2 x S-8')  , ABR=getLocale('S8-2')  , MODE="AG", TYPE="RK", ID="{TWIN_B_8M1_S_8KOM}", FS='SW'} 
 
WEAPLIST[1003]={NAME=getLocale('2 x S-25') , ABR=getLocale('S25-2') , MODE="AG", TYPE="RK", ID="{S25_DUAL_L}"		   , FS='SW'}  
WEAPLIST[1005]={NAME=getLocale('Sorbciya') , ABR=getLocale('SOR')   , MODE="", TYPE="PO", ID="{44EE8698-89F9-48EE-AF36-5FD31896A82A}"}  
WEAPLIST[1006]={NAME=getLocale('SAP-518') , ABR=getLocale('S518')   , MODE="", TYPE="PO", ID="{SU30_SAP_518_R}"}  
WEAPLIST[1007]={NAME=getLocale('SAP-518') , ABR=getLocale('S518')   , MODE="", TYPE="PO", ID="{SU30_SAP_518_L}"}  


if FLANKER_Cfg.BASE == "DCS" then
	WEAPLIST[1]={NAME=getLocale('R-73A'), ABR=getLocale('R73A'), MODE="AA", TYPE="AA", ID="{FBC29BFE-3D24-4C64-B81D-941239D12249}", FS='SW'}  
	WEAPLIST[2]={NAME=getLocale('R-27R'), ABR=getLocale('R27R'), MODE="AA", TYPE="AA", ID="{9B25D316-0434-4954-868F-D51DB1A38DF0}", FS='SW'}  
	WEAPLIST[3]={NAME=getLocale('R-27T'), ABR=getLocale('R27T'), MODE="AA", TYPE="AA", ID="{88DAC840-9F75-4531-8689-B46E64E42E53}", FS='SW'}  
	WEAPLIST[5]={NAME=getLocale('R-27ER'), ABR=getLocale('R27ER'), MODE="AA", TYPE="AA", ID="{E8069896-8435-4B90-95C0-01A03AE6E400}", FS='SW'}  
	WEAPLIST[6]={NAME=getLocale('R-27ET'), ABR=getLocale('R27ET'), MODE="AA", TYPE="AA", ID="{B79C379A-9E87-4E50-A1EE-7F7E29C2E87A}", FS='SW'}    

	WEAPLIST[206]={NAME=getLocale('Kh-29T'), 	ABR=getLocale('X29T'), MODE="AG", TYPE="AG", ID="{601C99F7-9AF3-4ed7-A565-F8B8EC0D7AAC}", FS='FC3'}  
	WEAPLIST[220]={NAME=getLocale('Kh-29L')  ,	ABR=getLocale('X29L'), MODE="AG", TYPE="AG", ID="{X-29L}"  , FS='FC3'}  	
	WEAPLIST[208]={NAME=getLocale('Kh-59M'), 	ABR=getLocale('X59M'), MODE="AG", TYPE="AG", ID="{40AB87E8-BEFB-4D85-90D9-B2753ACF9514}", FS='FC3'}  
	WEAPLIST[211]={NAME=getLocale('Kh-35'), 	ABR=getLocale('X35A'), MODE="AG", TYPE="AG", ID="{2234F529-1D57-4496-8BB0-0150F9BDBBD2}", FS='FC3'}  	
	WEAPLIST[210]={NAME=getLocale('Kh-31A'), 	ABR=getLocale('X31A'), MODE="AG", TYPE="AG", ID="{X-31A}", FS='FC3'}  	
	
	WEAPLIST[301]={NAME=getLocale('R-77'), ABR=getLocale('R77'), MODE="AA", TYPE="AA", ID="{B4C01D60-A8A3-4237-BD72-CA7655BC0FE9}", FS='SW'}  
	WEAPLIST[305]={NAME=getLocale('R-77'), ABR=getLocale('R77'), MODE="AA", TYPE="AA", ID="{B4C01D60-A8A3-4237-BD72-CA7655BC0FE9}", FS='SW'}  	
	WEAPLIST[405]={NAME=getLocale('R-77'), ABR=getLocale('R77'), MODE="AA", TYPE="AA", ID="{B4C01D60-A8A3-4237-BD72-CA7655BC0FE9}", FS='SW'}  	
end
if FLANKER_Cfg.ROLE == "AA" then
	WEAPLIST[200]={NAME=getLocale('Kh-31P') , 	ABR=getLocale('X31P') , MODE="AG", TYPE="AG", ID="{SU30_KH31PAA}", FS='FC3'}  
	WEAPLIST[218]={NAME=getLocale('Kh-31PD'), 	ABR=getLocale('X31PD'), MODE="AG", TYPE="AG", ID="{SU30_KH31PDAA}", FS='FC3'}  
end 