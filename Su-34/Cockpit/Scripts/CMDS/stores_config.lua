dofile(LockOn_Options.common_script_path.."../../../Database/wsTypes.lua")

------------------------------------------------
----------------  CMDS PROGRAM  -------------------
------------------------------------------------
etype = {}
etype[1] = 'F'
etype[2] = 'C'
etype[3] = 'F'

tblIntv = {}
tblIntv[0] = 0.2
tblIntv[1] = 0.4
tblIntv[2] = 1
tblIntv[3] = 2
tblIntv[4] = 3
tblIntv[5] = 4
tblIntv[6] = 5

tblBurstIntv = {}
tblBurstIntv[0] = 0
tblBurstIntv[1] = 0.2
tblBurstIntv[2] = 0.4
tblBurstIntv[3] = 0.8
tblBurstIntv[4] = 1
tblBurstIntv[5] = 2

CMDS_program = {}
CMDS_prod_count = 5

Flare_bing = get_plugin_option_value("FlankerEx", "FLAREBINGO")
Chaff_bing = get_plugin_option_value("FlankerEx", "CHAFFBINGO")

--************************
-- CMDS_prog = {}
-- seq = 1
-- for i = 1,5 do	
-- for seq = 1,2 do	
-- CMDS_prog[i] = {
				-- seqID 	 = get_param_handle("seqID" .. i),
				-- etype 	 = get_param_handle("ETYPE" .. i),
				-- qty		 = get_param_handle("qty"   .. i),
				-- interval = get_param_handle("interval".. i),
				-- sqinter  = get_param_handle("sqinter" .. i),
				-- rept 	 = get_param_handle("rept" 	  .. i),
			-- }
-- end
-- end

for iCMDS_prod_count=1,CMDS_prod_count do
	CMDS_program[iCMDS_prod_count] = {}
	pTYPE = get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."TYPE")
	seq = 1
	CMDS_program[iCMDS_prod_count].pTYPE = pTYPE
	if  pTYPE == 1 or pTYPE == 3 then
		CMDS_program[iCMDS_prod_count][seq]   = {}
		CMDS_program[iCMDS_prod_count][seq]['etype'] 	 = 'C'
		CMDS_program[iCMDS_prod_count][seq]['qty']  	 = get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."CHN")
		CMDS_program[iCMDS_prod_count][seq]['interval']  = tblBurstIntv[get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."CHBI")]
		CMDS_program[iCMDS_prod_count][seq]['sqinter']   = tblIntv[get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."CHI")]
		CMDS_program[iCMDS_prod_count][seq]['rept']  	 = get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."CHR")
		CMDS_program[iCMDS_prod_count]['seq']   		 = seq
		seq = seq  + 1
	end
	if  pTYPE == 2 or pTYPE == 3 then
		CMDS_program[iCMDS_prod_count][seq]   = {}
		CMDS_program[iCMDS_prod_count][seq]['etype'] 	 = 'F'
		CMDS_program[iCMDS_prod_count][seq]['qty']  	 = get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."FLN")
		CMDS_program[iCMDS_prod_count][seq]['interval']  = tblBurstIntv[get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."FLBI")]
		CMDS_program[iCMDS_prod_count][seq]['sqinter']   = tblIntv[get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."FLI")]
		CMDS_program[iCMDS_prod_count][seq]['rept']  	 = get_plugin_option_value("FlankerEx", "PROG0"..iCMDS_prod_count.."FLR")
		CMDS_program[iCMDS_prod_count]['seq']   		 = seq
	end
end
 