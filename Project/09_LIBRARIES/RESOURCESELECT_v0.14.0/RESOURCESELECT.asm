cepl_resourceselect_fn_utfok:
    ADD A3,#-36
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
cepl_resourceselect_while_begin_75:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_76
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_77
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_77:
    MOV R0,[A3+16]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_79
    JMP cepl_resourceselect_if_end_78
cepl_resourceselect_eq_true_79:
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_78:
    MOV R0,[A3+16]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_80
    MOV R0,[A3+16]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_81
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_81:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,[A3+16]
    MOV R1,#224
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_82
    MOV R0,#2
    MOV [A3+24],R0
cepl_resourceselect_if_end_82:
    MOV R0,[A3+16]
    MOV R1,#240
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_83
    MOV R0,#3
    MOV [A3+24],R0
cepl_resourceselect_if_end_83:
    MOV R0,[A3+16]
    MOV R1,#245
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_84
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_84:
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV R0,[A3+16]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_86
    JMP cepl_resourceselect_if_end_85
cepl_resourceselect_eq_true_86:
    MOV R0,#160
    MOV [A3+28],R0
cepl_resourceselect_if_end_85:
    MOV R0,[A3+16]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_88
    JMP cepl_resourceselect_if_end_87
cepl_resourceselect_eq_true_88:
    MOV R0,#159
    MOV [A3+32],R0
cepl_resourceselect_if_end_87:
    MOV R0,[A3+16]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_90
    JMP cepl_resourceselect_if_end_89
cepl_resourceselect_eq_true_90:
    MOV R0,#144
    MOV [A3+28],R0
cepl_resourceselect_if_end_89:
    MOV R0,[A3+16]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_92
    JMP cepl_resourceselect_if_end_91
cepl_resourceselect_eq_true_92:
    MOV R0,#143
    MOV [A3+32],R0
cepl_resourceselect_if_end_91:
cepl_resourceselect_while_begin_93:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_while_end_94
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_95
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_95:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+20]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_96
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_96:
    MOV R0,[A3+32]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_97
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_97:
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_93
cepl_resourceselect_while_end_94:
cepl_resourceselect_if_end_80:
    JMP cepl_resourceselect_while_begin_75
cepl_resourceselect_while_end_76:
    MOV R0,#1
cepl_resourceselect_fn_utfok_return_0:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_resourceselect_fn_filterok:
    ADD A3,#-36
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
cepl_resourceselect_while_begin_98:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_flen
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_99
    LEA A0,cepl_resourceselect_array_filterbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_102
    JMP cepl_resourceselect_if_else_100
cepl_resourceselect_eq_true_102:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_105
    JMP cepl_resourceselect_if_else_103
cepl_resourceselect_eq_true_105:
    MOV R0,#0
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_104
cepl_resourceselect_if_else_103:
    MOV R0,[A3+8]
    MOV R1,#92
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_108
    JMP cepl_resourceselect_if_else_106
cepl_resourceselect_eq_true_108:
    MOV R0,#1
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_107
cepl_resourceselect_if_else_106:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_110
    JMP cepl_resourceselect_if_end_109
cepl_resourceselect_eq_true_110:
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_109:
cepl_resourceselect_if_end_107:
cepl_resourceselect_if_end_104:
    JMP cepl_resourceselect_if_end_101
cepl_resourceselect_if_else_100:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_113
    JMP cepl_resourceselect_if_else_111
cepl_resourceselect_eq_true_113:
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_112
cepl_resourceselect_if_else_111:
    MOV R0,[A3+8]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_116
    JMP cepl_resourceselect_if_else_114
cepl_resourceselect_eq_true_116:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_115
cepl_resourceselect_if_else_114:
    MOV R0,[A3+8]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_119
    JMP cepl_resourceselect_if_else_117
cepl_resourceselect_eq_true_119:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_121
    JMP cepl_resourceselect_if_end_120
cepl_resourceselect_eq_zero_true_121:
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_120:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_118
cepl_resourceselect_if_else_117:
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+8]
    MOV R1,#65
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_122
    MOV R0,#90
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_123
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_123:
cepl_resourceselect_if_end_122:
    MOV R0,[A3+8]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_124
    MOV R0,#122
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_125
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_125:
cepl_resourceselect_if_end_124:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_128
    JMP cepl_resourceselect_if_else_126
cepl_resourceselect_eq_true_128:
    MOV R0,#0
    MOV [A3+24],R0
cepl_resourceselect_while_begin_129:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_131
    JMP cepl_resourceselect_while_end_130
cepl_resourceselect_eq_true_131:
    MOV R0,[A3+24]
    MOV R1,#15
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_132
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_132:
    MOV R0,[A3+8]
    MOV R1,#65
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_133
    MOV R0,#90
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_134
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#32
    MOV [A0],R0
cepl_resourceselect_if_end_134:
cepl_resourceselect_if_end_133:
    LEA A0,cepl_resourceselect_array_tokenword
    MOV R1,[A3+24]
    ADD A0,R1
    MOV R0,[A3+8]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_flen
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_135
    LEA A0,cepl_resourceselect_array_filterbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#65
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_136
    MOV R0,#90
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_137
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_137:
cepl_resourceselect_if_end_136:
    MOV R0,[A3+8]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_138
    MOV R0,#122
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_139
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_139:
cepl_resourceselect_if_end_138:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_141
    JMP cepl_resourceselect_if_end_140
cepl_resourceselect_eq_true_141:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceselect_if_end_140:
cepl_resourceselect_if_end_135:
    JMP cepl_resourceselect_while_begin_129
cepl_resourceselect_while_end_130:
    LEA A0,cepl_resourceselect_array_tokenword
    MOV R1,[A3+24]
    ADD A0,R1
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    CALL A2,cepl_resourceselect_fn_keywordok
    MOV [A3+28],R0
    MOV R0,[A3+28]
    JZ R0,cepl_resourceselect_eq_zero_true_143
    JMP cepl_resourceselect_if_end_142
cepl_resourceselect_eq_zero_true_143:
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_142:
    JMP cepl_resourceselect_if_end_127
cepl_resourceselect_if_else_126:
    MOV R0,[A3+8]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_144
    MOV R0,[A3+8]
    MOV R1,#58
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_145
    MOV R0,[A3+8]
    MOV R1,#61
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_146
    MOV R0,[A3+8]
    MOV R1,#45
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_147
    MOV R0,[A3+8]
    MOV R1,#46
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_148
    MOV R0,[A3+8]
    MOV R1,#48
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_149
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_149:
    MOV R0,#57
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_150
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_150:
cepl_resourceselect_if_end_148:
cepl_resourceselect_if_end_147:
cepl_resourceselect_if_end_146:
cepl_resourceselect_if_end_145:
cepl_resourceselect_if_end_144:
cepl_resourceselect_if_end_127:
cepl_resourceselect_if_end_118:
cepl_resourceselect_if_end_115:
cepl_resourceselect_if_end_112:
cepl_resourceselect_if_end_101:
    JMP cepl_resourceselect_while_begin_98
cepl_resourceselect_while_end_99:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_151
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_151:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_152
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_152:
    MOV R0,#1
cepl_resourceselect_fn_filterok_return_1:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_resourceselect_fn_keywordok:
    ADD A3,#-4
    MOV R0,#0
    MOV [A3],R0
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_0
cepl_resourceselect_text_cmp_153:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_154
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_156
cepl_resourceselect_text_cmp_less_155:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_157
cepl_resourceselect_text_cmp_greater_156:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_157
cepl_resourceselect_text_cmp_same_154:
    JZ R0,cepl_resourceselect_text_cmp_done_157
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_153
cepl_resourceselect_text_cmp_done_157:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_159
    JMP cepl_resourceselect_if_end_158
cepl_resourceselect_eq_zero_true_159:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_158:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_1
cepl_resourceselect_text_cmp_160:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_161
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_163
cepl_resourceselect_text_cmp_less_162:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_164
cepl_resourceselect_text_cmp_greater_163:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_164
cepl_resourceselect_text_cmp_same_161:
    JZ R0,cepl_resourceselect_text_cmp_done_164
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_160
cepl_resourceselect_text_cmp_done_164:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_166
    JMP cepl_resourceselect_if_end_165
cepl_resourceselect_eq_zero_true_166:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_165:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_2
cepl_resourceselect_text_cmp_167:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_168
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_170
cepl_resourceselect_text_cmp_less_169:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_171
cepl_resourceselect_text_cmp_greater_170:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_171
cepl_resourceselect_text_cmp_same_168:
    JZ R0,cepl_resourceselect_text_cmp_done_171
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_167
cepl_resourceselect_text_cmp_done_171:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_173
    JMP cepl_resourceselect_if_end_172
cepl_resourceselect_eq_zero_true_173:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_172:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_3
cepl_resourceselect_text_cmp_174:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_175
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_177
cepl_resourceselect_text_cmp_less_176:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_178
cepl_resourceselect_text_cmp_greater_177:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_178
cepl_resourceselect_text_cmp_same_175:
    JZ R0,cepl_resourceselect_text_cmp_done_178
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_174
cepl_resourceselect_text_cmp_done_178:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_180
    JMP cepl_resourceselect_if_end_179
cepl_resourceselect_eq_zero_true_180:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_179:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_4
cepl_resourceselect_text_cmp_181:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_182
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_184
cepl_resourceselect_text_cmp_less_183:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_185
cepl_resourceselect_text_cmp_greater_184:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_185
cepl_resourceselect_text_cmp_same_182:
    JZ R0,cepl_resourceselect_text_cmp_done_185
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_181
cepl_resourceselect_text_cmp_done_185:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_187
    JMP cepl_resourceselect_if_end_186
cepl_resourceselect_eq_zero_true_187:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_186:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_5
cepl_resourceselect_text_cmp_188:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_189
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_191
cepl_resourceselect_text_cmp_less_190:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_192
cepl_resourceselect_text_cmp_greater_191:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_192
cepl_resourceselect_text_cmp_same_189:
    JZ R0,cepl_resourceselect_text_cmp_done_192
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_188
cepl_resourceselect_text_cmp_done_192:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_194
    JMP cepl_resourceselect_if_end_193
cepl_resourceselect_eq_zero_true_194:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_193:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_6
cepl_resourceselect_text_cmp_195:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_196
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_198
cepl_resourceselect_text_cmp_less_197:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_199
cepl_resourceselect_text_cmp_greater_198:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_199
cepl_resourceselect_text_cmp_same_196:
    JZ R0,cepl_resourceselect_text_cmp_done_199
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_195
cepl_resourceselect_text_cmp_done_199:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_201
    JMP cepl_resourceselect_if_end_200
cepl_resourceselect_eq_zero_true_201:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_200:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_7
cepl_resourceselect_text_cmp_202:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_203
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_205
cepl_resourceselect_text_cmp_less_204:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_206
cepl_resourceselect_text_cmp_greater_205:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_206
cepl_resourceselect_text_cmp_same_203:
    JZ R0,cepl_resourceselect_text_cmp_done_206
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_202
cepl_resourceselect_text_cmp_done_206:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_208
    JMP cepl_resourceselect_if_end_207
cepl_resourceselect_eq_zero_true_208:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_207:
    MOV R0,#0
cepl_resourceselect_fn_keywordok_return_2:
    ADD A3,#4
    RET A2
cepl_resourceselect_fn_append_byte:
    ADD A3,#-4
    MOV [A3],R0
    LEA A0,cepl_resourceselect_data_qlen
    MOV R0,[A0]
    MOV R1,#247
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_209
    LEA A0,cepl_resourceselect_array_querybuf
    LEA A1,cepl_resourceselect_data_qlen
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_resourceselect_data_qlen
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_querybuf
    LEA A1,cepl_resourceselect_data_qlen
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    JMP cepl_resourceselect_if_end_210
cepl_resourceselect_if_else_209:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_valid
    MOV [A1],R0
cepl_resourceselect_if_end_210:
cepl_resourceselect_fn_append_byte_return_3:
    ADD A3,#4
    RET A2
cepl_resourceselect_fn_append_text:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_resourceselect_array_appbuf
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#249
    JZ R3,cepl_resourceselect_text_copy_trunc_214
cepl_resourceselect_text_copy_211:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_212
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_213
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_211
cepl_resourceselect_text_copy_last_212:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_213
    JMP cepl_resourceselect_text_copy_trunc_214
cepl_resourceselect_text_copy_fit_213:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_215
cepl_resourceselect_text_copy_trunc_214:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_215:
    LEA A1,cepl_resourceselect_data_temp
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_temp
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_216
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_valid
    MOV [A1],R0
    JMP cepl_resourceselect_fn_append_text_return_4
cepl_resourceselect_if_end_216:
    LEA A0,cepl_resourceselect_array_appbuf
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
cepl_resourceselect_while_begin_217:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_while_end_218
    MOV R0,[A3+12]
    CALL A2,cepl_resourceselect_fn_append_byte
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    JMP cepl_resourceselect_while_begin_217
cepl_resourceselect_while_end_218:
cepl_resourceselect_fn_append_text_return_4:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_prefix:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_qlen
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_valid
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_querybuf
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_resourceselect_data_flen
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_219
    MOV R0,#40
    CALL A2,cepl_resourceselect_fn_append_byte
    LEA A1,cepl_resourceselect_data_filterstr
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_append_text
    LEA A0,cepl_resourceselect_str_8
    CALL A2,cepl_resourceselect_fn_append_text
cepl_resourceselect_if_end_219:
cepl_resourceselect_fn_prefix_return_5:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourceselect_fn_append_quoted:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#34
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_while_begin_220:
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_221
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_223
    JMP cepl_resourceselect_if_end_222
cepl_resourceselect_eq_true_223:
    MOV R0,#92
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_if_end_222:
    MOV R0,[A3+20]
    MOV R1,#92
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_225
    JMP cepl_resourceselect_if_end_224
cepl_resourceselect_eq_true_225:
    MOV R0,#92
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_if_end_224:
    MOV R0,[A3+20]
    CALL A2,cepl_resourceselect_fn_append_byte
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_220
cepl_resourceselect_while_end_221:
    MOV R0,#34
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_fn_append_quoted_return_6:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_decimal_ok:
    ADD A3,#-24
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_227
    JMP cepl_resourceselect_if_end_226
cepl_resourceselect_eq_zero_true_227:
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_226:
    MOV R0,#10
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_228
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_228:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#48
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_230
    JMP cepl_resourceselect_if_end_229
cepl_resourceselect_eq_true_230:
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_229:
    LEA A0,cepl_resourceselect_array_appbuf
    LEA A1,cepl_resourceselect_str_9
    MOV R3,#249
    JZ R3,cepl_resourceselect_text_copy_trunc_234
cepl_resourceselect_text_copy_231:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_232
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_233
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_231
cepl_resourceselect_text_copy_last_232:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_233
    JMP cepl_resourceselect_text_copy_trunc_234
cepl_resourceselect_text_copy_fit_233:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_235
cepl_resourceselect_text_copy_trunc_234:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_235:
    LEA A1,cepl_resourceselect_data_temp
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_appbuf
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
cepl_resourceselect_while_begin_236:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_237
    LEA A0,cepl_resourceselect_array_answer
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#48
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_238
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_238:
    MOV R0,#57
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_239
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_239:
    MOV R0,[A3]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_241
    JMP cepl_resourceselect_if_end_240
cepl_resourceselect_eq_true_241:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_243
    JMP cepl_resourceselect_if_end_242
cepl_resourceselect_eq_zero_true_243:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_244
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_244:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_245
    MOV R0,#1
    MOV [A3+16],R0
cepl_resourceselect_if_end_245:
cepl_resourceselect_if_end_242:
cepl_resourceselect_if_end_240:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_236
cepl_resourceselect_while_end_237:
    MOV R0,#1
cepl_resourceselect_fn_decimal_ok_return_7:
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_expression_boundary:
    ADD A3,#-28
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
cepl_resourceselect_while_begin_246:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_247
    LEA A0,cepl_resourceselect_array_answer
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_248
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_248:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_251
    JMP cepl_resourceselect_if_else_249
cepl_resourceselect_eq_true_251:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_254
    JMP cepl_resourceselect_if_else_252
cepl_resourceselect_eq_true_254:
    MOV R0,#0
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_253
cepl_resourceselect_if_else_252:
    MOV R0,[A3+8]
    MOV R1,#92
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_257
    JMP cepl_resourceselect_if_else_255
cepl_resourceselect_eq_true_257:
    MOV R0,#1
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_256
cepl_resourceselect_if_else_255:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_259
    JMP cepl_resourceselect_if_end_258
cepl_resourceselect_eq_true_259:
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_258:
cepl_resourceselect_if_end_256:
cepl_resourceselect_if_end_253:
    JMP cepl_resourceselect_if_end_250
cepl_resourceselect_if_else_249:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_262
    JMP cepl_resourceselect_if_else_260
cepl_resourceselect_eq_true_262:
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_261
cepl_resourceselect_if_else_260:
    MOV R0,[A3+8]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_265
    JMP cepl_resourceselect_if_else_263
cepl_resourceselect_eq_true_265:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_264
cepl_resourceselect_if_else_263:
    MOV R0,[A3+8]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_267
    JMP cepl_resourceselect_if_end_266
cepl_resourceselect_eq_true_267:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_269
    JMP cepl_resourceselect_if_end_268
cepl_resourceselect_eq_zero_true_269:
    MOV R0,#0
    JMP cepl_resourceselect_fn_expression_boundary_return_8
cepl_resourceselect_if_end_268:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_resourceselect_if_end_266:
cepl_resourceselect_if_end_264:
cepl_resourceselect_if_end_261:
cepl_resourceselect_if_end_250:
    JMP cepl_resourceselect_while_begin_246
cepl_resourceselect_while_end_247:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_270
    MOV R0,#0
    JMP cepl_resourceselect_fn_expression_boundary_return_8
cepl_resourceselect_if_end_270:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_271
    MOV R0,#0
    JMP cepl_resourceselect_fn_expression_boundary_return_8
cepl_resourceselect_if_end_271:
    MOV R0,[A3+24]
cepl_resourceselect_fn_expression_boundary_return_8:
    ADD A3,#28
    RET A2
cepl_resourceselect_fn_build_query:
    ADD A3,#-24
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_274:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_273
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_273
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_272
    JMP cepl_resourceselect_text_len_pair_274
cepl_resourceselect_text_len_272:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_273
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_272
cepl_resourceselect_text_len_done_273:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_utfok
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_276
    JMP cepl_resourceselect_if_end_275
cepl_resourceselect_eq_zero_true_276:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_275:
    CALL A2,cepl_resourceselect_fn_prefix
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_278
    JMP cepl_resourceselect_if_end_277
cepl_resourceselect_eq_zero_true_278:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_281
    JMP cepl_resourceselect_if_else_279
cepl_resourceselect_eq_zero_true_281:
    LEA A0,cepl_resourceselect_str_10
    CALL A2,cepl_resourceselect_fn_append_text
    JMP cepl_resourceselect_if_end_280
cepl_resourceselect_if_else_279:
    LEA A0,cepl_resourceselect_str_11
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_append_quoted
cepl_resourceselect_if_end_280:
cepl_resourceselect_if_end_277:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_283
    JMP cepl_resourceselect_if_end_282
cepl_resourceselect_eq_true_283:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_285
    JMP cepl_resourceselect_if_end_284
cepl_resourceselect_eq_zero_true_285:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_284:
    MOV R0,#128
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_286
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_286:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceselect_while_begin_287:
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_288
    LEA A0,cepl_resourceselect_array_answer
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_289
    MOV R0,#2
    MOV [A3+12],R0
cepl_resourceselect_if_end_289:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_287
cepl_resourceselect_while_end_288:
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_290
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_290:
    LEA A0,cepl_resourceselect_str_12
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_append_quoted
cepl_resourceselect_if_end_282:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_292
    JMP cepl_resourceselect_if_end_291
cepl_resourceselect_eq_true_292:
    MOV R0,#128
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_293
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_293:
    LEA A0,cepl_resourceselect_array_metakey
    MOV R0,#0
    MOV R3,#48
cepl_resourceselect_text_len_pair_296:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_295
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_295
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_294
    JMP cepl_resourceselect_text_len_pair_296
cepl_resourceselect_text_len_294:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_295
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_294
cepl_resourceselect_text_len_done_295:
    MOV [A3+8],R0
    LEA A0,cepl_resourceselect_str_13
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,[A3+8]
    LEA A0,cepl_resourceselect_array_metakey
    CALL A2,cepl_resourceselect_fn_append_quoted
    MOV R0,#61
    CALL A2,cepl_resourceselect_fn_append_byte
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_append_quoted
cepl_resourceselect_if_end_291:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_298
    JMP cepl_resourceselect_if_end_297
cepl_resourceselect_eq_true_298:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_300
    JMP cepl_resourceselect_if_end_299
cepl_resourceselect_eq_zero_true_300:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_299:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceselect_while_begin_301:
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_302
    LEA A0,cepl_resourceselect_array_answer
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_303
    MOV R0,#2
    MOV [A3+12],R0
cepl_resourceselect_if_end_303:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_301
cepl_resourceselect_while_end_302:
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_304
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_304:
    LEA A0,cepl_resourceselect_str_14
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_append_quoted
cepl_resourceselect_if_end_297:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_306
    JMP cepl_resourceselect_if_end_305
cepl_resourceselect_eq_true_306:
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_expression_boundary
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_308
    JMP cepl_resourceselect_if_end_307
cepl_resourceselect_eq_zero_true_308:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_307:
    MOV R0,#40
    CALL A2,cepl_resourceselect_fn_append_byte
    LEA A0,cepl_resourceselect_array_answer
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,#41
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_if_end_305:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_310
    JMP cepl_resourceselect_if_end_309
cepl_resourceselect_eq_true_310:
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_312
    JMP cepl_resourceselect_if_end_311
cepl_resourceselect_eq_zero_true_312:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_311:
    LEA A0,cepl_resourceselect_str_15
    CALL A2,cepl_resourceselect_fn_append_text
    LEA A0,cepl_resourceselect_array_answer
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_append_text
cepl_resourceselect_if_end_309:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_314
    JMP cepl_resourceselect_if_end_313
cepl_resourceselect_eq_true_314:
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_316
    JMP cepl_resourceselect_if_end_315
cepl_resourceselect_eq_zero_true_316:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_315:
    LEA A0,cepl_resourceselect_str_16
    CALL A2,cepl_resourceselect_fn_append_text
    LEA A0,cepl_resourceselect_array_answer
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_append_text
cepl_resourceselect_if_end_313:
    LEA A0,cepl_resourceselect_data_valid
    MOV R0,[A0]
cepl_resourceselect_fn_build_query_return_9:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_id_query:
    ADD A3,#-28
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    CALL A2,cepl_resourceselect_fn_prefix
    LEA A0,cepl_resourceselect_str_16
    CALL A2,cepl_resourceselect_fn_append_text
cepl_resourceselect_while_begin_317:
    MOV R0,[A3+16]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_318
    LEA A0,cepl_resourceselect_array_decplaces
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#12
    MOV [A0],A1
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_while_begin_319:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_321
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_322
cepl_resourceselect_u32_lt_heq_321:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_resourceselect_u32_lt_done_322:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_320
    MOV A0,A3
    ADD A0,#8
    ADD A3,#-4
    MOV R1,[A3+16]
    MOV R2,[A3+18]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    MOV R3,R2
    LT R3,R1
    SUB R0,R1
    MOV R2,[A0+2]
    MOV R1,[A3]
    SUB R2,R1
    SUB R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_319
cepl_resourceselect_while_end_320:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_323
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_323:
    MOV R0,[A3+16]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_325
    JMP cepl_resourceselect_if_end_324
cepl_resourceselect_eq_true_325:
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_324:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_327
    JMP cepl_resourceselect_if_end_326
cepl_resourceselect_eq_true_327:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#48
    MOV [A0],R0
    MOV R0,[A3+20]
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_if_end_326:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_317
cepl_resourceselect_while_end_318:
    LEA A0,cepl_resourceselect_data_valid
    MOV R0,[A0]
cepl_resourceselect_fn_id_query_return_10:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourceselect_fn_wait_reply:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_328
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_328:
cepl_resourceselect_while_begin_329:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceselect_event_bounded_331
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceselect_event_done_332
cepl_resourceselect_event_bounded_331:
    LEA A0,cepl_resourceselect_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceselect_abi_after_333
    JMP A1
cepl_resourceselect_abi_after_333:
cepl_resourceselect_event_done_332:
    LEA A1,cepl_resourceselect_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_op
    MOV [A1],R1
    LEA A1,cepl_resourceselect_data_len
    MOV [A1],R3
    LEA A1,cepl_resourceselect_data_io
    MOV [A1],R2
    LEA A0,cepl_resourceselect_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_334
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_334:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_336
    JMP cepl_resourceselect_if_end_335
cepl_resourceselect_eq_zero_true_336:
    LEA A0,cepl_resourceselect_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_338
    JMP cepl_resourceselect_if_end_337
cepl_resourceselect_eq_true_338:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_337:
cepl_resourceselect_if_end_335:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_341
    JMP cepl_resourceselect_if_else_339
cepl_resourceselect_eq_true_341:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourceselect_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourceselect_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourceselect_array_events
    SEARCH ACCEPT A0 R0 R1 R2
    LEA A1,cepl_resourceselect_data_accepted
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_340
cepl_resourceselect_if_else_339:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourceselect_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourceselect_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourceselect_array_events
    FILE ACCEPT A0 R0 R1 R2
    LEA A1,cepl_resourceselect_data_accepted
    MOV [A1],R0
cepl_resourceselect_if_end_340:
    LEA A0,cepl_resourceselect_data_accepted
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_343
    JMP cepl_resourceselect_if_end_342
cepl_resourceselect_eq_true_343:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_342:
    LEA A0,cepl_resourceselect_data_accepted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_345
    JMP cepl_resourceselect_if_end_344
cepl_resourceselect_eq_true_345:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_348
    JMP cepl_resourceselect_if_else_346
cepl_resourceselect_eq_true_348:
    SEARCH STATUS
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_347
cepl_resourceselect_if_else_346:
    FILE STATUS
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
cepl_resourceselect_if_end_347:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_349
    MOV R0,#5
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_349:
    MOV R0,#1
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_344:
    JMP cepl_resourceselect_while_begin_329
cepl_resourceselect_while_end_330:
    MOV R0,#0
cepl_resourceselect_fn_wait_reply_return_11:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceselect_fn_display_setup:
    ADD A3,#-16
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#8
    LEA A1,cepl_resourceselect_data_page_limit
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_detail_sub_page
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_detail_meta_page
    MOV [A1],R0
    MOV R0,#64
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_info_mode
    MOV [A1],R0
    MOV R0,#24
    LEA A1,cepl_resourceselect_data_type_limit
    MOV [A1],R0
    MOV R0,#64
    LEA A1,cepl_resourceselect_data_desc_limit
    MOV [A1],R0
    MOV R0,#24
    LEA A1,cepl_resourceselect_data_sub_limit
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_own_geometry
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_352
    JMP cepl_resourceselect_if_else_350
cepl_resourceselect_eq_true_352:
    LEA A0,cepl_resourceselect_data_host_cols
    MOV R0,[A0]
    MOV [A3+4],R0
    LEA A0,cepl_resourceselect_data_host_rows
    MOV R0,[A0]
    MOV [A3+8],R0
    JMP cepl_resourceselect_if_end_351
cepl_resourceselect_if_else_350:
    TERMINAL FORGET
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_355
    JMP cepl_resourceselect_if_else_353
cepl_resourceselect_eq_true_355:
    TERMINAL QUERY_UI
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_354
cepl_resourceselect_if_else_353:
    TERMINAL QUERY
    MOV [A3+12],R0
cepl_resourceselect_if_end_354:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_356
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    JMP cepl_resourceselect_fn_display_setup_return_12
cepl_resourceselect_if_end_356:
    TERMINAL COLUMNS
    MOV [A3+4],R0
    TERMINAL ROWS
    MOV [A3+8],R0
cepl_resourceselect_if_end_351:
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_358
    JMP cepl_resourceselect_if_end_357
cepl_resourceselect_eq_true_358:
    MOV R0,[A3+4]
    MOV R1,#80
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_359
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
cepl_resourceselect_if_end_359:
    MOV R0,[A3+8]
    MOV R1,#30
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_360
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
cepl_resourceselect_if_end_360:
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_362
    JMP cepl_resourceselect_if_end_361
cepl_resourceselect_eq_true_362:
    MOV R0,#0
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_363
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
cepl_resourceselect_if_end_363:
cepl_resourceselect_if_end_361:
cepl_resourceselect_if_end_357:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_cols_ui
    MOV [A1],R0
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_rows_ui
    MOV [A1],R0
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_wide
    MOV [A1],R0
    MOV R0,#170
    LEA A1,cepl_resourceselect_data_wide
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_364
    MOV R0,#170
    LEA A1,cepl_resourceselect_data_wide
    MOV [A1],R0
cepl_resourceselect_if_end_364:
    LEA A0,cepl_resourceselect_data_wide
    MOV R0,[A0]
    ADD R0,#-4
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV R1,#80
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_365
    MOV R0,[A3+8]
    MOV R1,#16
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_366
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-6
    MOV [A0],R0
    MOV R0,#60
    LEA A1,cepl_resourceselect_data_row_budget
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_367
    MOV R0,#60
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
cepl_resourceselect_if_end_367:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_detail_sub_page
    MOV [A1],R0
cepl_resourceselect_while_begin_368:
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_369
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_detail_sub_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_368
cepl_resourceselect_while_end_369:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-6
    MOV [A0],R0
    MOV R0,#60
    LEA A1,cepl_resourceselect_data_row_budget
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_370
    MOV R0,#60
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
cepl_resourceselect_if_end_370:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_detail_meta_page
    MOV [A1],R0
cepl_resourceselect_while_begin_371:
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    MOV R1,#5
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_372
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-5
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_detail_meta_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_371
cepl_resourceselect_while_end_372:
cepl_resourceselect_if_end_366:
cepl_resourceselect_if_end_365:
    MOV R0,[A3+4]
    MOV R1,#64
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_373
    MOV R0,[A3+8]
    MOV R1,#20
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_374
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_info_mode
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,#80
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_375
    MOV R0,#50
    LEA A1,cepl_resourceselect_data_desc_limit
    MOV [A1],R0
    MOV R0,#18
    LEA A1,cepl_resourceselect_data_sub_limit
    MOV [A1],R0
cepl_resourceselect_if_end_375:
    MOV R0,[A3+4]
    MOV R1,#120
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_376
    MOV R0,#48
    LEA A1,cepl_resourceselect_data_sub_limit
    MOV [A1],R0
    MOV R0,#48
    LEA A1,cepl_resourceselect_data_type_limit
    MOV [A1],R0
cepl_resourceselect_if_end_376:
cepl_resourceselect_if_end_374:
cepl_resourceselect_if_end_373:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_379
    JMP cepl_resourceselect_if_else_377
cepl_resourceselect_eq_true_379:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    LEA A1,cepl_resourceselect_data_type_limit
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-24
    MOV [A0],R0
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_380
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
cepl_resourceselect_if_end_380:
    JMP cepl_resourceselect_if_end_378
cepl_resourceselect_if_else_377:
    MOV R0,[A3+4]
    MOV R1,#20
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_381
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-16
    MOV [A0],R0
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_382
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
cepl_resourceselect_if_end_382:
cepl_resourceselect_if_end_381:
cepl_resourceselect_if_end_378:
    MOV R0,[A3+8]
    MOV R1,#10
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_383
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-8
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_386
    JMP cepl_resourceselect_if_else_384
cepl_resourceselect_eq_true_386:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
    MOV R0,#180
    LEA A1,cepl_resourceselect_data_row_budget
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_387
    MOV R0,#180
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
cepl_resourceselect_if_end_387:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_page_limit
    MOV [A1],R0
cepl_resourceselect_while_begin_388:
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_389
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_388
cepl_resourceselect_while_end_389:
    JMP cepl_resourceselect_if_end_385
cepl_resourceselect_if_else_384:
    MOV R0,#60
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_390
    MOV R0,#60
    MOV [A3+8],R0
cepl_resourceselect_if_end_390:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_page_limit
    MOV [A1],R0
cepl_resourceselect_if_end_385:
cepl_resourceselect_if_end_383:
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_392
    JMP cepl_resourceselect_if_end_391
cepl_resourceselect_eq_true_392:
    MOV R0,#12
    LEA A1,cepl_resourceselect_data_page_limit
    MOV [A1],R0
cepl_resourceselect_if_end_391:
cepl_resourceselect_fn_display_setup_return_12:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_fetch:
    ADD A3,#-16
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_querybuf
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    ADD A3,#-16
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_resourceselect_data_cursor
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R1,[A2]
    SEARCH QUERY_VIEW A0 A1 R0 R1
    ADD A3,#16
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_394
    JMP cepl_resourceselect_if_end_393
cepl_resourceselect_eq_zero_true_394:
    MOV R0,#0
    JMP cepl_resourceselect_fn_fetch_return_13
cepl_resourceselect_if_end_393:
    SEARCH COUNT
    LEA A1,cepl_resourceselect_data_cnt
    MOV [A1],R0
    SEARCH NEXT
    LEA A1,cepl_resourceselect_data_nextcursor
    MOV [A1],A0
cepl_resourceselect_while_begin_395:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_396
    MOV R0,[A3+8]
    SEARCH ID R0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#16
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_395
cepl_resourceselect_while_end_396:
    MOV R0,#1
cepl_resourceselect_fn_fetch_return_13:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_build_label:
    ADD A3,#-52
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV R0,#0
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
cepl_resourceselect_while_begin_397:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_398
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_399
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+44],R0
    MOV R0,[A3+44]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_403
    JMP cepl_resourceselect_if_else_401
cepl_resourceselect_eq_true_403:
    MOV R0,[A3]
    MOV [A3+4],R0
    JMP cepl_resourceselect_if_end_402
cepl_resourceselect_if_else_401:
    MOV R0,[A3+44]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_406
    JMP cepl_resourceselect_if_else_404
cepl_resourceselect_eq_true_406:
    MOV R0,[A3]
    MOV [A3+4],R0
    JMP cepl_resourceselect_if_end_405
cepl_resourceselect_if_else_404:
    MOV R0,[A3+44]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_407
    MOV R0,[A3+44]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_409
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceselect_if_end_409:
    MOV R0,[A3+44]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_411
    JMP cepl_resourceselect_if_end_410
cepl_resourceselect_eq_true_411:
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceselect_if_end_410:
    LEA A0,cepl_resourceselect_array_browse_label
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A3+44]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_408
cepl_resourceselect_if_else_407:
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+44]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_412
    MOV R0,#1
    MOV [A3+32],R0
    JMP cepl_resourceselect_if_end_413
cepl_resourceselect_if_else_412:
    MOV R0,[A3+44]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_414
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_415
cepl_resourceselect_if_else_414:
    MOV R0,[A3+44]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_416
    MOV R0,#2
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_417
cepl_resourceselect_if_else_416:
    MOV R0,[A3+44]
    MOV R1,#245
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_418
    MOV R0,#3
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_419
cepl_resourceselect_if_else_418:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_419:
cepl_resourceselect_if_end_417:
cepl_resourceselect_if_end_415:
cepl_resourceselect_if_end_413:
    MOV R0,[A3+12]
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,[A3]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_420
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_420:
    MOV R0,[A3+8]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_label_limit
    MOV R0,[A0]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_421
    LEA A0,cepl_resourceselect_array_browse_label
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,[A3+8]
    JMP cepl_resourceselect_fn_build_label_return_14
cepl_resourceselect_if_end_421:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV R0,[A3+44]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_423
    JMP cepl_resourceselect_if_end_422
cepl_resourceselect_eq_true_423:
    MOV R0,#160
    MOV [A3+36],R0
cepl_resourceselect_if_end_422:
    MOV R0,[A3+44]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_425
    JMP cepl_resourceselect_if_end_424
cepl_resourceselect_eq_true_425:
    MOV R0,#159
    MOV [A3+40],R0
cepl_resourceselect_if_end_424:
    MOV R0,[A3+44]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_427
    JMP cepl_resourceselect_if_end_426
cepl_resourceselect_eq_true_427:
    MOV R0,#144
    MOV [A3+36],R0
cepl_resourceselect_if_end_426:
    MOV R0,[A3+44]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_429
    JMP cepl_resourceselect_if_end_428
cepl_resourceselect_eq_true_429:
    MOV R0,#143
    MOV [A3+40],R0
cepl_resourceselect_if_end_428:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_431
    JMP cepl_resourceselect_if_end_430
cepl_resourceselect_eq_zero_true_431:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceselect_while_begin_432:
    MOV R0,[A3+28]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_433
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+28]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,[A3+36]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_434
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_434:
    MOV R0,[A3+40]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_435
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_435:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_432
cepl_resourceselect_while_end_433:
cepl_resourceselect_if_end_430:
    MOV R0,[A3+44]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_437
    JMP cepl_resourceselect_if_end_436
cepl_resourceselect_eq_true_437:
    MOV R0,[A3+48]
    MOV R1,#160
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_438
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_438:
cepl_resourceselect_if_end_436:
    MOV R0,[A3+44]
    MOV R1,#239
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_440
    JMP cepl_resourceselect_if_end_439
cepl_resourceselect_eq_true_440:
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_442
    JMP cepl_resourceselect_if_end_441
cepl_resourceselect_eq_true_442:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_444
    JMP cepl_resourceselect_if_end_443
cepl_resourceselect_eq_zero_true_444:
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,#187
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_446
    JMP cepl_resourceselect_if_end_445
cepl_resourceselect_eq_true_446:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,#191
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_448
    JMP cepl_resourceselect_if_end_447
cepl_resourceselect_eq_true_448:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_447:
cepl_resourceselect_if_end_445:
cepl_resourceselect_if_end_443:
cepl_resourceselect_if_end_441:
cepl_resourceselect_if_end_439:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_451
    JMP cepl_resourceselect_if_else_449
cepl_resourceselect_eq_true_451:
    LEA A0,cepl_resourceselect_array_browse_label
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,#63
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_450
cepl_resourceselect_if_else_449:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceselect_while_begin_452:
    MOV R0,[A3+28]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_453
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+28]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    LEA A0,cepl_resourceselect_array_browse_label
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A3+48]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_452
cepl_resourceselect_while_end_453:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
cepl_resourceselect_if_end_450:
cepl_resourceselect_if_end_408:
cepl_resourceselect_if_end_405:
cepl_resourceselect_if_end_402:
    JMP cepl_resourceselect_if_end_400
cepl_resourceselect_if_else_399:
    MOV R0,[A3]
    MOV [A3+4],R0
cepl_resourceselect_if_end_400:
    JMP cepl_resourceselect_while_begin_397
cepl_resourceselect_while_end_398:
    LEA A0,cepl_resourceselect_array_browse_label
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,[A3+8]
cepl_resourceselect_fn_build_label_return_14:
    ADD A3,#52
    RET A2
cepl_resourceselect_fn_print_name:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_name_deleted
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE NAME_GET A0
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_455
    JMP cepl_resourceselect_if_end_454
cepl_resourceselect_eq_zero_true_455:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_457
    JMP cepl_resourceselect_if_end_456
cepl_resourceselect_eq_true_457:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_459
    JMP cepl_resourceselect_if_end_458
cepl_resourceselect_eq_true_459:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_name_deleted
    MOV [A1],R0
    LEA A0,cepl_resourceselect_str_17
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_460
    JMP A1
cepl_resourceselect_abi_after_460:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_name_return_15
cepl_resourceselect_if_end_458:
cepl_resourceselect_if_end_456:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_name_return_15
cepl_resourceselect_if_end_454:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE NAME_DATA A0 R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_462
    JMP cepl_resourceselect_if_end_461
cepl_resourceselect_eq_true_462:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_name_return_15
cepl_resourceselect_if_end_461:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_465
    JMP cepl_resourceselect_if_else_463
cepl_resourceselect_eq_zero_true_465:
    LEA A0,cepl_resourceselect_str_18
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_466
    JMP A1
cepl_resourceselect_abi_after_466:
    JMP cepl_resourceselect_if_end_464
cepl_resourceselect_if_else_463:
    MOV R0,[A3+8]
    MOV [A3+12],R0
    MOV R0,[A3+8]
    CALL A2,cepl_resourceselect_fn_build_label
    MOV [A3+8],R0
    LEA A0,cepl_resourceselect_array_browse_label
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_467
    JMP A1
cepl_resourceselect_abi_after_467:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_469
    JMP cepl_resourceselect_if_end_468
cepl_resourceselect_eq_true_469:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_470
    LEA A0,cepl_resourceselect_str_19
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_471
    JMP A1
cepl_resourceselect_abi_after_471:
cepl_resourceselect_if_end_470:
cepl_resourceselect_if_end_468:
cepl_resourceselect_if_end_464:
    MOV R0,#1
cepl_resourceselect_fn_print_name_return_15:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_print_info_label:
    ADD A3,#-20
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_data_label_limit
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_build_label
    MOV [A3+16],R0
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_474
    JMP cepl_resourceselect_if_else_472
cepl_resourceselect_eq_zero_true_474:
    LEA A0,cepl_resourceselect_str_20
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_475
    JMP A1
cepl_resourceselect_abi_after_475:
    JMP cepl_resourceselect_if_end_473
cepl_resourceselect_if_else_472:
    LEA A0,cepl_resourceselect_array_browse_label
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_476
    JMP A1
cepl_resourceselect_abi_after_476:
cepl_resourceselect_if_end_473:
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_477
    LEA A0,cepl_resourceselect_str_19
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_478
    JMP A1
cepl_resourceselect_abi_after_478:
cepl_resourceselect_if_end_477:
cepl_resourceselect_fn_print_info_label_return_16:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_print_type:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_data_name_deleted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_480
    JMP cepl_resourceselect_if_end_479
cepl_resourceselect_eq_true_480:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_479:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_21
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET_TYPED A0 A1
    ADD A3,#8
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_483
    JMP cepl_resourceselect_if_else_481
cepl_resourceselect_eq_zero_true_483:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_484
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_484:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_485
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_485:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_482
cepl_resourceselect_if_else_481:
    FILE META_TYPE
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_487
    JMP cepl_resourceselect_if_end_486
cepl_resourceselect_eq_zero_true_487:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_489
    JMP cepl_resourceselect_if_end_488
cepl_resourceselect_eq_true_489:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_488:
    MOV R0,[A3+16]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_491
    JMP cepl_resourceselect_if_end_490
cepl_resourceselect_eq_true_491:
    LEA A0,cepl_resourceselect_array_rbuf
    LEA A1,cepl_resourceselect_str_3
cepl_resourceselect_text_cmp_492:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_493
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_495
cepl_resourceselect_text_cmp_less_494:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_496
cepl_resourceselect_text_cmp_greater_495:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_496
cepl_resourceselect_text_cmp_same_493:
    JZ R0,cepl_resourceselect_text_cmp_done_496
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_492
cepl_resourceselect_text_cmp_done_496:
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_498
    JMP cepl_resourceselect_if_end_497
cepl_resourceselect_eq_zero_true_498:
    LEA A0,cepl_resourceselect_str_22
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_499
    JMP A1
cepl_resourceselect_abi_after_499:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_497:
cepl_resourceselect_if_end_490:
cepl_resourceselect_if_end_486:
cepl_resourceselect_if_end_482:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_23
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET_TYPED A0 A1
    ADD A3,#8
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_501
    JMP cepl_resourceselect_if_end_500
cepl_resourceselect_eq_zero_true_501:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_502
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_502:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_503
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_503:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    LEA A0,cepl_resourceselect_str_24
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_504
    JMP A1
cepl_resourceselect_abi_after_504:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_500:
    FILE META_TYPE
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_505
    LEA A0,cepl_resourceselect_str_25
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_506
    JMP A1
cepl_resourceselect_abi_after_506:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_505:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_508
    JMP cepl_resourceselect_if_end_507
cepl_resourceselect_eq_true_508:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_507:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_510
    JMP cepl_resourceselect_if_end_509
cepl_resourceselect_eq_zero_true_510:
    LEA A0,cepl_resourceselect_str_26
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_511
    JMP A1
cepl_resourceselect_abi_after_511:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_509:
    LEA A0,cepl_resourceselect_str_27
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_512
    JMP A1
cepl_resourceselect_abi_after_512:
    MOV R0,[A3+16]
    LEA A0,cepl_resourceselect_data_type_limit
    MOV R1,[A0]
    CALL A2,cepl_resourceselect_fn_print_info_label
    LEA A0,cepl_resourceselect_str_28
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_513
    JMP A1
cepl_resourceselect_abi_after_513:
    MOV R0,#1
cepl_resourceselect_fn_print_type_return_17:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_print_info:
    ADD A3,#-32
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    LEA A0,cepl_resourceselect_str_29
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_514
    JMP A1
cepl_resourceselect_abi_after_514:
    LEA A0,cepl_resourceselect_data_name_deleted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_516
    JMP cepl_resourceselect_if_end_515
cepl_resourceselect_eq_true_516:
    LEA A0,cepl_resourceselect_str_30
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_517
    JMP A1
cepl_resourceselect_abi_after_517:
    LEA A0,cepl_resourceselect_str_31
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_518
    JMP A1
cepl_resourceselect_abi_after_518:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_515:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_32
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET_TYPED A0 A1
    ADD A3,#8
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_521
    JMP cepl_resourceselect_if_else_519
cepl_resourceselect_eq_zero_true_521:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_524
    JMP cepl_resourceselect_if_else_522
cepl_resourceselect_eq_true_524:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_527
    JMP cepl_resourceselect_if_else_525
cepl_resourceselect_eq_true_527:
    LEA A0,cepl_resourceselect_str_33
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_528
    JMP A1
cepl_resourceselect_abi_after_528:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_526
cepl_resourceselect_if_else_525:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_526:
    JMP cepl_resourceselect_if_end_523
cepl_resourceselect_if_else_522:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_523:
    JMP cepl_resourceselect_if_end_520
cepl_resourceselect_if_else_519:
    FILE META_TYPE
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_531
    JMP cepl_resourceselect_if_else_529
cepl_resourceselect_eq_zero_true_531:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_533
    JMP cepl_resourceselect_if_end_532
cepl_resourceselect_eq_true_533:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_532:
    MOV R0,[A3+12]
    LEA A0,cepl_resourceselect_data_desc_limit
    MOV R1,[A0]
    CALL A2,cepl_resourceselect_fn_print_info_label
    JMP cepl_resourceselect_if_end_530
cepl_resourceselect_if_else_529:
    LEA A0,cepl_resourceselect_str_34
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_534
    JMP A1
cepl_resourceselect_abi_after_534:
cepl_resourceselect_if_end_530:
cepl_resourceselect_if_end_520:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_535
    JMP A1
cepl_resourceselect_abi_after_535:
    LEA A0,cepl_resourceselect_str_35
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_536
    JMP A1
cepl_resourceselect_abi_after_536:
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV R3,#2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    LEA A0,cepl_resourceselect_str_36
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE SUBJECT_LIST A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_538
    JMP cepl_resourceselect_if_end_537
cepl_resourceselect_eq_zero_true_538:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_540
    JMP cepl_resourceselect_if_end_539
cepl_resourceselect_eq_true_540:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_542
    JMP cepl_resourceselect_if_end_541
cepl_resourceselect_eq_true_542:
    LEA A0,cepl_resourceselect_str_37
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_543
    JMP A1
cepl_resourceselect_abi_after_543:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_541:
cepl_resourceselect_if_end_539:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_537:
    FILE SUBJECT_COUNT
    MOV [A3+20],R0
    FILE SUBJECT_MORE
    MOV [A3+24],R0
    MOV R0,#2
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_544
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_544:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_547
    JMP cepl_resourceselect_if_else_545
cepl_resourceselect_eq_zero_true_547:
    LEA A0,cepl_resourceselect_str_38
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_548
    JMP A1
cepl_resourceselect_abi_after_548:
    JMP cepl_resourceselect_if_end_546
cepl_resourceselect_if_else_545:
cepl_resourceselect_while_begin_549:
    MOV R0,[A3+28]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_550
    MOV R0,[A3+28]
    JZ R0,cepl_resourceselect_if_end_551
    LEA A0,cepl_resourceselect_str_39
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_552
    JMP A1
cepl_resourceselect_abi_after_552:
cepl_resourceselect_if_end_551:
    MOV R0,[A3+28]
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_554
    JMP cepl_resourceselect_if_end_553
cepl_resourceselect_eq_true_554:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_553:
    MOV R0,[A3+12]
    LEA A0,cepl_resourceselect_data_sub_limit
    MOV R1,[A0]
    CALL A2,cepl_resourceselect_fn_print_info_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_549
cepl_resourceselect_while_end_550:
cepl_resourceselect_if_end_546:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_if_end_555
    LEA A0,cepl_resourceselect_str_40
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_556
    JMP A1
cepl_resourceselect_abi_after_556:
cepl_resourceselect_if_end_555:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_557
    JMP A1
cepl_resourceselect_abi_after_557:
    MOV R0,#1
cepl_resourceselect_fn_print_info_return_18:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_resourceselect_fn_detail_text:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_559
    JMP cepl_resourceselect_if_end_558
cepl_resourceselect_eq_zero_true_559:
    LEA A0,cepl_resourceselect_str_41
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_560
    JMP A1
cepl_resourceselect_abi_after_560:
    JMP cepl_resourceselect_fn_detail_text_return_19
cepl_resourceselect_if_end_558:
cepl_resourceselect_while_begin_561:
    MOV R0,[A3+8]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_562
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_563
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,#63
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
cepl_resourceselect_if_end_563:
    MOV R0,[A3+12]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_565
    JMP cepl_resourceselect_if_end_564
cepl_resourceselect_eq_true_565:
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,#63
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
cepl_resourceselect_if_end_564:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_561
cepl_resourceselect_while_end_562:
    LEA A0,cepl_resourceselect_data_label_limit
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV R0,#64
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
cepl_resourceselect_while_begin_566:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_while_end_567
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_build_label
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_array_browse_label
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_568
    JMP A1
cepl_resourceselect_abi_after_568:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_569
    JMP A1
cepl_resourceselect_abi_after_569:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_571
    JMP cepl_resourceselect_if_end_570
cepl_resourceselect_eq_zero_true_571:
    MOV R0,[A3+28]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
    JMP cepl_resourceselect_fn_detail_text_return_19
cepl_resourceselect_if_end_570:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+16]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,[A3+16]
    MOV [A3+24],R0
cepl_resourceselect_while_begin_572:
    MOV R0,[A3+8]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_573
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+24]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    LEA A0,cepl_resourceselect_array_rbuf
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A3+12]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_572
cepl_resourceselect_while_end_573:
    JMP cepl_resourceselect_while_begin_566
cepl_resourceselect_while_end_567:
    MOV R0,[A3+28]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
cepl_resourceselect_fn_detail_text_return_19:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_resourceselect_fn_detail_missing:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_575
    JMP cepl_resourceselect_if_end_574
cepl_resourceselect_eq_true_575:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_577
    JMP cepl_resourceselect_if_end_576
cepl_resourceselect_eq_true_577:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_missing_return_20
cepl_resourceselect_if_end_576:
cepl_resourceselect_if_end_574:
    MOV R0,#0
cepl_resourceselect_fn_detail_missing_return_20:
    RET A2
cepl_resourceselect_fn_detail_meta:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET_TYPED A0 A1
    ADD A3,#8
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_579
    JMP cepl_resourceselect_if_end_578
cepl_resourceselect_eq_zero_true_579:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_581
    JMP cepl_resourceselect_if_end_580
cepl_resourceselect_eq_true_581:
    LEA A0,cepl_resourceselect_str_42
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_582
    JMP A1
cepl_resourceselect_abi_after_582:
cepl_resourceselect_if_end_580:
    MOV R0,[A3+12]
    JMP cepl_resourceselect_fn_detail_meta_return_21
cepl_resourceselect_if_end_578:
    FILE META_TYPE
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_584
    JMP cepl_resourceselect_if_end_583
cepl_resourceselect_eq_true_584:
    LEA A0,cepl_resourceselect_str_43
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_585
    JMP A1
cepl_resourceselect_abi_after_585:
cepl_resourceselect_if_end_583:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_587
    JMP cepl_resourceselect_if_end_586
cepl_resourceselect_eq_true_587:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_meta_return_21
cepl_resourceselect_if_end_586:
    MOV R0,[A3+20]
    CALL A2,cepl_resourceselect_fn_detail_text
    MOV R0,#1
cepl_resourceselect_fn_detail_meta_return_21:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_detail_list:
    ADD A3,#-48
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+40],R0
    MOV R0,#1
    MOV [A3+44],R0
    LEA A0,cepl_resourceselect_data_detail_sub_page
    MOV R0,[A0]
    MOV [A3+44],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_589
    JMP cepl_resourceselect_if_end_588
cepl_resourceselect_eq_true_589:
    LEA A0,cepl_resourceselect_data_detail_meta_page
    MOV R0,[A0]
    MOV [A3+44],R0
cepl_resourceselect_if_end_588:
    LEA A0,cepl_resourceselect_array_detail_cursor
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_detail_cursor
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
cepl_resourceselect_while_begin_590:
    MOV R0,[A3+40]
    JZ R0,cepl_resourceselect_eq_zero_true_593
    JMP cepl_resourceselect_if_end_592
cepl_resourceselect_eq_zero_true_593:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_596
    JMP cepl_resourceselect_if_else_594
cepl_resourceselect_eq_zero_true_596:
    LEA A0,cepl_resourceselect_str_44
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_597
    JMP A1
cepl_resourceselect_abi_after_597:
    JMP cepl_resourceselect_if_end_595
cepl_resourceselect_if_else_594:
    LEA A0,cepl_resourceselect_str_45
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_598
    JMP A1
cepl_resourceselect_abi_after_598:
cepl_resourceselect_if_end_595:
cepl_resourceselect_if_end_592:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_601
    JMP cepl_resourceselect_if_else_599
cepl_resourceselect_eq_zero_true_601:
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV R3,#1
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE SUBJECT_LIST A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_600
cepl_resourceselect_if_else_599:
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV R3,#1
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE META_LIST A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_600:
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_603
    JMP cepl_resourceselect_if_end_602
cepl_resourceselect_eq_zero_true_603:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_605
    JMP cepl_resourceselect_if_end_604
cepl_resourceselect_eq_true_605:
    LEA A0,cepl_resourceselect_str_37
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_606
    JMP A1
cepl_resourceselect_abi_after_606:
cepl_resourceselect_if_end_604:
    MOV R0,[A3+12]
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_602:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_609
    JMP cepl_resourceselect_if_else_607
cepl_resourceselect_eq_zero_true_609:
    FILE SUBJECT_COUNT
    MOV [A3+20],R0
    FILE SUBJECT_MORE
    MOV [A3+24],R0
    JMP cepl_resourceselect_if_end_608
cepl_resourceselect_if_else_607:
    FILE KEY_COUNT
    MOV [A3+20],R0
    FILE KEY_MORE
    MOV [A3+24],R0
cepl_resourceselect_if_end_608:
    MOV R0,#1
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_610
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_610:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_612
    JMP cepl_resourceselect_if_end_611
cepl_resourceselect_eq_zero_true_612:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_if_end_613
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_613:
    LEA A0,cepl_resourceselect_str_46
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_614
    JMP A1
cepl_resourceselect_abi_after_614:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_611:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_617
    JMP cepl_resourceselect_if_else_615
cepl_resourceselect_eq_zero_true_617:
    MOV R0,#0
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_616
cepl_resourceselect_if_else_615:
    MOV R0,#0
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE KEY_DATA R0 A0 R1
    MOV [A3+16],R0
cepl_resourceselect_if_end_616:
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_619
    JMP cepl_resourceselect_if_end_618
cepl_resourceselect_eq_true_619:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_618:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_621
    JMP cepl_resourceselect_if_end_620
cepl_resourceselect_eq_zero_true_621:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_620:
    LEA A0,cepl_resourceselect_array_rbuf
    LEA A1,cepl_resourceselect_array_detail_cursor
    MOV R3,#80
cepl_resourceselect_text_cmp_pair_627:
    MOV R0,[A0]
    MOV R1,[A1]
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_pair_equal_628
    JMP cepl_resourceselect_text_cmp_622
cepl_resourceselect_text_cmp_pair_equal_628:
    MOV R2,#0x00FF
    NAND R2,R0
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_cmp_pair_zero_629
    SUB R0,R2
    JZ R0,cepl_resourceselect_text_cmp_pair_zero_629
    ADD A0,#2
    ADD A1,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_cmp_622
    JMP cepl_resourceselect_text_cmp_pair_627
cepl_resourceselect_text_cmp_pair_zero_629:
    MOV R0,#0
    JMP cepl_resourceselect_text_cmp_done_626
cepl_resourceselect_text_cmp_622:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_623
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_625
cepl_resourceselect_text_cmp_less_624:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_626
cepl_resourceselect_text_cmp_greater_625:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_626
cepl_resourceselect_text_cmp_same_623:
    JZ R0,cepl_resourceselect_text_cmp_done_626
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_622
cepl_resourceselect_text_cmp_done_626:
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_631
    JMP cepl_resourceselect_if_end_630
cepl_resourceselect_eq_zero_true_631:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_630:
    LEA A0,cepl_resourceselect_array_detail_cursor
    LEA A1,cepl_resourceselect_array_rbuf
    MOV R3,#161
    JZ R3,cepl_resourceselect_text_copy_trunc_635
cepl_resourceselect_text_copy_632:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_633
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_634
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_632
cepl_resourceselect_text_copy_last_633:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_634
    JMP cepl_resourceselect_text_copy_trunc_635
cepl_resourceselect_text_copy_fit_634:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_636
cepl_resourceselect_text_copy_trunc_635:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_636:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_637
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_637:
    MOV R0,[A3+16]
    CALL A2,cepl_resourceselect_fn_detail_text
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_639
    JMP cepl_resourceselect_if_end_638
cepl_resourceselect_eq_true_639:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_detail_meta
    ADD A3,#8
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_641
    JMP cepl_resourceselect_if_end_640
cepl_resourceselect_eq_zero_true_641:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_640:
cepl_resourceselect_if_end_638:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_eq_zero_true_643
    JMP cepl_resourceselect_if_end_642
cepl_resourceselect_eq_zero_true_643:
    LEA A0,cepl_resourceselect_str_47
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_644
    JMP A1
cepl_resourceselect_abi_after_644:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_642:
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+44]
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_646
    JMP cepl_resourceselect_if_end_645
cepl_resourceselect_eq_true_646:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceselect_while_begin_647:
    MOV R0,[A3+28]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_while_end_648
    LEA A0,cepl_resourceselect_str_48
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_649
    JMP A1
cepl_resourceselect_abi_after_649:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_651
    JMP cepl_resourceselect_if_end_650
cepl_resourceselect_eq_true_651:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_650:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_654:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_653
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_653
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_652
    JMP cepl_resourceselect_text_len_pair_654
cepl_resourceselect_text_len_652:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_653
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_652
cepl_resourceselect_text_len_done_653:
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_656
    JMP cepl_resourceselect_if_end_655
cepl_resourceselect_eq_zero_true_656:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_658
    JMP cepl_resourceselect_if_end_657
cepl_resourceselect_eq_true_658:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_659
    MOV R0,#122
    MOV R1,[A3+28]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_660
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_660:
cepl_resourceselect_if_end_659:
    MOV R0,[A3+28]
    MOV R1,#66
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_662
    JMP cepl_resourceselect_if_end_661
cepl_resourceselect_eq_true_662:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_661:
cepl_resourceselect_if_end_657:
cepl_resourceselect_if_end_655:
    JMP cepl_resourceselect_while_begin_647
cepl_resourceselect_while_end_648:
    MOV R0,#0
    MOV [A3+40],R0
cepl_resourceselect_if_end_645:
    JMP cepl_resourceselect_while_begin_590
cepl_resourceselect_while_end_591:
    MOV R0,#1
cepl_resourceselect_fn_detail_list_return_22:
    MOV A2,[A3]
    ADD A3,#48
    RET A2
cepl_resourceselect_fn_detail_card:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_str_49
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_663
    JMP A1
cepl_resourceselect_abi_after_663:
    LEA A0,cepl_resourceselect_str_50
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_664
    JMP A1
cepl_resourceselect_abi_after_664:
    MOV R1,#10
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_665
    JMP A1
cepl_resourceselect_abi_after_665:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_666
    JMP A1
cepl_resourceselect_abi_after_666:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE NAME_GET A0
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_668
    JMP cepl_resourceselect_if_end_667
cepl_resourceselect_eq_zero_true_668:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_670
    JMP cepl_resourceselect_if_end_669
cepl_resourceselect_eq_true_670:
    LEA A0,cepl_resourceselect_str_51
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_671
    JMP A1
cepl_resourceselect_abi_after_671:
cepl_resourceselect_if_end_669:
    MOV R0,[A3+8]
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_667:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE NAME_DATA A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_673
    JMP cepl_resourceselect_if_end_672
cepl_resourceselect_eq_true_673:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_672:
    LEA A0,cepl_resourceselect_str_52
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_674
    JMP A1
cepl_resourceselect_abi_after_674:
    MOV R0,[A3+16]
    CALL A2,cepl_resourceselect_fn_detail_text
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE STAT A0
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_676
    JMP cepl_resourceselect_if_end_675
cepl_resourceselect_eq_zero_true_676:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_678
    JMP cepl_resourceselect_if_end_677
cepl_resourceselect_eq_true_678:
    LEA A0,cepl_resourceselect_str_51
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_679
    JMP A1
cepl_resourceselect_abi_after_679:
cepl_resourceselect_if_end_677:
    MOV R0,[A3+8]
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_675:
    FILE SIZE
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_53
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_680
    JMP A1
cepl_resourceselect_abi_after_680:
    MOV R1,#10
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_681
    JMP A1
cepl_resourceselect_abi_after_681:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_682
    JMP A1
cepl_resourceselect_abi_after_682:
    LEA A0,cepl_resourceselect_str_54
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_683
    JMP A1
cepl_resourceselect_abi_after_683:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_21
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_detail_meta
    ADD A3,#8
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_685
    JMP cepl_resourceselect_if_end_684
cepl_resourceselect_eq_zero_true_685:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_684:
    LEA A0,cepl_resourceselect_str_55
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_686
    JMP A1
cepl_resourceselect_abi_after_686:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_23
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_detail_meta
    ADD A3,#8
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_688
    JMP cepl_resourceselect_if_end_687
cepl_resourceselect_eq_zero_true_688:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_687:
    LEA A0,cepl_resourceselect_str_56
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_689
    JMP A1
cepl_resourceselect_abi_after_689:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_57
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_detail_meta
    ADD A3,#8
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_691
    JMP cepl_resourceselect_if_end_690
cepl_resourceselect_eq_zero_true_691:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_690:
    LEA A0,cepl_resourceselect_str_58
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_692
    JMP A1
cepl_resourceselect_abi_after_692:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_32
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_detail_meta
    ADD A3,#8
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_694
    JMP cepl_resourceselect_if_end_693
cepl_resourceselect_eq_zero_true_694:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_693:
    LEA A0,cepl_resourceselect_str_59
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_695
    JMP A1
cepl_resourceselect_abi_after_695:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_60
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_detail_meta
    ADD A3,#8
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_697
    JMP cepl_resourceselect_if_end_696
cepl_resourceselect_eq_zero_true_697:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_696:
    LEA A0,cepl_resourceselect_str_61
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_698
    JMP A1
cepl_resourceselect_abi_after_698:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_62
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_detail_meta
    ADD A3,#8
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_700
    JMP cepl_resourceselect_if_end_699
cepl_resourceselect_eq_zero_true_700:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_699:
cepl_resourceselect_while_begin_701:
    LEA A0,cepl_resourceselect_str_63
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_703
    JMP A1
cepl_resourceselect_abi_after_703:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_705
    JMP cepl_resourceselect_if_end_704
cepl_resourceselect_eq_true_705:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_704:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_708:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_707
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_707
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_706
    JMP cepl_resourceselect_text_len_pair_708
cepl_resourceselect_text_len_706:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_707
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_706
cepl_resourceselect_text_len_done_707:
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_710
    JMP cepl_resourceselect_if_end_709
cepl_resourceselect_eq_zero_true_710:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_712
    JMP cepl_resourceselect_if_end_711
cepl_resourceselect_eq_true_712:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_713
    MOV R0,#122
    MOV R1,[A3+20]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_714
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_714:
cepl_resourceselect_if_end_713:
    MOV R0,[A3+20]
    MOV R1,#66
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_716
    JMP cepl_resourceselect_if_end_715
cepl_resourceselect_eq_true_716:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_715:
    MOV R0,[A3+20]
    MOV R1,#83
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_718
    JMP cepl_resourceselect_if_end_717
cepl_resourceselect_eq_true_718:
    MOV R0,#0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_detail_list
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_720
    JMP cepl_resourceselect_if_end_719
cepl_resourceselect_eq_zero_true_720:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_719:
cepl_resourceselect_if_end_717:
    MOV R0,[A3+20]
    MOV R1,#77
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_722
    JMP cepl_resourceselect_if_end_721
cepl_resourceselect_eq_true_722:
    MOV R0,#1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_detail_list
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_724
    JMP cepl_resourceselect_if_end_723
cepl_resourceselect_eq_zero_true_724:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_723:
cepl_resourceselect_if_end_721:
cepl_resourceselect_if_end_711:
cepl_resourceselect_if_end_709:
    JMP cepl_resourceselect_while_begin_701
cepl_resourceselect_while_end_702:
    MOV R0,#1
cepl_resourceselect_fn_detail_card_return_23:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_at_slot:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV A1,#ABI_MUL
    LEA A2,cepl_resourceselect_abi_after_725
    JMP A1
cepl_resourceselect_abi_after_725:
    MOV [A3+8],R0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_726
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_727
cepl_resourceselect_addr_u16_low_726:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_727:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
cepl_resourceselect_fn_at_slot_return_24:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_copy_str:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_array_tempbuf
    MOV A1,A3
    ADD A1,#8
    MOV A1,[A1]
    MOV R3,#180
    JZ R3,cepl_resourceselect_text_copy_trunc_731
cepl_resourceselect_text_copy_728:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_729
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_730
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_728
cepl_resourceselect_text_copy_last_729:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_730
    JMP cepl_resourceselect_text_copy_trunc_731
cepl_resourceselect_text_copy_fit_730:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_732
cepl_resourceselect_text_copy_trunc_731:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_732:
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_array_tempbuf
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
cepl_resourceselect_while_begin_733:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_while_end_734
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+12]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    JMP cepl_resourceselect_while_begin_733
cepl_resourceselect_while_end_734:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,#0
    MOV [A0],R0
cepl_resourceselect_fn_copy_str_return_25:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_write_num:
    ADD A3,#-32
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceselect_while_begin_735:
    MOV R0,[A3+16]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_736
    LEA A0,cepl_resourceselect_array_decplaces
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#12
    MOV [A0],A1
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_while_begin_737:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_739
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_740
cepl_resourceselect_u32_lt_heq_739:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_resourceselect_u32_lt_done_740:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_738
    MOV A0,A3
    ADD A0,#8
    ADD A3,#-4
    MOV R1,[A3+16]
    MOV R2,[A3+18]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    MOV R3,R2
    LT R3,R1
    SUB R0,R1
    MOV R2,[A0+2]
    MOV R1,[A3]
    SUB R2,R1
    SUB R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_737
cepl_resourceselect_while_end_738:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_741
    MOV R0,#1
    MOV [A3+28],R0
cepl_resourceselect_if_end_741:
    MOV R0,[A3+16]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_743
    JMP cepl_resourceselect_if_end_742
cepl_resourceselect_eq_true_743:
    MOV R0,#1
    MOV [A3+28],R0
cepl_resourceselect_if_end_742:
    MOV R0,[A3+28]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_745
    JMP cepl_resourceselect_if_end_744
cepl_resourceselect_eq_true_745:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#48
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_tempbuf
    MOV R0,[A3+20]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_resourceselect_array_tempbuf
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+24]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_resourceselect_if_end_744:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_735
cepl_resourceselect_while_end_736:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,#0
    MOV [A0],R0
cepl_resourceselect_fn_write_num_return_26:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_resourceselect_fn_open_form:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_resourceselect_data_cols_ui
    MOV R0,[A0]
    LEA A0,cepl_resourceselect_data_rows_ui
    MOV R1,[A0]
    FORM BEGIN_UI R0 R1
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_747
    JMP cepl_resourceselect_if_end_746
cepl_resourceselect_eq_zero_true_747:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_opened
    MOV [A1],R0
    INPUT RESET
cepl_resourceselect_if_end_746:
cepl_resourceselect_fn_open_form_return_27:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourceselect_fn_end_form:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_resourceselect_data_opened
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_749
    JMP cepl_resourceselect_if_end_748
cepl_resourceselect_eq_true_749:
    FORM CLOSE
    MOV [A3+8],R0
    INPUT RESET
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_opened
    MOV [A1],R0
cepl_resourceselect_if_end_748:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_if_end_750
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_750:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_751
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_end_form_return_28
cepl_resourceselect_if_end_751:
    MOV R0,[A3+4]
cepl_resourceselect_fn_end_form_return_28:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_add_label:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
    MOV A2,A3
    ADD A2,#20
    MOV [A2],A0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_753
    JMP cepl_resourceselect_if_end_752
cepl_resourceselect_eq_zero_true_753:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,[A3+12]
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_755
    JMP cepl_resourceselect_if_end_754
cepl_resourceselect_eq_zero_true_755:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_754:
cepl_resourceselect_if_end_752:
cepl_resourceselect_fn_add_label_return_29:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_add_field:
    ADD A3,#-20
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV [A3+16],R2
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_757
    JMP cepl_resourceselect_if_end_756
cepl_resourceselect_eq_zero_true_757:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    FORM FIELD R0 R1 R2 R3
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_759
    JMP cepl_resourceselect_if_end_758
cepl_resourceselect_eq_zero_true_759:
    MOV R0,[A3+4]
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FORM BIND R0 A0 R1
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_758:
cepl_resourceselect_if_end_756:
cepl_resourceselect_fn_add_field_return_30:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_event_step:
    ADD A3,#-28
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_textchar
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_760
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_760:
    FORM PAINT
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_761
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_761:
cepl_resourceselect_while_begin_762:
    MOV R0,#255
    LEA A0,cepl_resourceselect_array_events
    TERMINAL POLL_UI A0 R0
    LEA A1,cepl_resourceselect_data_len
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_766
    JMP cepl_resourceselect_if_else_764
cepl_resourceselect_eq_true_766:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceselect_event_bounded_767
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceselect_event_done_768
cepl_resourceselect_event_bounded_767:
    LEA A0,cepl_resourceselect_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceselect_abi_after_769
    JMP A1
cepl_resourceselect_abi_after_769:
cepl_resourceselect_event_done_768:
    LEA A1,cepl_resourceselect_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_op
    MOV [A1],R1
    LEA A1,cepl_resourceselect_data_len
    MOV [A1],R3
    LEA A1,cepl_resourceselect_data_io
    MOV [A1],R2
    JMP cepl_resourceselect_if_end_765
cepl_resourceselect_if_else_764:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_io
    MOV [A1],R0
    TERMINAL UI_ENDPOINT
    LEA A1,cepl_resourceselect_data_ep
    MOV [A1],R0
    TERMINAL UI_OPCODE
    LEA A1,cepl_resourceselect_data_op
    MOV [A1],R0
cepl_resourceselect_if_end_765:
    LEA A0,cepl_resourceselect_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_770
    MOV R0,#8
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_770:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_773
    JMP cepl_resourceselect_if_else_771
cepl_resourceselect_eq_zero_true_773:
    LEA A0,cepl_resourceselect_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_775
    JMP cepl_resourceselect_if_end_774
cepl_resourceselect_eq_true_775:
    MOV R0,#8
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_774:
    JMP cepl_resourceselect_if_end_772
cepl_resourceselect_if_else_771:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_ep
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_776
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_778
    JMP cepl_resourceselect_if_end_777
cepl_resourceselect_eq_true_778:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_780
    JMP cepl_resourceselect_if_end_779
cepl_resourceselect_eq_true_780:
    LEA A0,cepl_resourceselect_data_op
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_782
    JMP cepl_resourceselect_if_end_781
cepl_resourceselect_eq_true_782:
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_783
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_events
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_785
    JMP cepl_resourceselect_if_end_784
cepl_resourceselect_eq_true_785:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceselect_data_len
    MOV [A1],R0
    MOV R0,#1
    MOV [A3+24],R0
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_787
    JMP cepl_resourceselect_if_end_786
cepl_resourceselect_eq_zero_true_787:
    MOV R0,#40
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_786:
cepl_resourceselect_if_end_784:
cepl_resourceselect_if_end_783:
cepl_resourceselect_if_end_781:
cepl_resourceselect_if_end_779:
cepl_resourceselect_if_end_777:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourceselect_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourceselect_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourceselect_array_events
    INPUT DECODE R0 R1 A0 R2
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_789
    JMP cepl_resourceselect_if_end_788
cepl_resourceselect_eq_zero_true_789:
    INPUT KIND
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_791
    JMP cepl_resourceselect_if_end_790
cepl_resourceselect_eq_true_791:
    INPUT KEY
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
cepl_resourceselect_if_end_790:
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_793
    JMP cepl_resourceselect_if_end_792
cepl_resourceselect_eq_true_793:
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_795
    JMP cepl_resourceselect_if_end_794
cepl_resourceselect_eq_true_795:
    LEA A0,cepl_resourceselect_array_events
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    LEA A1,cepl_resourceselect_data_textchar
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_796
    MOV R0,#122
    LEA A1,cepl_resourceselect_data_textchar
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_797
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_797:
cepl_resourceselect_if_end_796:
cepl_resourceselect_if_end_794:
cepl_resourceselect_if_end_792:
    FORM STEP
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_798
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_798:
    FORM ACTION
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_800
    JMP cepl_resourceselect_if_end_799
cepl_resourceselect_eq_true_800:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_802
    JMP cepl_resourceselect_if_end_801
cepl_resourceselect_eq_true_802:
    MOV R0,#40
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
cepl_resourceselect_if_end_801:
cepl_resourceselect_if_end_799:
    MOV R0,#1
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_788:
cepl_resourceselect_if_end_776:
cepl_resourceselect_if_end_772:
    JMP cepl_resourceselect_while_begin_762
cepl_resourceselect_while_end_763:
    MOV R0,#0
cepl_resourceselect_fn_event_step_return_31:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourceselect_fn_menu_row:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV R1,[A3+4]
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_803
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_804
cepl_resourceselect_addr_u16_low_803:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_804:
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_menu_ids
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#24
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,[A3+4]
    MOV R1,#40
    LEA A0,cepl_resourceselect_array_menu_names
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
cepl_resourceselect_fn_menu_row_return_32:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_nav_menu:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#1
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_mode
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_805
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_806
cepl_resourceselect_addr_u16_low_805:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_806:
    MOV [A1],A0
    CALL A2,cepl_resourceselect_fn_open_form
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_64
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,#2
    MOV R1,#14
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_65
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,#3
    MOV R1,#16
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_66
    CALL A2,cepl_resourceselect_fn_add_label
    ADD A3,#-8
    LEA A0,cepl_resourceselect_array_menu_names
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_67
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    MOV R0,#1
    LEA A0,cepl_resourceselect_str_68
    CALL A2,cepl_resourceselect_fn_menu_row
    MOV R0,#2
    LEA A0,cepl_resourceselect_str_69
    CALL A2,cepl_resourceselect_fn_menu_row
    MOV R0,#3
    LEA A0,cepl_resourceselect_str_70
    CALL A2,cepl_resourceselect_fn_menu_row
    MOV R0,#4
    LEA A0,cepl_resourceselect_str_71
    CALL A2,cepl_resourceselect_fn_menu_row
    MOV R0,#5
    LEA A0,cepl_resourceselect_str_72
    CALL A2,cepl_resourceselect_fn_menu_row
    MOV R0,#6
    LEA A0,cepl_resourceselect_str_73
    CALL A2,cepl_resourceselect_fn_menu_row
    MOV R0,#7
    LEA A0,cepl_resourceselect_str_74
    CALL A2,cepl_resourceselect_fn_menu_row
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_808
    JMP cepl_resourceselect_if_end_807
cepl_resourceselect_eq_zero_true_808:
    MOV R0,#7
    LISTVIEW INIT R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_807:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_810
    JMP cepl_resourceselect_if_end_809
cepl_resourceselect_eq_zero_true_810:
    MOV R0,#40
    MOV R1,#36
    MOV R2,#0
    LEA A0,cepl_resourceselect_array_menu_names
    LISTVIEW COLUMN A0 R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_809:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_812
    JMP cepl_resourceselect_if_end_811
cepl_resourceselect_eq_zero_true_812:
    ADD A3,#-16
    LEA A0,cepl_resourceselect_array_menu_ids
    MOV A2,A3
    MOV [A2],A0
    MOV R3,#7
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,#0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV A1,[A2]
    LISTVIEW PAGE A0 R0 R1 A1
    ADD A3,#16
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_811:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_814
    JMP cepl_resourceselect_if_end_813
cepl_resourceselect_eq_zero_true_814:
    MOV R0,#4
    MOV R1,#4
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_813:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_816
    JMP cepl_resourceselect_if_end_815
cepl_resourceselect_eq_zero_true_816:
    MOV R0,#4
    FORM START R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_815:
cepl_resourceselect_while_begin_817:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_819
    JMP cepl_resourceselect_while_end_818
cepl_resourceselect_eq_zero_true_819:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_event_step
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_821
    JMP cepl_resourceselect_if_end_820
cepl_resourceselect_eq_zero_true_821:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_menu_return_33
cepl_resourceselect_if_end_820:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_823
    JMP cepl_resourceselect_if_end_822
cepl_resourceselect_eq_true_823:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
cepl_resourceselect_if_end_822:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_825
    JMP cepl_resourceselect_if_end_824
cepl_resourceselect_eq_true_825:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_menu_return_33
cepl_resourceselect_if_end_824:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_827
    JMP cepl_resourceselect_if_end_826
cepl_resourceselect_eq_true_827:
    LISTVIEW INDEX
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JMP cepl_resourceselect_fn_nav_menu_return_33
cepl_resourceselect_if_end_826:
    JMP cepl_resourceselect_while_begin_817
cepl_resourceselect_while_end_818:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,#0
cepl_resourceselect_fn_nav_menu_return_33:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_read_id:
    ADD A3,#-20
    MOV [A3],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceselect_while_begin_828:
    MOV R0,[A3+12]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_829
    LEA A0,cepl_resourceselect_array_answer
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#-48
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#4
    ADD A3,#-4
    MOV R1,[A3+8]
    MOV R2,[A3+10]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#4
    ADD A3,#-4
    MOV R1,[A3+8]
    MOV R2,[A3+10]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#4
    ADD A3,#-4
    MOV R1,[A3+12]
    MOV R2,[A3+14]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#4
    ADD A3,#-4
    MOV R1,[A3+8]
    MOV R2,[A3+10]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_830
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_831
cepl_resourceselect_addr_u16_low_830:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_831:
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_828
cepl_resourceselect_while_end_829:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
cepl_resourceselect_fn_read_id_return_34:
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_query_form:
    ADD A3,#-52
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#161
    MOV [A3+32],R0
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#0
    MOV [A3+40],R0
    MOV R0,#0
    MOV [A3+44],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#48
    MOV [A1],A0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_833
    JMP cepl_resourceselect_if_end_832
cepl_resourceselect_eq_zero_true_833:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_resourceselect_array_metakey
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
cepl_resourceselect_if_end_832:
    LEA A0,cepl_resourceselect_str_75
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_76
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_835
    JMP cepl_resourceselect_if_end_834
cepl_resourceselect_eq_true_835:
    MOV R0,#129
    MOV [A3+32],R0
    LEA A0,cepl_resourceselect_str_77
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_78
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_834:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_837
    JMP cepl_resourceselect_if_end_836
cepl_resourceselect_eq_true_837:
    MOV R0,#129
    MOV [A3+32],R0
    MOV R0,#1
    MOV [A3+36],R0
    LEA A0,cepl_resourceselect_str_79
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_80
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_836:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_839
    JMP cepl_resourceselect_if_end_838
cepl_resourceselect_eq_true_839:
    MOV R0,#11
    MOV [A3+32],R0
    LEA A0,cepl_resourceselect_str_81
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_82
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_838:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_841
    JMP cepl_resourceselect_if_end_840
cepl_resourceselect_eq_true_841:
    MOV R0,#11
    MOV [A3+32],R0
    LEA A0,cepl_resourceselect_str_83
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_84
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_840:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_843
    JMP cepl_resourceselect_if_end_842
cepl_resourceselect_eq_true_843:
    LEA A0,cepl_resourceselect_str_85
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_86
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_842:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_845
    JMP cepl_resourceselect_if_end_844
cepl_resourceselect_eq_true_845:
    LEA A0,cepl_resourceselect_str_87
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_88
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_844:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_847
    JMP cepl_resourceselect_if_end_846
cepl_resourceselect_eq_true_847:
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#11
    MOV [A3+32],R0
    LEA A0,cepl_resourceselect_str_89
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_90
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_846:
    CALL A2,cepl_resourceselect_fn_open_form
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_850
    JMP cepl_resourceselect_if_else_848
cepl_resourceselect_eq_true_850:
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_91
    CALL A2,cepl_resourceselect_fn_add_label
    JMP cepl_resourceselect_if_end_849
cepl_resourceselect_if_else_848:
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_92
    CALL A2,cepl_resourceselect_fn_add_label
cepl_resourceselect_if_end_849:
    MOV R0,#2
    MOV R1,#4
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_field_id
    MOV [A1],R0
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_853
    JMP cepl_resourceselect_if_else_851
cepl_resourceselect_eq_true_853:
    MOV R0,#3
    MOV R1,#6
    MOV R2,#97
    LEA A0,cepl_resourceselect_array_metakey
    CALL A2,cepl_resourceselect_fn_add_field
    MOV R0,#4
    MOV R1,#9
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_93
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,#5
    MOV R1,#11
    MOV R2,[A3+32]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_add_field
    MOV R0,#6
    MOV R1,#18
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_94
    CALL A2,cepl_resourceselect_fn_add_label
    JMP cepl_resourceselect_if_end_852
cepl_resourceselect_if_else_851:
    MOV R0,#3
    MOV R1,#6
    MOV R2,[A3+32]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_add_field
    MOV R0,#6
    MOV R1,#18
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_95
    CALL A2,cepl_resourceselect_fn_add_label
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_855
    JMP cepl_resourceselect_if_end_854
cepl_resourceselect_eq_zero_true_855:
    MOV R0,#1
    FORM POLICY R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_854:
cepl_resourceselect_if_end_852:
    MOV R0,#7
    MOV R1,#14
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_858
    JMP cepl_resourceselect_if_else_856
cepl_resourceselect_eq_true_858:
    MOV R0,#8
    MOV R1,#16
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_96
    CALL A2,cepl_resourceselect_fn_add_label
    JMP cepl_resourceselect_if_end_857
cepl_resourceselect_if_else_856:
    MOV R0,#8
    MOV R1,#16
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_36
    CALL A2,cepl_resourceselect_fn_add_label
cepl_resourceselect_if_end_857:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_860
    JMP cepl_resourceselect_if_end_859
cepl_resourceselect_eq_zero_true_860:
    MOV R0,#3
    FORM START R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_859:
cepl_resourceselect_while_begin_861:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_863
    JMP cepl_resourceselect_while_end_862
cepl_resourceselect_eq_zero_true_863:
    LEA A0,cepl_resourceselect_data_field_id
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_event_step
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_865
    JMP cepl_resourceselect_if_end_864
cepl_resourceselect_eq_zero_true_865:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+20],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_query_form_return_35
cepl_resourceselect_if_end_864:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_867
    JMP cepl_resourceselect_if_end_866
cepl_resourceselect_eq_true_867:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_869
    JMP cepl_resourceselect_if_end_868
cepl_resourceselect_eq_zero_true_869:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
cepl_resourceselect_if_end_868:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+20],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_query_form_return_35
cepl_resourceselect_if_end_866:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_871
    JMP cepl_resourceselect_if_end_870
cepl_resourceselect_eq_true_871:
    FORM SOURCE
    LEA A1,cepl_resourceselect_data_field_id
    MOV [A1],R0
cepl_resourceselect_if_end_870:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_873
    JMP cepl_resourceselect_if_end_872
cepl_resourceselect_eq_true_873:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_36
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_872:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_875
    JMP cepl_resourceselect_if_end_874
cepl_resourceselect_eq_true_875:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_97
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_874:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_877
    JMP cepl_resourceselect_if_end_876
cepl_resourceselect_eq_true_877:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_98
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_876:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#88
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_879
    JMP cepl_resourceselect_if_end_878
cepl_resourceselect_eq_true_879:
    MOV R0,#40
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
cepl_resourceselect_if_end_878:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_881
    JMP cepl_resourceselect_if_end_880
cepl_resourceselect_eq_true_881:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_883
    JMP cepl_resourceselect_if_end_882
cepl_resourceselect_eq_true_883:
    MOV R0,[A3+40]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_885
    JMP cepl_resourceselect_if_end_884
cepl_resourceselect_eq_true_885:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
    MOV R0,#5
    LEA A1,cepl_resourceselect_data_field_id
    MOV [A1],R0
    MOV R0,#5
    FORM FOCUS R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_884:
cepl_resourceselect_if_end_882:
cepl_resourceselect_if_end_880:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_887
    JMP cepl_resourceselect_if_end_886
cepl_resourceselect_eq_true_887:
    MOV R0,#1
    MOV [A3+20],R0
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_889
    JMP cepl_resourceselect_if_end_888
cepl_resourceselect_eq_true_889:
    LEA A0,cepl_resourceselect_array_metakey
    MOV R0,#0
    MOV R3,#48
cepl_resourceselect_text_len_pair_892:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_891
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_891
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_890
    JMP cepl_resourceselect_text_len_pair_892
cepl_resourceselect_text_len_890:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_891
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_890
cepl_resourceselect_text_len_done_891:
    MOV [A3+28],R0
    MOV R0,[A3+28]
    JZ R0,cepl_resourceselect_eq_zero_true_895
    JMP cepl_resourceselect_if_else_893
cepl_resourceselect_eq_zero_true_895:
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_field_id
    MOV [A1],R0
    MOV R0,#3
    FORM FOCUS R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_99
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_894
cepl_resourceselect_if_else_893:
    MOV R0,#5
    LEA A1,cepl_resourceselect_data_field_id
    MOV [A1],R0
    MOV R0,#5
    FORM FOCUS R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_894:
cepl_resourceselect_if_end_888:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_897
    JMP cepl_resourceselect_if_end_896
cepl_resourceselect_eq_true_897:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_if_else_898
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_902:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_901
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_901
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_900
    JMP cepl_resourceselect_text_len_pair_902
cepl_resourceselect_text_len_900:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_901
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_900
cepl_resourceselect_text_len_done_901:
    MOV [A3+28],R0
    MOV R0,[A3+28]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_904
    JMP cepl_resourceselect_if_end_903
cepl_resourceselect_eq_true_904:
    MOV R0,[A3+28]
    CALL A2,cepl_resourceselect_fn_read_id
    LEA A1,cepl_resourceselect_data_user_id
    MOV [A1],A0
cepl_resourceselect_if_end_903:
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_907
    JMP cepl_resourceselect_if_else_905
cepl_resourceselect_eq_true_907:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_909
    JMP cepl_resourceselect_if_end_908
cepl_resourceselect_eq_zero_true_909:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_100
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_908:
    JMP cepl_resourceselect_if_end_906
cepl_resourceselect_if_else_905:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_911
    JMP cepl_resourceselect_if_end_910
cepl_resourceselect_eq_true_911:
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+44],R0
cepl_resourceselect_while_begin_912:
    MOV R0,[A3+24]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_913
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#48
    MOV [A0],A1
    MOV R0,[A3+48]
    MOV R1,[A3+50]
    LEA A1,cepl_resourceselect_data_user_id
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_915
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_916
cepl_resourceselect_u32_eq_zero_915:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_916:
    JZ R0,cepl_resourceselect_if_end_914
    MOV R0,#1
    MOV [A3+44],R0
    MOV R0,[A3+24]
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
cepl_resourceselect_if_end_914:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_912
cepl_resourceselect_while_end_913:
    MOV R0,[A3+44]
    MOV [A3+20],R0
cepl_resourceselect_if_end_910:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_918
    JMP cepl_resourceselect_if_end_917
cepl_resourceselect_eq_zero_true_918:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_101
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_917:
cepl_resourceselect_if_end_906:
    JMP cepl_resourceselect_if_end_899
cepl_resourceselect_if_else_898:
    CALL A2,cepl_resourceselect_fn_build_query
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_920
    JMP cepl_resourceselect_if_end_919
cepl_resourceselect_eq_zero_true_920:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_102
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_919:
cepl_resourceselect_if_end_899:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_922
    JMP cepl_resourceselect_if_end_921
cepl_resourceselect_eq_true_922:
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JMP cepl_resourceselect_fn_query_form_return_35
cepl_resourceselect_if_end_921:
cepl_resourceselect_if_end_896:
cepl_resourceselect_if_end_886:
    JMP cepl_resourceselect_while_begin_861
cepl_resourceselect_while_end_862:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+20],R0
    MOV R0,#0
cepl_resourceselect_fn_query_form_return_35:
    MOV A2,[A3]
    ADD A3,#52
    RET A2
cepl_resourceselect_fn_clean_text:
    ADD A3,#-40
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+36],R0
    LEA A0,cepl_resourceselect_data_label_limit
    MOV R0,[A0]
    MOV [A3+36],R0
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
    MOV R0,[A3+8]
    CALL A2,cepl_resourceselect_fn_build_label
    MOV [A3+16],R0
    MOV R0,[A3+36]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_924
    JMP cepl_resourceselect_if_end_923
cepl_resourceselect_eq_zero_true_924:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_103
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    JMP cepl_resourceselect_fn_clean_text_return_36
cepl_resourceselect_if_end_923:
    LEA A0,cepl_resourceselect_array_browse_label
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    MOV R0,[A3+12]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_925
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_926
    JMP cepl_resourceselect_fn_clean_text_return_36
cepl_resourceselect_if_end_926:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_927
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_928
cepl_resourceselect_addr_u16_low_927:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_928:
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_19
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
cepl_resourceselect_if_end_925:
cepl_resourceselect_fn_clean_text_return_36:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
cepl_resourceselect_fn_optional:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_930
    JMP cepl_resourceselect_if_end_929
cepl_resourceselect_eq_true_930:
    MOV R0,#1
    JMP cepl_resourceselect_fn_optional_return_37
cepl_resourceselect_if_end_929:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_932
    JMP cepl_resourceselect_if_end_931
cepl_resourceselect_eq_true_932:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_934
    JMP cepl_resourceselect_if_end_933
cepl_resourceselect_eq_true_934:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceselect_fn_optional_return_37
cepl_resourceselect_if_end_933:
cepl_resourceselect_if_end_931:
    MOV R0,#0
cepl_resourceselect_fn_optional_return_37:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceselect_fn_read_meta:
    ADD A3,#-28
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV A0,A3
    ADD A0,#28
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#12
    MOV [A0],A1
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_103
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET_TYPED A0 A1
    ADD A3,#8
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    CALL A2,cepl_resourceselect_fn_optional
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_935
    MOV R0,[A3+16]
    JMP cepl_resourceselect_fn_read_meta_return_38
cepl_resourceselect_if_end_935:
    FILE META_TYPE
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_if_end_936
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_34
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    MOV R0,#1
    JMP cepl_resourceselect_fn_read_meta_return_38
cepl_resourceselect_if_end_936:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_938
    JMP cepl_resourceselect_if_end_937
cepl_resourceselect_eq_true_938:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_meta_return_38
cepl_resourceselect_if_end_937:
    MOV R0,[A3+20]
    MOV R1,#128
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_clean_text
    MOV R0,#1
cepl_resourceselect_fn_read_meta_return_38:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourceselect_fn_read_row:
    ADD A3,#-68
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#48
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+60],R0
    MOV R0,#0
    MOV [A3+64],R0
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#12
    MOV [A0],A1
    MOV R0,[A3+4]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,#12
    LEA A0,cepl_resourceselect_array_id_text
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#48
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_write_num
    ADD A3,#8
    MOV R0,[A3+16]
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_names
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,[A3+16]
    MOV R1,#129
    LEA A0,cepl_resourceselect_array_kinds
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,[A3+16]
    MOV R1,#12
    LEA A0,cepl_resourceselect_array_sizes
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#129
    LEA A0,cepl_resourceselect_array_descs
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#112
    LEA A0,cepl_resourceselect_array_topics
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_103
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_103
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_103
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_103
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FILE NAME_GET A0
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    CALL A2,cepl_resourceselect_fn_optional
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_940
    JMP cepl_resourceselect_if_end_939
cepl_resourceselect_eq_zero_true_940:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_939:
    MOV R0,[A3+20]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_942
    JMP cepl_resourceselect_if_end_941
cepl_resourceselect_eq_true_942:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_17
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    MOV R0,#1
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_941:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE NAME_DATA A0 R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_944
    JMP cepl_resourceselect_if_end_943
cepl_resourceselect_eq_true_944:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_943:
    MOV R0,[A3+24]
    MOV R1,#160
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_clean_text
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FILE STAT A0
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    CALL A2,cepl_resourceselect_fn_optional
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_946
    JMP cepl_resourceselect_if_end_945
cepl_resourceselect_eq_zero_true_946:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_945:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_948
    JMP cepl_resourceselect_if_end_947
cepl_resourceselect_eq_true_948:
    FILE SIZE
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#64
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_write_num
    ADD A3,#8
cepl_resourceselect_if_end_947:
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_21
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_read_meta
    ADD A3,#12
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_950
    JMP cepl_resourceselect_if_end_949
cepl_resourceselect_eq_zero_true_950:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_949:
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#52
    MOV A0,[A0]
    LEA A1,cepl_resourceselect_str_3
cepl_resourceselect_text_cmp_951:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_same_952
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_954
cepl_resourceselect_text_cmp_less_953:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_955
cepl_resourceselect_text_cmp_greater_954:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_955
cepl_resourceselect_text_cmp_same_952:
    JZ R0,cepl_resourceselect_text_cmp_done_955
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_951
cepl_resourceselect_text_cmp_done_955:
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_eq_zero_true_958
    JMP cepl_resourceselect_if_else_956
cepl_resourceselect_eq_zero_true_958:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_104
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    JMP cepl_resourceselect_if_end_957
cepl_resourceselect_if_else_956:
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_23
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_read_meta
    ADD A3,#12
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_960
    JMP cepl_resourceselect_if_end_959
cepl_resourceselect_eq_zero_true_960:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_959:
cepl_resourceselect_if_end_957:
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_32
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_read_meta
    ADD A3,#12
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_962
    JMP cepl_resourceselect_if_end_961
cepl_resourceselect_eq_zero_true_962:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_961:
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV R3,#2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    LEA A0,cepl_resourceselect_str_36
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE SUBJECT_LIST A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    CALL A2,cepl_resourceselect_fn_optional
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_963
    MOV R0,[A3+20]
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_963:
    FILE SUBJECT_COUNT
    MOV [A3+64],R0
    FILE SUBJECT_MORE
    MOV [A3+60],R0
    MOV R0,#2
    MOV R1,[A3+64]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_964
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_964:
    MOV R0,#0
    MOV [A3+16],R0
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#48
    MOV [A1],A0
cepl_resourceselect_while_begin_965:
    MOV R0,[A3+16]
    MOV R1,[A3+64]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_966
    MOV R0,[A3+16]
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_968
    JMP cepl_resourceselect_if_end_967
cepl_resourceselect_eq_true_968:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_967:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_if_end_969
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_39
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    ADD A0,#2
    MOV [A1],A0
cepl_resourceselect_if_end_969:
    MOV R0,[A3+24]
    MOV R1,#48
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_clean_text
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
cepl_resourceselect_while_begin_970:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_while_end_971
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    JMP cepl_resourceselect_while_begin_970
cepl_resourceselect_while_end_971:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_965
cepl_resourceselect_while_end_966:
    MOV R0,[A3+60]
    JZ R0,cepl_resourceselect_if_end_972
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_40
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
cepl_resourceselect_if_end_972:
    MOV R0,#1
cepl_resourceselect_fn_read_row_return_39:
    MOV A2,[A3]
    ADD A3,#68
    RET A2
cepl_resourceselect_fn_preview:
    ADD A3,#-16
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_973
    JMP cepl_resourceselect_fn_preview_return_40
cepl_resourceselect_if_end_973:
    LISTVIEW SELECTED
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_chosen
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_975
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_976
cepl_resourceselect_u32_eq_zero_975:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_976:
    JZ R0,cepl_resourceselect_if_end_974
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_105
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    JMP cepl_resourceselect_fn_preview_return_40
cepl_resourceselect_if_end_974:
    LISTVIEW INDEX
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_nav_row
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+12]
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_names
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#8
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_978
    JMP cepl_resourceselect_if_end_977
cepl_resourceselect_eq_zero_true_978:
    LEA A0,cepl_resourceselect_data_nav_row
    MOV R0,[A0]
    MOV R1,#129
    LEA A0,cepl_resourceselect_array_descs
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#9
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_977:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_980
    JMP cepl_resourceselect_if_end_979
cepl_resourceselect_eq_zero_true_980:
    LEA A0,cepl_resourceselect_data_nav_row
    MOV R0,[A0]
    MOV R1,#112
    LEA A0,cepl_resourceselect_array_topics
    CALL A2,cepl_resourceselect_fn_at_slot
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#10
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_979:
cepl_resourceselect_fn_preview_return_40:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_reg_col:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R2
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_982
    JMP cepl_resourceselect_if_end_981
cepl_resourceselect_eq_zero_true_982:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV R2,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LISTVIEW COLUMN A0 R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_981:
cepl_resourceselect_fn_reg_col_return_41:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_show_page:
    ADD A3,#-36
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#22
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    ADD A3,#-8
    LEA A0,cepl_resourceselect_array_id_text
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_72
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceselect_array_names
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_106
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceselect_array_kinds
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_107
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceselect_array_sizes
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_108
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    LEA A0,cepl_resourceselect_data_cached
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_984
    JMP cepl_resourceselect_if_end_983
cepl_resourceselect_eq_zero_true_984:
cepl_resourceselect_while_begin_985:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_986
    MOV R0,[A3+12]
    CALL A2,cepl_resourceselect_fn_read_row
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_988
    JMP cepl_resourceselect_if_end_987
cepl_resourceselect_eq_zero_true_988:
    MOV R0,#0
    JMP cepl_resourceselect_fn_show_page_return_42
cepl_resourceselect_if_end_987:
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_985
cepl_resourceselect_while_end_986:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_cached
    MOV [A1],R0
cepl_resourceselect_if_end_983:
    CALL A2,cepl_resourceselect_fn_open_form
    LEA A0,cepl_resourceselect_array_titlebuf
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_109
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    LEA A0,cepl_resourceselect_array_titlebuf
    MOV R0,#0
    MOV R3,#40
cepl_resourceselect_text_len_pair_991:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_990
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_990
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_989
    JMP cepl_resourceselect_text_len_pair_991
cepl_resourceselect_text_len_989:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_990
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_989
cepl_resourceselect_text_len_done_990:
    MOV [A3+12],R0
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_992
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_993
cepl_resourceselect_addr_u16_low_992:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_993:
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    ADD A0,#1
    LEA A1,cepl_resourceselect_data_rid
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_write_num
    ADD A3,#8
    LEA A0,cepl_resourceselect_array_titlebuf
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    MOV R3,#36
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    LEA A0,cepl_resourceselect_str_110
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_995
    JMP cepl_resourceselect_if_end_994
cepl_resourceselect_eq_zero_true_995:
    LEA A0,cepl_resourceselect_str_111
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_994:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_997
    JMP cepl_resourceselect_if_end_996
cepl_resourceselect_eq_true_997:
    LEA A0,cepl_resourceselect_str_112
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_996:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_999
    JMP cepl_resourceselect_if_end_998
cepl_resourceselect_eq_true_999:
    LEA A0,cepl_resourceselect_str_113
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_998:
    MOV R0,#2
    MOV R1,#1
    MOV R2,#40
    MOV R3,#36
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    LEA A0,cepl_resourceselect_data_wide
    MOV R0,[A0]
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_data_wide
    MOV R0,[A0]
    MOV R1,#120
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1000
    MOV R0,#38
    MOV [A3+24],R0
cepl_resourceselect_if_end_1000:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-28
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+24]
    SUB R0,R1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1002
    JMP cepl_resourceselect_if_end_1001
cepl_resourceselect_eq_zero_true_1002:
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R0,[A0]
    LISTVIEW INIT R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_1001:
    MOV R0,#12
    MOV R1,#10
    MOV R2,#1
    LEA A0,cepl_resourceselect_array_id_text
    CALL A2,cepl_resourceselect_fn_reg_col
    MOV R0,#161
    MOV R1,[A3+20]
    MOV R2,#0
    LEA A0,cepl_resourceselect_array_names
    CALL A2,cepl_resourceselect_fn_reg_col
    MOV R0,#129
    MOV R1,[A3+24]
    MOV R2,#0
    LEA A0,cepl_resourceselect_array_kinds
    CALL A2,cepl_resourceselect_fn_reg_col
    MOV R0,#12
    MOV R1,#10
    MOV R2,#1
    LEA A0,cepl_resourceselect_array_sizes
    CALL A2,cepl_resourceselect_fn_reg_col
    LEA A0,cepl_resourceselect_data_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1004
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1005
cepl_resourceselect_u32_eq_zero_1004:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1005:
    JZ R0,cepl_resourceselect_if_end_1003
    MOV R0,#1
    MOV [A3+16],R0
cepl_resourceselect_if_end_1003:
    LEA A0,cepl_resourceselect_data_nextcursor
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1007
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1008
cepl_resourceselect_u32_eq_zero_1007:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1008:
    JZ R0,cepl_resourceselect_if_end_1006
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceselect_if_end_1006:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1010
    JMP cepl_resourceselect_if_end_1009
cepl_resourceselect_eq_zero_true_1010:
    ADD A3,#-16
    LEA A0,cepl_resourceselect_array_ids
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_data_cnt
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,[A3+32]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV A1,[A2]
    LISTVIEW PAGE A0 R0 R1 A1
    ADD A3,#16
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_1009:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1012
    JMP cepl_resourceselect_if_end_1011
cepl_resourceselect_eq_zero_true_1012:
    MOV R0,#3
    MOV R1,#3
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_1011:
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#5
    MOV [A0],R0
    LEA A0,cepl_resourceselect_str_114
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1014
    JMP cepl_resourceselect_if_end_1013
cepl_resourceselect_eq_true_1014:
    LEA A0,cepl_resourceselect_str_115
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1013:
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1016
    JMP cepl_resourceselect_if_end_1015
cepl_resourceselect_eq_true_1016:
    LEA A0,cepl_resourceselect_str_116
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1015:
    MOV R0,[A3+16]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1018
    JMP cepl_resourceselect_if_end_1017
cepl_resourceselect_eq_true_1018:
    LEA A0,cepl_resourceselect_str_117
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1017:
    MOV R0,#5
    MOV R1,[A3+28]
    MOV R2,#2
    MOV R3,#41
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    LEA A0,cepl_resourceselect_str_118
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_has_filter
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1019
    LEA A0,cepl_resourceselect_str_119
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1021
    JMP cepl_resourceselect_if_end_1020
cepl_resourceselect_eq_true_1021:
    LEA A0,cepl_resourceselect_str_120
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1020:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1023
    JMP cepl_resourceselect_if_end_1022
cepl_resourceselect_eq_true_1023:
    LEA A0,cepl_resourceselect_str_121
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1022:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1025
    JMP cepl_resourceselect_if_end_1024
cepl_resourceselect_eq_true_1025:
    LEA A0,cepl_resourceselect_str_122
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1024:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1027
    JMP cepl_resourceselect_if_end_1026
cepl_resourceselect_eq_true_1027:
    LEA A0,cepl_resourceselect_str_123
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1026:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1029
    JMP cepl_resourceselect_if_end_1028
cepl_resourceselect_eq_true_1029:
    LEA A0,cepl_resourceselect_str_124
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1028:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1031
    JMP cepl_resourceselect_if_end_1030
cepl_resourceselect_eq_true_1031:
    LEA A0,cepl_resourceselect_str_125
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1030:
cepl_resourceselect_if_end_1019:
    MOV R0,#4
    MOV R1,[A3+28]
    MOV R2,#45
    MOV R3,#32
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_criterion
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#15
    MOV R1,[A3+28]
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_wide
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-14
    MOV [A0],R0
    MOV R0,#6
    MOV R1,[A3+28]
    MOV R2,#2
    MOV R3,#14
    LEA A0,cepl_resourceselect_str_106
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,#8
    MOV R1,[A3+28]
    MOV R2,#16
    MOV R3,[A3+20]
    LEA A0,cepl_resourceselect_str_36
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#7
    MOV R1,[A3+28]
    MOV R2,#2
    MOV R3,#14
    LEA A0,cepl_resourceselect_str_126
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,#9
    MOV R1,[A3+28]
    MOV R2,#16
    MOV R3,[A3+20]
    LEA A0,cepl_resourceselect_str_36
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#11
    MOV R1,[A3+28]
    MOV R2,#2
    MOV R3,#14
    LEA A0,cepl_resourceselect_str_127
    CALL A2,cepl_resourceselect_fn_add_label
    MOV R0,#10
    MOV R1,[A3+28]
    MOV R2,#16
    MOV R3,[A3+20]
    LEA A0,cepl_resourceselect_str_36
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    LEA A0,cepl_resourceselect_str_128
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1033
    JMP cepl_resourceselect_if_end_1032
cepl_resourceselect_eq_true_1033:
    LEA A0,cepl_resourceselect_str_129
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1032:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1035
    JMP cepl_resourceselect_if_end_1034
cepl_resourceselect_eq_true_1035:
    LEA A0,cepl_resourceselect_str_130
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1034:
    MOV R0,#12
    MOV R1,[A3+28]
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#13
    MOV R1,[A3+28]
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_131
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    LEA A0,cepl_resourceselect_str_132
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1037
    JMP cepl_resourceselect_if_end_1036
cepl_resourceselect_eq_zero_true_1037:
    LEA A0,cepl_resourceselect_str_133
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1036:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1039
    JMP cepl_resourceselect_if_end_1038
cepl_resourceselect_eq_true_1039:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1041
    JMP cepl_resourceselect_if_end_1040
cepl_resourceselect_eq_zero_true_1041:
    LEA A0,cepl_resourceselect_str_134
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1040:
cepl_resourceselect_if_end_1038:
    LEA A0,cepl_resourceselect_data_notice
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1043
    JMP cepl_resourceselect_if_end_1042
cepl_resourceselect_eq_true_1043:
    LEA A0,cepl_resourceselect_str_135
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1042:
    MOV R0,#14
    MOV R1,[A3+28]
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1045
    JMP cepl_resourceselect_if_end_1044
cepl_resourceselect_eq_zero_true_1045:
    MOV R0,#3
    FORM START R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_1044:
    CALL A2,cepl_resourceselect_fn_preview
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1046
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+32],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_show_page_return_42
cepl_resourceselect_if_end_1046:
    MOV R0,#1
cepl_resourceselect_fn_show_page_return_42:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_resourceselect_fn_nav_result:
    ADD A3,#-20
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_resourceselect_array_answer
    ADD A0,#1
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    CALL A2,cepl_resourceselect_fn_show_page
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1048
    JMP cepl_resourceselect_if_end_1047
cepl_resourceselect_eq_zero_true_1048:
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1047:
cepl_resourceselect_while_begin_1049:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_1051
    JMP cepl_resourceselect_while_end_1050
cepl_resourceselect_eq_zero_true_1051:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_event_step
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1053
    JMP cepl_resourceselect_if_end_1052
cepl_resourceselect_eq_zero_true_1053:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1052:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1055
    JMP cepl_resourceselect_if_end_1054
cepl_resourceselect_eq_true_1055:
    CALL A2,cepl_resourceselect_fn_preview
cepl_resourceselect_if_end_1054:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1057
    JMP cepl_resourceselect_if_end_1056
cepl_resourceselect_eq_true_1057:
    MOV R0,#4
    MOV [A3+16],R0
cepl_resourceselect_if_end_1056:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1059
    JMP cepl_resourceselect_if_end_1058
cepl_resourceselect_eq_true_1059:
    MOV R0,#81
    MOV [A3+8],R0
cepl_resourceselect_if_end_1058:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1061
    JMP cepl_resourceselect_if_end_1060
cepl_resourceselect_eq_true_1061:
    MOV R0,#80
    MOV [A3+8],R0
cepl_resourceselect_if_end_1060:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1063
    JMP cepl_resourceselect_if_end_1062
cepl_resourceselect_eq_true_1063:
    MOV R0,#78
    MOV [A3+8],R0
cepl_resourceselect_if_end_1062:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#74
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1065
    JMP cepl_resourceselect_if_end_1064
cepl_resourceselect_eq_true_1065:
    MOV R0,#70
    MOV [A3+8],R0
cepl_resourceselect_if_end_1064:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#60
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1067
    JMP cepl_resourceselect_if_end_1066
cepl_resourceselect_eq_true_1067:
    MOV R0,#82
    MOV [A3+8],R0
cepl_resourceselect_if_end_1066:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1069
    JMP cepl_resourceselect_if_end_1068
cepl_resourceselect_eq_true_1069:
    MOV R0,#82
    MOV [A3+8],R0
cepl_resourceselect_if_end_1068:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1071
    JMP cepl_resourceselect_if_end_1070
cepl_resourceselect_eq_true_1071:
    MOV R0,#81
    MOV [A3+8],R0
cepl_resourceselect_if_end_1070:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#84
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1073
    JMP cepl_resourceselect_if_end_1072
cepl_resourceselect_eq_true_1073:
    MOV R0,#84
    MOV [A3+8],R0
cepl_resourceselect_if_end_1072:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1075
    JMP cepl_resourceselect_if_end_1074
cepl_resourceselect_eq_true_1075:
    MOV R0,#79
    MOV [A3+8],R0
cepl_resourceselect_if_end_1074:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1078
    JMP cepl_resourceselect_if_else_1076
cepl_resourceselect_eq_zero_true_1078:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1080
    JMP cepl_resourceselect_if_end_1079
cepl_resourceselect_eq_true_1080:
    MOV R0,#90
    MOV [A3+8],R0
cepl_resourceselect_if_end_1079:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#88
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1082
    JMP cepl_resourceselect_if_end_1081
cepl_resourceselect_eq_true_1082:
    MOV R0,#90
    MOV [A3+8],R0
cepl_resourceselect_if_end_1081:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1084
    JMP cepl_resourceselect_if_end_1083
cepl_resourceselect_eq_true_1084:
    MOV R0,#90
    MOV [A3+8],R0
cepl_resourceselect_if_end_1083:
    MOV R0,[A3+8]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1086
    JMP cepl_resourceselect_if_end_1085
cepl_resourceselect_eq_true_1086:
    LEA A0,cepl_resourceselect_data_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1088
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1089
cepl_resourceselect_u32_eq_zero_1088:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1089:
    JZ R0,cepl_resourceselect_if_end_1087
    MOV R0,#70
    MOV [A3+8],R0
cepl_resourceselect_if_end_1087:
cepl_resourceselect_if_end_1085:
    JMP cepl_resourceselect_if_end_1077
cepl_resourceselect_if_else_1076:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#73
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1091
    JMP cepl_resourceselect_if_end_1090
cepl_resourceselect_eq_true_1091:
    MOV R0,#3
    MOV [A3+16],R0
cepl_resourceselect_if_end_1090:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#68
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1093
    JMP cepl_resourceselect_if_end_1092
cepl_resourceselect_eq_true_1093:
    MOV R0,#2
    MOV [A3+16],R0
cepl_resourceselect_if_end_1092:
cepl_resourceselect_if_end_1077:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_if_end_1094
    MOV R0,#1
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A3+8]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
cepl_resourceselect_if_end_1094:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1096
    JMP cepl_resourceselect_if_end_1095
cepl_resourceselect_eq_true_1096:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1098
    JMP cepl_resourceselect_if_end_1097
cepl_resourceselect_eq_true_1098:
    MOV R0,#5
    MOV [A3+16],R0
cepl_resourceselect_if_end_1097:
cepl_resourceselect_if_end_1095:
    JMP cepl_resourceselect_while_begin_1049
cepl_resourceselect_while_end_1050:
    MOV R0,[A3+16]
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1100
    JMP cepl_resourceselect_if_end_1099
cepl_resourceselect_eq_true_1100:
    MOV R0,#1
    MOV R1,#0
    CALL A2,cepl_resourceselect_fn_query_form
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1102
    JMP cepl_resourceselect_if_end_1101
cepl_resourceselect_eq_zero_true_1102:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1103
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1103:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1101:
    LEA A1,cepl_resourceselect_data_user_id
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
    MOV R0,#4
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1099:
    MOV R0,[A3+12]
cepl_resourceselect_fn_nav_result_return_43:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_menu_input:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_resourceselect_str_136
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1104
    JMP A1
cepl_resourceselect_abi_after_1104:
cepl_resourceselect_while_begin_1105:
    LEA A0,cepl_resourceselect_str_137
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1107
    JMP A1
cepl_resourceselect_abi_after_1107:
    LEA A0,cepl_resourceselect_str_138
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1108
    JMP A1
cepl_resourceselect_abi_after_1108:
    LEA A0,cepl_resourceselect_str_139
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1109
    JMP A1
cepl_resourceselect_abi_after_1109:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1111
    JMP cepl_resourceselect_if_end_1110
cepl_resourceselect_eq_true_1111:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1110:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1113
    JMP cepl_resourceselect_if_end_1112
cepl_resourceselect_eq_zero_true_1113:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1116:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1115
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1115
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1114
    JMP cepl_resourceselect_text_len_pair_1116
cepl_resourceselect_text_len_1114:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1115
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1114
cepl_resourceselect_text_len_done_1115:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1118
    JMP cepl_resourceselect_if_end_1117
cepl_resourceselect_eq_zero_true_1118:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1117:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1120
    JMP cepl_resourceselect_if_end_1119
cepl_resourceselect_eq_true_1120:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1122
    JMP cepl_resourceselect_if_end_1121
cepl_resourceselect_eq_true_1122:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1121:
    MOV R0,[A3+8]
    MOV R1,#113
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1124
    JMP cepl_resourceselect_if_end_1123
cepl_resourceselect_eq_true_1124:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1123:
    MOV R0,[A3+8]
    MOV R1,#48
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1125
    MOV R0,#54
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1126
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-48
    MOV [A0],R0
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1126:
cepl_resourceselect_if_end_1125:
cepl_resourceselect_if_end_1119:
cepl_resourceselect_if_end_1112:
    LEA A0,cepl_resourceselect_str_140
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1127
    JMP A1
cepl_resourceselect_abi_after_1127:
    JMP cepl_resourceselect_while_begin_1105
cepl_resourceselect_while_end_1106:
    MOV R0,#0
cepl_resourceselect_fn_menu_input_return_44:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_new_query:
    ADD A3,#-16
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_resourceselect_data_menu_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1129
    JMP cepl_resourceselect_if_end_1128
cepl_resourceselect_eq_true_1129:
    CALL A2,cepl_resourceselect_fn_menu_input
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1131
    JMP cepl_resourceselect_if_end_1130
cepl_resourceselect_eq_zero_true_1131:
    MOV R0,#0
    JMP cepl_resourceselect_fn_new_query_return_45
cepl_resourceselect_if_end_1130:
cepl_resourceselect_if_end_1128:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1132
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
cepl_resourceselect_if_end_1132:
cepl_resourceselect_while_begin_1133:
    LEA A0,cepl_resourceselect_str_141
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1135
    JMP A1
cepl_resourceselect_abi_after_1135:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1137
    JMP cepl_resourceselect_if_end_1136
cepl_resourceselect_eq_zero_true_1137:
    LEA A0,cepl_resourceselect_str_142
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1138
    JMP A1
cepl_resourceselect_abi_after_1138:
cepl_resourceselect_if_end_1136:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1140
    JMP cepl_resourceselect_if_end_1139
cepl_resourceselect_eq_true_1140:
    LEA A0,cepl_resourceselect_str_143
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1141
    JMP A1
cepl_resourceselect_abi_after_1141:
cepl_resourceselect_if_end_1139:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1144
    JMP cepl_resourceselect_if_else_1142
cepl_resourceselect_eq_true_1144:
    LEA A0,cepl_resourceselect_str_144
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1145
    JMP A1
cepl_resourceselect_abi_after_1145:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1147
    JMP cepl_resourceselect_if_end_1146
cepl_resourceselect_eq_true_1147:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_new_query_return_45
cepl_resourceselect_if_end_1146:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1149
    JMP cepl_resourceselect_if_end_1148
cepl_resourceselect_eq_zero_true_1149:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1152:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1151
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1151
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1150
    JMP cepl_resourceselect_text_len_pair_1152
cepl_resourceselect_text_len_1150:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1151
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1150
cepl_resourceselect_text_len_done_1151:
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1153
    MOV R0,#96
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1155
    MOV R0,[A3+8]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_utfok
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1159
    JMP cepl_resourceselect_if_else_1157
cepl_resourceselect_eq_true_1159:
    LEA A0,cepl_resourceselect_array_metakey
    LEA A1,cepl_resourceselect_array_answer
    MOV R3,#97
    JZ R3,cepl_resourceselect_text_copy_trunc_1163
cepl_resourceselect_text_copy_1160:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1161
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1162
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_1160
cepl_resourceselect_text_copy_last_1161:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1162
    JMP cepl_resourceselect_text_copy_trunc_1163
cepl_resourceselect_text_copy_fit_1162:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_1164
cepl_resourceselect_text_copy_trunc_1163:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_1164:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1166
    JMP cepl_resourceselect_if_end_1165
cepl_resourceselect_eq_zero_true_1166:
    LEA A0,cepl_resourceselect_str_145
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1167
    JMP A1
cepl_resourceselect_abi_after_1167:
cepl_resourceselect_if_end_1165:
    JMP cepl_resourceselect_if_end_1158
cepl_resourceselect_if_else_1157:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1158:
    JMP cepl_resourceselect_if_end_1156
cepl_resourceselect_if_else_1155:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1156:
    JMP cepl_resourceselect_if_end_1154
cepl_resourceselect_if_else_1153:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1154:
cepl_resourceselect_if_end_1148:
    JMP cepl_resourceselect_if_end_1143
cepl_resourceselect_if_else_1142:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1143:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1169
    JMP cepl_resourceselect_if_end_1168
cepl_resourceselect_eq_true_1169:
    LEA A0,cepl_resourceselect_str_146
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1170
    JMP A1
cepl_resourceselect_abi_after_1170:
cepl_resourceselect_if_end_1168:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1172
    JMP cepl_resourceselect_if_end_1171
cepl_resourceselect_eq_true_1172:
    LEA A0,cepl_resourceselect_str_147
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1173
    JMP A1
cepl_resourceselect_abi_after_1173:
cepl_resourceselect_if_end_1171:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1175
    JMP cepl_resourceselect_if_end_1174
cepl_resourceselect_eq_true_1175:
    LEA A0,cepl_resourceselect_str_148
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1176
    JMP A1
cepl_resourceselect_abi_after_1176:
cepl_resourceselect_if_end_1174:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1178
    JMP cepl_resourceselect_if_end_1177
cepl_resourceselect_eq_true_1178:
    LEA A0,cepl_resourceselect_str_149
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1179
    JMP A1
cepl_resourceselect_abi_after_1179:
cepl_resourceselect_if_end_1177:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1181
    JMP cepl_resourceselect_if_end_1180
cepl_resourceselect_eq_zero_true_1181:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1183
    JMP cepl_resourceselect_if_end_1182
cepl_resourceselect_eq_true_1183:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_new_query_return_45
cepl_resourceselect_if_end_1182:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1185
    JMP cepl_resourceselect_if_end_1184
cepl_resourceselect_eq_zero_true_1185:
    CALL A2,cepl_resourceselect_fn_build_query
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1187
    JMP cepl_resourceselect_if_end_1186
cepl_resourceselect_eq_true_1187:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_new_query_return_45
cepl_resourceselect_if_end_1186:
cepl_resourceselect_if_end_1184:
cepl_resourceselect_if_end_1180:
    LEA A0,cepl_resourceselect_str_150
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1188
    JMP A1
cepl_resourceselect_abi_after_1188:
    JMP cepl_resourceselect_while_begin_1133
cepl_resourceselect_while_end_1134:
    MOV R0,#0
cepl_resourceselect_fn_new_query_return_45:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_previous:
    ADD A3,#-16
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
cepl_resourceselect_while_begin_1189:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_1191
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_1192
cepl_resourceselect_u32_lt_heq_1191:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_resourceselect_u32_lt_done_1192:
    JZ R0,cepl_resourceselect_while_end_1190
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_1194
    JMP cepl_resourceselect_if_end_1193
cepl_resourceselect_eq_zero_true_1194:
    MOV R0,#0
    JMP cepl_resourceselect_fn_previous_return_46
cepl_resourceselect_if_end_1193:
    LEA A0,cepl_resourceselect_data_nextcursor
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1196
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1197
cepl_resourceselect_u32_eq_zero_1196:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1197:
    JZ R0,cepl_resourceselect_if_end_1195
    LEA A0,cepl_resourceselect_str_151
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1198
    JMP A1
cepl_resourceselect_abi_after_1198:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV R0,#1
    JMP cepl_resourceselect_fn_previous_return_46
cepl_resourceselect_if_end_1195:
    LEA A1,cepl_resourceselect_data_nextcursor
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP cepl_resourceselect_while_begin_1189
cepl_resourceselect_while_end_1190:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
    MOV R0,#1
cepl_resourceselect_fn_previous_return_46:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_reset_page:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_cached
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_depth
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_saved_next
    MOV [A1],A0
cepl_resourceselect_fn_reset_page_return_47:
    RET A2
cepl_resourceselect_fn_advance:
    ADD A3,#-12
    MOV R0,#0
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_nav_depth
    MOV R0,[A0]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1200
    JMP cepl_resourceselect_if_end_1199
cepl_resourceselect_eq_true_1200:
cepl_resourceselect_while_begin_1201:
    MOV R0,[A3]
    MOV R1,#15
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1202
    MOV R0,[A3]
    MOV [A3+4],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_prev_cursor
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#8
    MOV [A0],A1
    LEA A0,cepl_resourceselect_array_prev_cursor
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#12
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_resourceselect_array_prev_pick
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#8
    MOV [A0],A1
    LEA A0,cepl_resourceselect_array_prev_pick
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#12
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1201
cepl_resourceselect_while_end_1202:
    MOV R0,#15
    LEA A1,cepl_resourceselect_data_nav_depth
    MOV [A1],R0
cepl_resourceselect_if_end_1199:
    LEA A0,cepl_resourceselect_array_prev_cursor
    LEA A1,cepl_resourceselect_data_nav_depth
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_resourceselect_data_cursor
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_resourceselect_array_prev_pick
    LEA A1,cepl_resourceselect_data_nav_depth
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_resourceselect_data_chosen
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_resourceselect_data_nav_depth
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_nextcursor
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_saved_next_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_resourceselect_data_page
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1204
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1205
cepl_resourceselect_u32_eq_zero_1204:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1205:
    JZ R0,cepl_resourceselect_if_end_1203
    LEA A1,cepl_resourceselect_data_saved_next
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
cepl_resourceselect_if_end_1203:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_cached
    MOV [A1],R0
cepl_resourceselect_fn_advance_return_48:
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_go_back:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_saved_next_page
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_saved_next
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_cached
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_nav_depth
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1207
    JMP cepl_resourceselect_if_end_1206
cepl_resourceselect_eq_zero_true_1207:
    CALL A2,cepl_resourceselect_fn_previous
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JMP cepl_resourceselect_fn_go_back_return_49
cepl_resourceselect_if_end_1206:
    LEA A0,cepl_resourceselect_data_nav_depth
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_prev_cursor
    LEA A1,cepl_resourceselect_data_nav_depth
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceselect_data_cursor
    MOV [A0],A1
    LEA A0,cepl_resourceselect_array_prev_pick
    LEA A1,cepl_resourceselect_data_nav_depth
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceselect_data_chosen
    MOV [A0],A1
    MOV R0,#1
cepl_resourceselect_fn_go_back_return_49:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceselect_fn_relocate:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    CALL A2,cepl_resourceselect_fn_reset_page
cepl_resourceselect_while_begin_1208:
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1211
    JMP cepl_resourceselect_if_end_1210
cepl_resourceselect_eq_zero_true_1211:
    MOV R0,#0
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1210:
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_while_begin_1212:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1213
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#16
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1215
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1216
cepl_resourceselect_u32_eq_zero_1215:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1216:
    JZ R0,cepl_resourceselect_if_end_1214
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1214:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1217
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_1220
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_1221
cepl_resourceselect_u32_lt_heq_1220:
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    LT R0,R2
cepl_resourceselect_u32_lt_done_1221:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1219
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1219:
    JMP cepl_resourceselect_if_end_1218
cepl_resourceselect_if_else_1217:
    MOV R0,[A3+16]
    MOV R1,[A3+18]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_1223
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_1224
cepl_resourceselect_u32_lt_heq_1223:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_resourceselect_u32_lt_done_1224:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1222
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1222:
cepl_resourceselect_if_end_1218:
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1212
cepl_resourceselect_while_end_1213:
    LEA A0,cepl_resourceselect_data_nextcursor
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1226
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1227
cepl_resourceselect_u32_eq_zero_1226:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1227:
    JZ R0,cepl_resourceselect_if_end_1225
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1225:
    LEA A0,cepl_resourceselect_data_nextcursor
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_resourceselect_data_cursor
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1229
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1230
cepl_resourceselect_u32_eq_zero_1229:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1230:
    JZ R0,cepl_resourceselect_if_end_1228
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1228:
    CALL A2,cepl_resourceselect_fn_advance
    JMP cepl_resourceselect_while_begin_1208
cepl_resourceselect_while_end_1209:
    MOV R0,#0
cepl_resourceselect_fn_relocate_return_50:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_change_filter:
    ADD A3,#-36
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+32],R0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_cursor
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_querybuf
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_backup_query
    MOV A1,A3
    ADD A1,#28
    MOV A1,[A1]
    MOV R3,#249
    JZ R3,cepl_resourceselect_text_copy_trunc_1234
cepl_resourceselect_text_copy_1231:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1232
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1233
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_1231
cepl_resourceselect_text_copy_last_1232:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1233
    JMP cepl_resourceselect_text_copy_trunc_1234
cepl_resourceselect_text_copy_fit_1233:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_1235
cepl_resourceselect_text_copy_trunc_1234:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_1235:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1236
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1236:
cepl_resourceselect_while_begin_1237:
    CALL A2,cepl_resourceselect_fn_nav_menu
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1240
    JMP cepl_resourceselect_if_end_1239
cepl_resourceselect_eq_zero_true_1240:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1241
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1241:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_backup_query
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_querybuf
    MOV A1,A3
    ADD A1,#28
    MOV A1,[A1]
    MOV R3,#249
    JZ R3,cepl_resourceselect_text_copy_trunc_1245
cepl_resourceselect_text_copy_1242:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1243
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1244
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_1242
cepl_resourceselect_text_copy_last_1243:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1244
    JMP cepl_resourceselect_text_copy_trunc_1245
cepl_resourceselect_text_copy_fit_1244:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_1246
cepl_resourceselect_text_copy_trunc_1245:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_1246:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1239:
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#1
    MOV [A3+4],R0
cepl_resourceselect_while_begin_1247:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1249
    JMP cepl_resourceselect_while_end_1248
cepl_resourceselect_eq_true_1249:
    MOV R0,#0
    MOV R1,[A3+8]
    CALL A2,cepl_resourceselect_fn_query_form
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1252
    JMP cepl_resourceselect_if_else_1250
cepl_resourceselect_eq_zero_true_1252:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1253
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1253:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1251
cepl_resourceselect_if_else_1250:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1255
    JMP cepl_resourceselect_if_end_1254
cepl_resourceselect_eq_true_1255:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_has_filter
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1257
    JMP cepl_resourceselect_if_end_1256
cepl_resourceselect_eq_zero_true_1257:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1260:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1259
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1259
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1258
    JMP cepl_resourceselect_text_len_pair_1260
cepl_resourceselect_text_len_1258:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1259
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1258
cepl_resourceselect_text_len_done_1259:
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_1262
    JMP cepl_resourceselect_if_end_1261
cepl_resourceselect_eq_zero_true_1262:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_has_filter
    MOV [A1],R0
cepl_resourceselect_if_end_1261:
cepl_resourceselect_if_end_1256:
    LEA A0,cepl_resourceselect_array_answer
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_criterion
    MOV A1,A3
    ADD A1,#28
    MOV A1,[A1]
    MOV R3,#228
    JZ R3,cepl_resourceselect_text_copy_trunc_1266
cepl_resourceselect_text_copy_1263:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1264
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1265
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_1263
cepl_resourceselect_text_copy_last_1264:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1265
    JMP cepl_resourceselect_text_copy_trunc_1266
cepl_resourceselect_text_copy_fit_1265:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_1267
cepl_resourceselect_text_copy_trunc_1266:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_1267:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1269
    JMP cepl_resourceselect_if_end_1268
cepl_resourceselect_eq_true_1269:
    LEA A0,cepl_resourceselect_array_metakey
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_criterion
    MOV A1,A3
    ADD A1,#28
    MOV A1,[A1]
    MOV R3,#228
    JZ R3,cepl_resourceselect_text_copy_trunc_1273
cepl_resourceselect_text_copy_1270:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1271
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1272
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_1270
cepl_resourceselect_text_copy_last_1271:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1272
    JMP cepl_resourceselect_text_copy_trunc_1273
cepl_resourceselect_text_copy_fit_1272:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_1274
cepl_resourceselect_text_copy_trunc_1273:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_1274:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_criterion
    MOV R0,#0
    MOV R3,#114
cepl_resourceselect_text_len_pair_1277:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1276
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1276
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1275
    JMP cepl_resourceselect_text_len_pair_1277
cepl_resourceselect_text_len_1275:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1276
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1275
cepl_resourceselect_text_len_done_1276:
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_array_criterion
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_1278
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_1279
cepl_resourceselect_addr_u16_low_1278:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_1279:
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_152
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#3
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_answer
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceselect_fn_copy_str
    ADD A3,#8
cepl_resourceselect_if_end_1268:
    MOV R0,#1
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1254:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1280
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1280:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1281
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1281:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#1
    MOV [A3+8],R0
    MOV R0,#1
    MOV [A3+4],R0
cepl_resourceselect_if_end_1251:
    JMP cepl_resourceselect_while_begin_1247
cepl_resourceselect_while_end_1248:
    JMP cepl_resourceselect_while_begin_1237
cepl_resourceselect_while_end_1238:
    MOV R0,#0
cepl_resourceselect_fn_change_filter_return_51:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_resourceselect_fn_verify_pick:
    ADD A3,#-24
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#1
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_array_querybuf
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    ADD A3,#-16
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_resourceselect_data_cursor
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R1,[A2]
    SEARCH QUERY_VIEW A0 A1 R0 R1
    ADD A3,#16
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1283
    JMP cepl_resourceselect_if_end_1282
cepl_resourceselect_eq_zero_true_1283:
    MOV R0,#0
    JMP cepl_resourceselect_fn_verify_pick_return_52
cepl_resourceselect_if_end_1282:
    SEARCH COUNT
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    MOV R1,[A3+16]
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1284
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_if_end_1284:
cepl_resourceselect_while_begin_1285:
    MOV R0,[A3+8]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1286
    MOV R0,[A3+8]
    SEARCH ID R0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceselect_data_rid
    MOV [A0],A1
    LEA A0,cepl_resourceselect_data_rid
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1288
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1289
cepl_resourceselect_u32_eq_zero_1288:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1289:
    JZ R0,cepl_resourceselect_if_end_1287
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_if_end_1287:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1285
cepl_resourceselect_while_end_1286:
    SEARCH NEXT
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    LEA A1,cepl_resourceselect_data_nextcursor
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1291
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1292
cepl_resourceselect_u32_eq_zero_1291:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1292:
    JZ R0,cepl_resourceselect_if_end_1290
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_if_end_1290:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_1294
    JMP cepl_resourceselect_if_end_1293
cepl_resourceselect_eq_zero_true_1294:
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_relocate
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1296
    JMP cepl_resourceselect_if_end_1295
cepl_resourceselect_eq_zero_true_1296:
    MOV R0,#0
    JMP cepl_resourceselect_fn_verify_pick_return_52
cepl_resourceselect_if_end_1295:
    LEA A0,cepl_resourceselect_data_chosen
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1298
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1299
cepl_resourceselect_u32_eq_zero_1298:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1299:
    JZ R0,cepl_resourceselect_if_end_1297
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_notice
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceselect_fn_verify_pick_return_52
cepl_resourceselect_if_end_1297:
cepl_resourceselect_if_end_1293:
    MOV R0,#1
cepl_resourceselect_fn_verify_pick_return_52:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_visual_loop:
    ADD A3,#-24
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_while_begin_1300:
    CALL A2,cepl_resourceselect_fn_nav_result
    MOV [A3+8],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_notice
    MOV [A1],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1303
    JMP cepl_resourceselect_if_end_1302
cepl_resourceselect_eq_zero_true_1303:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1302:
    MOV R0,[A3+8]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1305
    JMP cepl_resourceselect_if_end_1304
cepl_resourceselect_eq_true_1305:
    MOV R0,#5
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1304:
    MOV R0,[A3+8]
    MOV R1,#3
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1306
    LEA A0,cepl_resourceselect_data_chosen
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1309
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1310
cepl_resourceselect_u32_eq_zero_1309:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1310:
    JZ R0,cepl_resourceselect_if_end_1308
    CALL A2,cepl_resourceselect_fn_verify_pick
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1312
    JMP cepl_resourceselect_if_end_1311
cepl_resourceselect_eq_zero_true_1312:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1311:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1314
    JMP cepl_resourceselect_if_end_1313
cepl_resourceselect_eq_true_1314:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1316
    JMP cepl_resourceselect_if_end_1315
cepl_resourceselect_eq_true_1316:
    MOV R0,#4
    MOV [A3+8],R0
cepl_resourceselect_if_end_1315:
    MOV R0,[A3+8]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1318
    JMP cepl_resourceselect_if_end_1317
cepl_resourceselect_eq_true_1318:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1317:
    LEA A0,cepl_resourceselect_data_cols_ui
    MOV R0,[A0]
    LEA A0,cepl_resourceselect_data_rows_ui
    MOV R1,[A0]
    MOV R2,#0
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    RESOURCEINFO SHOW A0 R0 R1 R2
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_if_end_1319
    RESOURCEINFO LAST_STATUS
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    RESOURCEINFO LAST_REMOTE
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1321
    JMP cepl_resourceselect_if_end_1320
cepl_resourceselect_eq_true_1321:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1323
    JMP cepl_resourceselect_if_end_1322
cepl_resourceselect_eq_true_1323:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_relocate
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1325
    JMP cepl_resourceselect_if_end_1324
cepl_resourceselect_eq_zero_true_1325:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1324:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_notice
    MOV [A1],R0
cepl_resourceselect_if_end_1322:
cepl_resourceselect_if_end_1320:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1326
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1326:
cepl_resourceselect_if_end_1319:
cepl_resourceselect_if_end_1313:
cepl_resourceselect_if_end_1308:
    JMP cepl_resourceselect_if_end_1307
cepl_resourceselect_if_else_1306:
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1328
    JMP cepl_resourceselect_if_end_1327
cepl_resourceselect_eq_true_1328:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1327:
    MOV R0,[A3+12]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1330
    JMP cepl_resourceselect_if_end_1329
cepl_resourceselect_eq_true_1330:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1331
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1331:
cepl_resourceselect_if_end_1329:
    MOV R0,[A3+12]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1333
    JMP cepl_resourceselect_if_end_1332
cepl_resourceselect_eq_true_1333:
    CALL A2,cepl_resourceselect_fn_change_filter
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1335
    JMP cepl_resourceselect_if_end_1334
cepl_resourceselect_eq_zero_true_1335:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1334:
cepl_resourceselect_if_end_1332:
    MOV R0,[A3+12]
    MOV R1,#84
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1337
    JMP cepl_resourceselect_if_end_1336
cepl_resourceselect_eq_true_1337:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1340
    JMP cepl_resourceselect_if_else_1338
cepl_resourceselect_eq_zero_true_1340:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1339
cepl_resourceselect_if_else_1338:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1343
    JMP cepl_resourceselect_if_else_1341
cepl_resourceselect_eq_true_1343:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1342
cepl_resourceselect_if_else_1341:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1346
    JMP cepl_resourceselect_if_else_1344
cepl_resourceselect_eq_true_1346:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1345
cepl_resourceselect_if_else_1344:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
cepl_resourceselect_if_end_1345:
cepl_resourceselect_if_end_1342:
cepl_resourceselect_if_end_1339:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1336:
    MOV R0,[A3+12]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1348
    JMP cepl_resourceselect_if_end_1347
cepl_resourceselect_eq_true_1348:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1349
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#-2
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_1350
cepl_resourceselect_if_else_1349:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceselect_if_end_1350:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1347:
    MOV R0,[A3+12]
    MOV R1,#70
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1352
    JMP cepl_resourceselect_if_end_1351
cepl_resourceselect_eq_true_1352:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1351:
    MOV R0,[A3+12]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1354
    JMP cepl_resourceselect_if_end_1353
cepl_resourceselect_eq_true_1354:
    LEA A0,cepl_resourceselect_data_nextcursor
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1356
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1357
cepl_resourceselect_u32_eq_zero_1356:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1357:
    JZ R0,cepl_resourceselect_if_end_1355
    CALL A2,cepl_resourceselect_fn_advance
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1355:
cepl_resourceselect_if_end_1353:
    MOV R0,[A3+12]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1359
    JMP cepl_resourceselect_if_end_1358
cepl_resourceselect_eq_true_1359:
    LEA A0,cepl_resourceselect_data_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1361
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1362
cepl_resourceselect_u32_eq_zero_1361:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1362:
    JZ R0,cepl_resourceselect_if_end_1360
    CALL A2,cepl_resourceselect_fn_go_back
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1364
    JMP cepl_resourceselect_if_end_1363
cepl_resourceselect_eq_zero_true_1364:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1363:
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1360:
cepl_resourceselect_if_end_1358:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1366
    JMP cepl_resourceselect_if_end_1365
cepl_resourceselect_eq_true_1366:
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1368
    JMP cepl_resourceselect_if_end_1367
cepl_resourceselect_eq_zero_true_1368:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1367:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1370
    JMP cepl_resourceselect_if_end_1369
cepl_resourceselect_eq_zero_true_1370:
    LEA A0,cepl_resourceselect_data_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1372
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1373
cepl_resourceselect_u32_eq_zero_1372:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1373:
    JZ R0,cepl_resourceselect_if_end_1371
    MOV A0,#0
    CALL A2,cepl_resourceselect_fn_relocate
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1375
    JMP cepl_resourceselect_if_end_1374
cepl_resourceselect_eq_zero_true_1375:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1374:
cepl_resourceselect_if_end_1371:
cepl_resourceselect_if_end_1369:
cepl_resourceselect_if_end_1365:
cepl_resourceselect_if_end_1307:
    JMP cepl_resourceselect_while_begin_1300
cepl_resourceselect_while_end_1301:
    MOV A0,#0
cepl_resourceselect_fn_visual_loop_return_53:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_visual_start:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_has_filter
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_notice
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_criterion
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    CALL A2,cepl_resourceselect_fn_build_query
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1377
    JMP cepl_resourceselect_if_end_1376
cepl_resourceselect_eq_zero_true_1377:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_start_return_54
cepl_resourceselect_if_end_1376:
    CALL A2,cepl_resourceselect_fn_reset_page
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1379
    JMP cepl_resourceselect_if_end_1378
cepl_resourceselect_eq_zero_true_1379:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_start_return_54
cepl_resourceselect_if_end_1378:
    CALL A2,cepl_resourceselect_fn_visual_loop
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_resourceselect_fn_visual_start_return_54:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_session:
    ADD A3,#-40
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,#0
    MOV [A3+36],R0
    LEA A0,cepl_resourceselect_array_filterbuf
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#249
    JZ R3,cepl_resourceselect_text_copy_trunc_1383
cepl_resourceselect_text_copy_1380:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1381
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1382
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP cepl_resourceselect_text_copy_1380
cepl_resourceselect_text_copy_last_1381:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1382
    JMP cepl_resourceselect_text_copy_trunc_1383
cepl_resourceselect_text_copy_fit_1382:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#0
    JMP cepl_resourceselect_text_copy_done_1384
cepl_resourceselect_text_copy_trunc_1383:
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,#1
cepl_resourceselect_text_copy_done_1384:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1385
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1385:
    LEA A0,cepl_resourceselect_array_filterbuf
    MOV R0,#0
    MOV R3,#124
cepl_resourceselect_text_len_pair_1388:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1387
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1387
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1386
    JMP cepl_resourceselect_text_len_pair_1388
cepl_resourceselect_text_len_1386:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1387
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1386
cepl_resourceselect_text_len_done_1387:
    LEA A1,cepl_resourceselect_data_flen
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_filterbuf
    LEA A1,cepl_resourceselect_data_filterstr
    MOV [A1],A0
    MOV R0,#220
    LEA A1,cepl_resourceselect_data_flen
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_1389
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1389:
    LEA A0,cepl_resourceselect_data_flen
    MOV R0,[A0]
    LEA A0,cepl_resourceselect_array_filterbuf
    CALL A2,cepl_resourceselect_fn_utfok
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1391
    JMP cepl_resourceselect_if_end_1390
cepl_resourceselect_eq_zero_true_1391:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1390:
    CALL A2,cepl_resourceselect_fn_filterok
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1393
    JMP cepl_resourceselect_if_end_1392
cepl_resourceselect_eq_zero_true_1393:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1392:
    LEA A0,cepl_resourceselect_data_flen
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1394
    LEA A0,cepl_resourceselect_array_filterbuf
    LEA A1,cepl_resourceselect_data_filterstr
    MOV [A1],A0
    ADD A3,#-12
    LEA A1,cepl_resourceselect_data_filterstr
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A0,#0
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#1
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    SEARCH QUERY A0 A1 R0
    ADD A3,#12
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1396
    JMP cepl_resourceselect_if_end_1395
cepl_resourceselect_eq_zero_true_1396:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1395:
cepl_resourceselect_if_end_1394:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    CALL A2,cepl_resourceselect_fn_display_setup
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1398
    JMP cepl_resourceselect_if_end_1397
cepl_resourceselect_eq_true_1398:
    CALL A2,cepl_resourceselect_fn_visual_start
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1397:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1400
    JMP cepl_resourceselect_if_end_1399
cepl_resourceselect_eq_true_1400:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1399:
    CALL A2,cepl_resourceselect_fn_new_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1402
    JMP cepl_resourceselect_if_end_1401
cepl_resourceselect_eq_zero_true_1402:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1401:
cepl_resourceselect_while_begin_1403:
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1406
    JMP cepl_resourceselect_if_end_1405
cepl_resourceselect_eq_zero_true_1406:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1405:
    LEA A0,cepl_resourceselect_str_153
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1407
    JMP A1
cepl_resourceselect_abi_after_1407:
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    ADD A0,#1
    LEA A1,cepl_resourceselect_data_rid
    MOV [A1],A0
    MOV R1,#10
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_1408
    JMP A1
cepl_resourceselect_abi_after_1408:
    LEA A0,cepl_resourceselect_str_154
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1409
    JMP A1
cepl_resourceselect_abi_after_1409:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1412
    JMP cepl_resourceselect_if_else_1410
cepl_resourceselect_eq_true_1412:
    LEA A0,cepl_resourceselect_str_155
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1413
    JMP A1
cepl_resourceselect_abi_after_1413:
    JMP cepl_resourceselect_if_end_1411
cepl_resourceselect_if_else_1410:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1416
    JMP cepl_resourceselect_if_else_1414
cepl_resourceselect_eq_true_1416:
    LEA A0,cepl_resourceselect_str_155
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1417
    JMP A1
cepl_resourceselect_abi_after_1417:
    JMP cepl_resourceselect_if_end_1415
cepl_resourceselect_if_else_1414:
    LEA A0,cepl_resourceselect_str_156
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1418
    JMP A1
cepl_resourceselect_abi_after_1418:
cepl_resourceselect_if_end_1415:
cepl_resourceselect_if_end_1411:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1419
    LEA A0,cepl_resourceselect_str_157
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1421
    JMP A1
cepl_resourceselect_abi_after_1421:
    JMP cepl_resourceselect_if_end_1420
cepl_resourceselect_if_else_1419:
    LEA A0,cepl_resourceselect_str_158
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1422
    JMP A1
cepl_resourceselect_abi_after_1422:
cepl_resourceselect_if_end_1420:
    LEA A0,cepl_resourceselect_str_159
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1423
    JMP A1
cepl_resourceselect_abi_after_1423:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1424
    JMP A1
cepl_resourceselect_abi_after_1424:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1426
    JMP cepl_resourceselect_if_end_1425
cepl_resourceselect_eq_zero_true_1426:
    LEA A0,cepl_resourceselect_str_160
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1427
    JMP A1
cepl_resourceselect_abi_after_1427:
cepl_resourceselect_if_end_1425:
    MOV R0,#0
    MOV [A3+32],R0
cepl_resourceselect_while_begin_1428:
    MOV R0,[A3+32]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1429
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+32]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceselect_data_rid
    MOV [A0],A1
    LEA A0,cepl_resourceselect_str_161
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1430
    JMP A1
cepl_resourceselect_abi_after_1430:
    MOV R1,#10
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_1431
    JMP A1
cepl_resourceselect_abi_after_1431:
    LEA A0,cepl_resourceselect_str_162
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1432
    JMP A1
cepl_resourceselect_abi_after_1432:
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_print_name
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1434
    JMP cepl_resourceselect_if_end_1433
cepl_resourceselect_eq_zero_true_1434:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1435
    JMP A1
cepl_resourceselect_abi_after_1435:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1433:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1437
    JMP cepl_resourceselect_if_end_1436
cepl_resourceselect_eq_true_1437:
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_print_type
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1439
    JMP cepl_resourceselect_if_end_1438
cepl_resourceselect_eq_zero_true_1439:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1440
    JMP A1
cepl_resourceselect_abi_after_1440:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1438:
cepl_resourceselect_if_end_1436:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1441
    JMP A1
cepl_resourceselect_abi_after_1441:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1443
    JMP cepl_resourceselect_if_end_1442
cepl_resourceselect_eq_true_1443:
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_print_info
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1445
    JMP cepl_resourceselect_if_end_1444
cepl_resourceselect_eq_zero_true_1445:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1444:
cepl_resourceselect_if_end_1442:
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1428
cepl_resourceselect_while_end_1429:
    LEA A0,cepl_resourceselect_str_163
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1446
    JMP A1
cepl_resourceselect_abi_after_1446:
    LEA A0,cepl_resourceselect_str_164
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1447
    JMP A1
cepl_resourceselect_abi_after_1447:
    LEA A0,cepl_resourceselect_str_165
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1448
    JMP A1
cepl_resourceselect_abi_after_1448:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1450
    JMP cepl_resourceselect_if_end_1449
cepl_resourceselect_eq_true_1450:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1449:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1452
    JMP cepl_resourceselect_if_end_1451
cepl_resourceselect_eq_zero_true_1452:
    MOV R0,#0
    MOV [A3+36],R0
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1455:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1454
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1454
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1453
    JMP cepl_resourceselect_text_len_pair_1455
cepl_resourceselect_text_len_1453:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1454
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1453
cepl_resourceselect_text_len_done_1454:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1457
    JMP cepl_resourceselect_if_end_1456
cepl_resourceselect_eq_true_1457:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_resourceselect_data_choice
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1458
    MOV R0,#122
    LEA A1,cepl_resourceselect_data_choice
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1459
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_1459:
cepl_resourceselect_if_end_1458:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1461
    JMP cepl_resourceselect_if_end_1460
cepl_resourceselect_eq_true_1461:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1460:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1463
    JMP cepl_resourceselect_if_end_1462
cepl_resourceselect_eq_true_1463:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1465
    JMP cepl_resourceselect_if_end_1464
cepl_resourceselect_eq_zero_true_1465:
    LEA A0,cepl_resourceselect_data_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1467
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1468
cepl_resourceselect_u32_eq_zero_1467:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1468:
    JZ R0,cepl_resourceselect_if_end_1466
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1466:
cepl_resourceselect_if_end_1464:
cepl_resourceselect_if_end_1462:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1470
    JMP cepl_resourceselect_if_end_1469
cepl_resourceselect_eq_true_1470:
    MOV R0,#0
    MOV [A3+12],R0
    CALL A2,cepl_resourceselect_fn_new_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1472
    JMP cepl_resourceselect_if_end_1471
cepl_resourceselect_eq_zero_true_1472:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1471:
cepl_resourceselect_if_end_1469:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#84
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1474
    JMP cepl_resourceselect_if_end_1473
cepl_resourceselect_eq_true_1474:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1477
    JMP cepl_resourceselect_if_else_1475
cepl_resourceselect_eq_zero_true_1477:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1476
cepl_resourceselect_if_else_1475:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1480
    JMP cepl_resourceselect_if_else_1478
cepl_resourceselect_eq_true_1480:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1479
cepl_resourceselect_if_else_1478:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1483
    JMP cepl_resourceselect_if_else_1481
cepl_resourceselect_eq_true_1483:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1482
cepl_resourceselect_if_else_1481:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
cepl_resourceselect_if_end_1482:
cepl_resourceselect_if_end_1479:
cepl_resourceselect_if_end_1476:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_1473:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1485
    JMP cepl_resourceselect_if_end_1484
cepl_resourceselect_eq_true_1485:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1486
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#-2
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_1487
cepl_resourceselect_if_else_1486:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceselect_if_end_1487:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_1484:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#70
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1489
    JMP cepl_resourceselect_if_end_1488
cepl_resourceselect_eq_true_1489:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
cepl_resourceselect_if_end_1488:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1491
    JMP cepl_resourceselect_if_end_1490
cepl_resourceselect_eq_true_1491:
    LEA A0,cepl_resourceselect_data_nextcursor
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1494
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1495
cepl_resourceselect_u32_eq_zero_1494:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1495:
    JZ R0,cepl_resourceselect_if_else_1492
    LEA A1,cepl_resourceselect_data_nextcursor
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1493
cepl_resourceselect_if_else_1492:
    LEA A0,cepl_resourceselect_str_166
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1496
    JMP A1
cepl_resourceselect_abi_after_1496:
cepl_resourceselect_if_end_1493:
cepl_resourceselect_if_end_1490:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1498
    JMP cepl_resourceselect_if_end_1497
cepl_resourceselect_eq_true_1498:
    LEA A0,cepl_resourceselect_data_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1500
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1501
cepl_resourceselect_u32_eq_zero_1500:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1501:
    JZ R0,cepl_resourceselect_if_end_1499
    CALL A2,cepl_resourceselect_fn_previous
    MOV [A3+8],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1503
    JMP cepl_resourceselect_if_end_1502
cepl_resourceselect_eq_zero_true_1503:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1502:
cepl_resourceselect_if_end_1499:
cepl_resourceselect_if_end_1497:
cepl_resourceselect_if_end_1456:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1505
    JMP cepl_resourceselect_if_end_1504
cepl_resourceselect_eq_true_1505:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#73
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1507
    JMP cepl_resourceselect_if_end_1506
cepl_resourceselect_eq_true_1507:
    MOV R0,#1
    MOV [A3+36],R0
    LEA A0,cepl_resourceselect_str_167
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1508
    JMP A1
cepl_resourceselect_abi_after_1508:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1510
    JMP cepl_resourceselect_if_end_1509
cepl_resourceselect_eq_true_1510:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1509:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1513:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1512
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1512
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1511
    JMP cepl_resourceselect_text_len_pair_1513
cepl_resourceselect_text_len_1511:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1512
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1511
cepl_resourceselect_text_len_done_1512:
    MOV [A3+12],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1514
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_1514:
cepl_resourceselect_if_end_1506:
cepl_resourceselect_if_end_1504:
    MOV R0,[A3+12]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1517
    JMP cepl_resourceselect_if_else_1515
cepl_resourceselect_eq_true_1517:
    MOV R0,[A3+12]
    CALL A2,cepl_resourceselect_fn_read_id
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+32],R0
cepl_resourceselect_while_begin_1518:
    MOV R0,[A3+32]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1519
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+32]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceselect_data_rid
    MOV [A0],A1
    LEA A0,cepl_resourceselect_data_rid
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+28]
    MOV R3,[A3+30]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1521
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1522
cepl_resourceselect_u32_eq_zero_1521:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1522:
    JZ R0,cepl_resourceselect_if_end_1520
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_1520:
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1518
cepl_resourceselect_while_end_1519:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1525
    JMP cepl_resourceselect_if_else_1523
cepl_resourceselect_eq_true_1525:
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1528
    JMP cepl_resourceselect_if_else_1526
cepl_resourceselect_eq_true_1528:
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_detail_card
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1530
    JMP cepl_resourceselect_if_end_1529
cepl_resourceselect_eq_zero_true_1530:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1529:
    JMP cepl_resourceselect_if_end_1527
cepl_resourceselect_if_else_1526:
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_id_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1532
    JMP cepl_resourceselect_if_end_1531
cepl_resourceselect_eq_zero_true_1532:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1531:
    LEA A0,cepl_resourceselect_array_querybuf
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    ADD A3,#-16
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A0,#0
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#1
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R1,[A2]
    SEARCH QUERY_VIEW A0 A1 R0 R1
    ADD A3,#16
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1534
    JMP cepl_resourceselect_if_end_1533
cepl_resourceselect_eq_zero_true_1534:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1533:
    SEARCH COUNT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1536
    JMP cepl_resourceselect_if_end_1535
cepl_resourceselect_eq_true_1536:
    MOV R0,#0
    SEARCH ID R0
    LEA A1,cepl_resourceselect_data_rid
    MOV [A1],A0
    MOV R0,[A3+28]
    MOV R1,[A3+30]
    LEA A1,cepl_resourceselect_data_rid
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1538
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1539
cepl_resourceselect_u32_eq_zero_1538:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1539:
    JZ R0,cepl_resourceselect_if_end_1537
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1537:
cepl_resourceselect_if_end_1535:
    LEA A0,cepl_resourceselect_str_168
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1540
    JMP A1
cepl_resourceselect_abi_after_1540:
    CALL A2,cepl_resourceselect_fn_new_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1542
    JMP cepl_resourceselect_if_end_1541
cepl_resourceselect_eq_zero_true_1542:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1541:
cepl_resourceselect_if_end_1527:
    JMP cepl_resourceselect_if_end_1524
cepl_resourceselect_if_else_1523:
    LEA A0,cepl_resourceselect_str_169
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1543
    JMP A1
cepl_resourceselect_abi_after_1543:
cepl_resourceselect_if_end_1524:
    JMP cepl_resourceselect_if_end_1516
cepl_resourceselect_if_else_1515:
    MOV R0,#1
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_1544
    LEA A0,cepl_resourceselect_str_170
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1546
    JMP A1
cepl_resourceselect_abi_after_1546:
    LEA A0,cepl_resourceselect_str_171
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1547
    JMP A1
cepl_resourceselect_abi_after_1547:
    JMP cepl_resourceselect_if_end_1545
cepl_resourceselect_if_else_1544:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1549
    JMP cepl_resourceselect_if_end_1548
cepl_resourceselect_eq_true_1549:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#48
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1550
    MOV R0,#57
    LEA A1,cepl_resourceselect_data_choice
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1551
    LEA A0,cepl_resourceselect_str_172
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1552
    JMP A1
cepl_resourceselect_abi_after_1552:
cepl_resourceselect_if_end_1551:
cepl_resourceselect_if_end_1550:
cepl_resourceselect_if_end_1548:
cepl_resourceselect_if_end_1545:
cepl_resourceselect_if_end_1516:
cepl_resourceselect_if_end_1451:
    JMP cepl_resourceselect_while_begin_1403
cepl_resourceselect_while_end_1404:
    MOV A0,#0
cepl_resourceselect_fn_session_return_55:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
cepl_resourceselect_fn_choose_core:
    ADD A3,#-28
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#6
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_1553
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_choose_core_return_56
cepl_resourceselect_if_end_1553:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    FILE INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1554
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_choose_core_return_56
cepl_resourceselect_if_end_1554:
    SEARCH INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1555
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_choose_core_return_56
cepl_resourceselect_if_end_1555:
    MOV A0,#1
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#9
    MOV [A3+24],R0
    LEA A0,cepl_resourceselect_array_decplaces
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#20
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
cepl_resourceselect_while_begin_1556:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_while_end_1557
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#16
    ADD A3,#-4
    MOV R1,[A3+20]
    MOV R2,[A3+22]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#16
    ADD A3,#-4
    MOV R1,[A3+20]
    MOV R2,[A3+22]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#16
    ADD A3,#-4
    MOV R1,[A3+24]
    MOV R2,[A3+26]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#16
    ADD A3,#-4
    MOV R1,[A3+20]
    MOV R2,[A3+22]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_resourceselect_array_decplaces
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#20
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    JMP cepl_resourceselect_while_begin_1556
cepl_resourceselect_while_end_1557:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_session
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
    CALL A2,cepl_resourceselect_fn_close_nav
    LEA A1,cepl_resourceselect_data_selected
    MOV A0,[A1]
cepl_resourceselect_fn_choose_core_return_56:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourceselect_fn_close_nav:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1559
    JMP cepl_resourceselect_if_end_1558
cepl_resourceselect_eq_true_1559:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1560
    TERMINAL CLEAR
    LEA A1,cepl_resourceselect_data_nav_io
    MOV [A1],R0
    MOV R0,#0
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_resourceselect_data_nav_io
    MOV [A1],R0
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_resourceselect_data_nav_io
    MOV [A1],R0
cepl_resourceselect_if_end_1560:
    INPUT RESET
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1561
    LEA A0,cepl_resourceselect_data_result
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1563
    JMP cepl_resourceselect_if_end_1562
cepl_resourceselect_eq_true_1563:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
cepl_resourceselect_if_end_1562:
    LEA A0,cepl_resourceselect_data_result
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1565
    JMP cepl_resourceselect_if_end_1564
cepl_resourceselect_eq_true_1565:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
cepl_resourceselect_if_end_1564:
cepl_resourceselect_if_end_1561:
cepl_resourceselect_if_end_1558:
    LEA A0,cepl_resourceselect_data_result
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1566
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
cepl_resourceselect_if_end_1566:
cepl_resourceselect_fn_close_nav_return_57:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourceselect_fn_choose_by:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_own_geometry
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_menu_mode
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_core
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
cepl_resourceselect_fn_choose_by_return_58:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceselect_fn_choose_host:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_own_geometry
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_menu_mode
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_host_cols
    MOV [A1],R0
    MOV R0,[A3+16]
    LEA A1,cepl_resourceselect_data_host_rows
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_core
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_own_geometry
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
cepl_resourceselect_fn_choose_host_return_59:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceselect_fn_choose:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_by
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_resourceselect_fn_choose_return_60:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_choose_menu:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_menu_mode
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_own_geometry
    MOV [A1],R0
    MOV R0,#0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_core
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_menu_mode
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_resourceselect_fn_choose_menu_return_61:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_choose_menu_host:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_menu_mode
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_own_geometry
    MOV [A1],R0
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_host_cols
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_host_rows
    MOV [A1],R0
    MOV R0,#0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_core
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_own_geometry
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_menu_mode
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
cepl_resourceselect_fn_choose_menu_host_return_62:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_choose_nav:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_menu
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_resourceselect_fn_choose_nav_return_63:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_choose_nav_host:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_menu_host
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
cepl_resourceselect_fn_choose_nav_host_return_64:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_last_id:
    LEA A1,cepl_resourceselect_data_selected
    MOV A0,[A1]
cepl_resourceselect_fn_last_id_return_65:
    RET A2
cepl_resourceselect_fn_last_status:
    LEA A0,cepl_resourceselect_data_result
    MOV R0,[A0]
cepl_resourceselect_fn_last_status_return_66:
    RET A2
cepl_resourceselect_fn_last_error:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
cepl_resourceselect_fn_last_error_return_67:
    RET A2
cepl_resourceselect_fn_last_remote:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
cepl_resourceselect_fn_last_remote_return_68:
    RET A2
cepl_resourceselect_fn_browse_host:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_browsing
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_nav_host
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_browsing
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
cepl_resourceselect_fn_browse_host_return_69:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_return_to_list:
    ADD A3,#-20
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#1
    MOV [A3+16],R0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_suspended
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1568
    JMP cepl_resourceselect_if_end_1567
cepl_resourceselect_eq_zero_true_1568:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_return_to_list_return_70
cepl_resourceselect_if_end_1567:
    FILE INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1569
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_return_to_list_return_70
cepl_resourceselect_if_end_1569:
    SEARCH INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1570
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_return_to_list_return_70
cepl_resourceselect_if_end_1570:
    LEA A0,cepl_resourceselect_data_suspended
    MOV R0,[A0]
    LEA A1,cepl_resourceselect_data_browsing
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_if_end_1571
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1573
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1574
cepl_resourceselect_u32_eq_zero_1573:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1574:
    JZ R0,cepl_resourceselect_if_end_1572
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1572:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_relocate
    MOV [A3+16],R0
cepl_resourceselect_if_end_1571:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1576
    JMP cepl_resourceselect_if_end_1575
cepl_resourceselect_eq_true_1576:
    CALL A2,cepl_resourceselect_fn_visual_loop
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
cepl_resourceselect_if_end_1575:
    CALL A2,cepl_resourceselect_fn_close_nav
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_browsing
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_selected
    MOV A0,[A1]
cepl_resourceselect_fn_return_to_list_return_70:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_resume:
    ADD A3,#-8
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV A0,#0
    CALL A2,cepl_resourceselect_fn_return_to_list
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
cepl_resourceselect_fn_resume_return_71:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceselect_fn_refresh:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_return_to_list
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_resourceselect_fn_refresh_return_72:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceselect_fn_pick_host:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_browsing
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_choose_nav_host
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_browsing
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
cepl_resourceselect_fn_pick_host_return_73:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceselect_fn_id_host:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,#80
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_1577
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
cepl_resourceselect_if_end_1577:
    MOV R0,[A3+8]
    MOV R1,#30
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_1578
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
cepl_resourceselect_if_end_1578:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1579
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_id_host_return_74
cepl_resourceselect_if_end_1579:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_cols_ui
    MOV [A1],R0
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_rows_ui
    MOV [A1],R0
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_wide
    MOV [A1],R0
    MOV R0,#170
    LEA A1,cepl_resourceselect_data_wide
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_1580
    MOV R0,#170
    LEA A1,cepl_resourceselect_data_wide
    MOV [A1],R0
cepl_resourceselect_if_end_1580:
    LEA A0,cepl_resourceselect_data_wide
    MOV R0,[A0]
    ADD R0,#-4
    MOV [A0],R0
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV R0,#2
    MOV R1,#0
    CALL A2,cepl_resourceselect_fn_query_form
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1582
    JMP cepl_resourceselect_if_end_1581
cepl_resourceselect_eq_true_1582:
    LEA A1,cepl_resourceselect_data_user_id
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
cepl_resourceselect_if_end_1581:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    CALL A2,cepl_resourceselect_fn_close_nav
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_selected
    MOV A0,[A1]
cepl_resourceselect_fn_id_host_return_74:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
; ---- shared CONSOLE READ helper ----
cepl_resourceselect_helper_readline:
    ADD A3,#-20
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R1,R0
    ADD R1,#-1
    MOV [A3+8],R1
    MOV R1,#0
    MOV [A3+12],R1
    MOV [A3+16],R1
cepl_resourceselect_helper_readline_loop:
    MOV A1,#ABI_GETC
    LEA A2,cepl_resourceselect_helper_readline_loop_abi_getc_after
    JMP A1
cepl_resourceselect_helper_readline_loop_abi_getc_after:
    JZ R2,cepl_resourceselect_helper_readline_iook
    JMP cepl_resourceselect_helper_readline_ioerr
cepl_resourceselect_helper_readline_iook:
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,R0
    ADD R1,#-10
    JZ R1,cepl_resourceselect_helper_readline_lineend
    MOV R1,R0
    ADD R1,#-8
    JZ R1,cepl_resourceselect_helper_readline_backspace
    MOV R1,R0
    ADD R1,#-127
    JZ R1,cepl_resourceselect_helper_readline_backspace
    MOV R1,[A3+12]
    MOV R2,[A3+8]
    SUB R1,R2
    JZ R1,cepl_resourceselect_helper_readline_full
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R1,[A3+12]
    ADD R1,#1
    MOV [A3+12],R1
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_helper_readline_loop_abi_putc_after
    JMP A1
cepl_resourceselect_helper_readline_loop_abi_putc_after:
    JMP cepl_resourceselect_helper_readline_loop
cepl_resourceselect_helper_readline_backspace:
    MOV R1,[A3+12]
    JZ R1,cepl_resourceselect_helper_readline_loop
    ADD R1,#-1
    MOV [A3+12],R1
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_helper_readline_backspace_abi1_after
    JMP A1
cepl_resourceselect_helper_readline_backspace_abi1_after:
    MOV R0,#0x0020
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_helper_readline_backspace_abi2_after
    JMP A1
cepl_resourceselect_helper_readline_backspace_abi2_after:
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_helper_readline_backspace_abi3_after
    JMP A1
cepl_resourceselect_helper_readline_backspace_abi3_after:
    JMP cepl_resourceselect_helper_readline_loop
cepl_resourceselect_helper_readline_full:
    MOV R1,#1
    MOV [A3+16],R1
    JMP cepl_resourceselect_helper_readline_loop
cepl_resourceselect_helper_readline_ioerr:
    MOV R1,#2
    MOV [A3+16],R1
    JMP cepl_resourceselect_helper_readline_finish
cepl_resourceselect_helper_readline_lineend:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_helper_readline_lineend_abi_after
    JMP A1
cepl_resourceselect_helper_readline_lineend_abi_after:
cepl_resourceselect_helper_readline_finish:
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,[A3+16]
    MOV A2,[A3]
    ADD A3,#20
    RET A2
; ---- language string literals ----
cepl_resourceselect_str_0: .byte 0x6E,0x61,0x6D,0x65,0x00
cepl_resourceselect_str_1: .byte 0x73,0x75,0x62,0x6A,0x65,0x63,0x74,0x00
cepl_resourceselect_str_2: .byte 0x6D,0x65,0x74,0x61,0x00
cepl_resourceselect_str_3: .byte 0x70,0x61,0x63,0x6B,0x61,0x67,0x65,0x00
cepl_resourceselect_str_4: .byte 0x69,0x64,0x00
cepl_resourceselect_str_5: .byte 0x61,0x6E,0x64,0x00
cepl_resourceselect_str_6: .byte 0x6F,0x72,0x00
cepl_resourceselect_str_7: .byte 0x6E,0x6F,0x74,0x00
cepl_resourceselect_str_8: .byte 0x29,0x20,0x41,0x4E,0x44,0x20,0x00
cepl_resourceselect_str_9: .byte 0x34,0x32,0x39,0x34,0x39,0x36,0x37,0x32,0x39,0x35,0x00
cepl_resourceselect_str_10: .byte 0x28,0x69,0x64,0x3A,0x31,0x20,0x4F,0x52,0x20,0x4E,0x4F,0x54,0x20,0x69,0x64,0x3A,0x31,0x29,0x00
cepl_resourceselect_str_11: .byte 0x6E,0x61,0x6D,0x65,0x3A,0x00
cepl_resourceselect_str_12: .byte 0x73,0x75,0x62,0x6A,0x65,0x63,0x74,0x3A,0x00
cepl_resourceselect_str_13: .byte 0x6D,0x65,0x74,0x61,0x3A,0x00
cepl_resourceselect_str_14: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x3A,0x00
cepl_resourceselect_str_15: .byte 0x70,0x61,0x63,0x6B,0x61,0x67,0x65,0x3A,0x00
cepl_resourceselect_str_16: .byte 0x69,0x64,0x3A,0x00
cepl_resourceselect_str_17: .byte 0x5B,0x64,0x65,0x6C,0x65,0x74,0x65,0x64,0x5D,0x00
cepl_resourceselect_str_18: .byte 0x5B,0x75,0x6E,0x6E,0x61,0x6D,0x65,0x64,0x5D,0x00
cepl_resourceselect_str_19: .byte 0x2E,0x2E,0x2E,0x00
cepl_resourceselect_str_20: .byte 0x5B,0x65,0x6D,0x70,0x74,0x79,0x5D,0x00
cepl_resourceselect_str_21: .byte 0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x6B,0x69,0x6E,0x64,0x00
cepl_resourceselect_str_22: .byte 0x20,0x5B,0x50,0x41,0x43,0x4B,0x41,0x47,0x45,0x5D,0x00
cepl_resourceselect_str_23: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x00
cepl_resourceselect_str_24: .byte 0x20,0x5B,0x74,0x79,0x70,0x65,0x20,0x6E,0x6F,0x74,0x20,0x73,0x65,0x74,0x5D,0x00
cepl_resourceselect_str_25: .byte 0x20,0x5B,0x74,0x79,0x70,0x65,0x20,0x6E,0x6F,0x74,0x20,0x74,0x65,0x78,0x74,0x5D,0x00
cepl_resourceselect_str_26: .byte 0x20,0x5B,0x74,0x79,0x70,0x65,0x20,0x65,0x6D,0x70,0x74,0x79,0x5D,0x00
cepl_resourceselect_str_27: .byte 0x20,0x5B,0x00
cepl_resourceselect_str_28: .byte 0x5D,0x00
cepl_resourceselect_str_29: .byte 0x20,0x20,0x44,0x65,0x73,0x63,0x3A,0x20,0x00
cepl_resourceselect_str_30: .byte 0x5B,0x64,0x65,0x6C,0x65,0x74,0x65,0x64,0x5D,0x0A,0x00
cepl_resourceselect_str_31: .byte 0x20,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x3A,0x20,0x5B,0x64,0x65,0x6C,0x65,0x74,0x65,0x64,0x5D,0x0A,0x00
cepl_resourceselect_str_32: .byte 0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x64,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_resourceselect_str_33: .byte 0x5B,0x6E,0x6F,0x74,0x20,0x73,0x65,0x74,0x5D,0x00
cepl_resourceselect_str_34: .byte 0x5B,0x6E,0x6F,0x74,0x20,0x74,0x65,0x78,0x74,0x5D,0x00
cepl_resourceselect_str_35: .byte 0x20,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x3A,0x20,0x00
cepl_resourceselect_str_36: .byte 0x00
cepl_resourceselect_str_37: .byte 0x5B,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x5D,0x0A,0x00
cepl_resourceselect_str_38: .byte 0x5B,0x6E,0x6F,0x6E,0x65,0x5D,0x00
cepl_resourceselect_str_39: .byte 0x2C,0x20,0x00
cepl_resourceselect_str_40: .byte 0x20,0x28,0x2B,0x29,0x00
cepl_resourceselect_str_41: .byte 0x5B,0x65,0x6D,0x70,0x74,0x79,0x5D,0x0A,0x00
cepl_resourceselect_str_42: .byte 0x5B,0x6E,0x6F,0x74,0x20,0x73,0x65,0x74,0x5D,0x0A,0x00
cepl_resourceselect_str_43: .byte 0x5B,0x6E,0x75,0x6D,0x62,0x65,0x72,0x5D,0x20,0x00
cepl_resourceselect_str_44: .byte 0x2D,0x2D,0x20,0x53,0x55,0x42,0x4A,0x45,0x43,0x54,0x53,0x20,0x2D,0x2D,0x0A,0x00
cepl_resourceselect_str_45: .byte 0x2D,0x2D,0x20,0x4D,0x45,0x54,0x41,0x44,0x41,0x54,0x41,0x20,0x2D,0x2D,0x0A,0x00
cepl_resourceselect_str_46: .byte 0x5B,0x6E,0x6F,0x6E,0x65,0x20,0x6F,0x72,0x20,0x65,0x6E,0x64,0x20,0x6F,0x66,0x20,0x6C,0x69,0x73,0x74,0x5D,0x0A,0x00
cepl_resourceselect_str_47: .byte 0x5B,0x65,0x6E,0x64,0x20,0x6F,0x66,0x20,0x6C,0x69,0x73,0x74,0x5D,0x0A,0x00
cepl_resourceselect_str_48: .byte 0x44,0x65,0x74,0x61,0x69,0x6C,0x20,0x6C,0x69,0x73,0x74,0x20,0x28,0x4E,0x20,0x4E,0x65,0x78,0x74,0x20,0x7C,0x20,0x42,0x20,0x42,0x61,0x63,0x6B,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_49: .byte 0x2D,0x2D,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x20,0x49,0x4E,0x46,0x4F,0x52,0x4D,0x41,0x54,0x49,0x4F,0x4E,0x20,0x2D,0x2D,0x0A,0x00
cepl_resourceselect_str_50: .byte 0x49,0x44,0x3A,0x20,0x00
cepl_resourceselect_str_51: .byte 0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x6E,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x65,0x72,0x20,0x65,0x78,0x69,0x73,0x74,0x73,0x2E,0x0A,0x00
cepl_resourceselect_str_52: .byte 0x4E,0x61,0x6D,0x65,0x3A,0x0A,0x00
cepl_resourceselect_str_53: .byte 0x53,0x69,0x7A,0x65,0x20,0x28,0x62,0x79,0x74,0x65,0x73,0x29,0x3A,0x20,0x00
cepl_resourceselect_str_54: .byte 0x4B,0x69,0x6E,0x64,0x3A,0x0A,0x00
cepl_resourceselect_str_55: .byte 0x54,0x79,0x70,0x65,0x3A,0x0A,0x00
cepl_resourceselect_str_56: .byte 0x43,0x68,0x61,0x72,0x73,0x65,0x74,0x3A,0x0A,0x00
cepl_resourceselect_str_57: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x63,0x68,0x61,0x72,0x73,0x65,0x74,0x00
cepl_resourceselect_str_58: .byte 0x44,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x3A,0x0A,0x00
cepl_resourceselect_str_59: .byte 0x43,0x72,0x65,0x61,0x74,0x65,0x64,0x3A,0x0A,0x00
cepl_resourceselect_str_60: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x63,0x72,0x65,0x61,0x74,0x65,0x64,0x00
cepl_resourceselect_str_61: .byte 0x4D,0x6F,0x64,0x69,0x66,0x69,0x65,0x64,0x3A,0x0A,0x00
cepl_resourceselect_str_62: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x6D,0x6F,0x64,0x69,0x66,0x69,0x65,0x64,0x00
cepl_resourceselect_str_63: .byte 0x44,0x65,0x74,0x61,0x69,0x6C,0x20,0x61,0x63,0x74,0x69,0x6F,0x6E,0x20,0x28,0x53,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x20,0x7C,0x20,0x4D,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x7C,0x20,0x42,0x20,0x42,0x61,0x63,0x6B,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_64: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x20,0x73,0x65,0x74,0x75,0x70,0x00
cepl_resourceselect_str_65: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x4F,0x70,0x65,0x6E,0x20,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x42,0x61,0x63,0x6B,0x20,0x74,0x6F,0x20,0x6C,0x69,0x73,0x74,0x00
cepl_resourceselect_str_66: .byte 0x4E,0x61,0x6D,0x65,0x20,0x2F,0x20,0x61,0x6C,0x6C,0x20,0x77,0x69,0x74,0x68,0x20,0x61,0x6E,0x20,0x65,0x6D,0x70,0x74,0x79,0x20,0x66,0x69,0x65,0x6C,0x64,0x20,0x63,0x6C,0x65,0x61,0x72,0x73,0x20,0x74,0x68,0x65,0x20,0x66,0x69,0x6C,0x74,0x65,0x72,0x2E,0x00
cepl_resourceselect_str_67: .byte 0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x62,0x79,0x00
cepl_resourceselect_str_68: .byte 0x4E,0x61,0x6D,0x65,0x20,0x2F,0x20,0x61,0x6C,0x6C,0x00
cepl_resourceselect_str_69: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x00
cepl_resourceselect_str_70: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x00
cepl_resourceselect_str_71: .byte 0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x00
cepl_resourceselect_str_72: .byte 0x49,0x44,0x00
cepl_resourceselect_str_73: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x00
cepl_resourceselect_str_74: .byte 0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x00
cepl_resourceselect_str_75: .byte 0x4E,0x61,0x6D,0x65,0x20,0x63,0x6F,0x6E,0x74,0x61,0x69,0x6E,0x73,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x20,0x3D,0x20,0x61,0x6C,0x6C,0x29,0x00
cepl_resourceselect_str_76: .byte 0x4C,0x65,0x61,0x76,0x65,0x20,0x74,0x68,0x65,0x20,0x66,0x69,0x65,0x6C,0x64,0x20,0x65,0x6D,0x70,0x74,0x79,0x20,0x74,0x6F,0x20,0x6C,0x69,0x73,0x74,0x20,0x65,0x76,0x65,0x72,0x79,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x00
cepl_resourceselect_str_77: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x20,0x28,0x65,0x78,0x61,0x63,0x74,0x29,0x00
cepl_resourceselect_str_78: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x6F,0x6E,0x65,0x20,0x73,0x75,0x62,0x6A,0x65,0x63,0x74,0x2C,0x20,0x66,0x6F,0x72,0x20,0x65,0x78,0x61,0x6D,0x70,0x6C,0x65,0x20,0x52,0x6F,0x6D,0x61,0x2E,0x00
cepl_resourceselect_str_79: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x6B,0x65,0x79,0x00
cepl_resourceselect_str_80: .byte 0x45,0x78,0x61,0x6D,0x70,0x6C,0x65,0x3A,0x20,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x20,0x61,0x6E,0x64,0x20,0x74,0x65,0x78,0x74,0x2F,0x70,0x6C,0x61,0x69,0x6E,0x2E,0x20,0x54,0x68,0x65,0x20,0x76,0x61,0x6C,0x75,0x65,0x20,0x6D,0x61,0x79,0x20,0x62,0x65,0x20,0x65,0x6D,0x70,0x74,0x79,0x2E,0x00
cepl_resourceselect_str_81: .byte 0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x20,0x49,0x44,0x00
cepl_resourceselect_str_82: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x74,0x68,0x65,0x20,0x6E,0x75,0x6D,0x65,0x72,0x69,0x63,0x20,0x49,0x44,0x20,0x6F,0x66,0x20,0x61,0x20,0x70,0x61,0x63,0x6B,0x61,0x67,0x65,0x2E,0x00
cepl_resourceselect_str_83: .byte 0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x00
cepl_resourceselect_str_84: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x6E,0x20,0x49,0x44,0x20,0x66,0x72,0x6F,0x6D,0x20,0x31,0x20,0x74,0x6F,0x20,0x34,0x32,0x39,0x34,0x39,0x36,0x37,0x32,0x39,0x35,0x2E,0x00
cepl_resourceselect_str_85: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x63,0x6F,0x6E,0x74,0x61,0x69,0x6E,0x73,0x20,0x28,0x6E,0x6F,0x6E,0x65,0x6D,0x70,0x74,0x79,0x20,0x74,0x65,0x78,0x74,0x29,0x00
cepl_resourceselect_str_86: .byte 0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x69,0x6E,0x73,0x69,0x64,0x65,0x20,0x69,0x6E,0x64,0x65,0x78,0x65,0x64,0x20,0x6F,0x72,0x20,0x72,0x65,0x61,0x64,0x61,0x62,0x6C,0x65,0x20,0x74,0x65,0x78,0x74,0x2E,0x00
cepl_resourceselect_str_87: .byte 0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x20,0x28,0x41,0x4E,0x44,0x20,0x2F,0x20,0x4F,0x52,0x20,0x2F,0x20,0x4E,0x4F,0x54,0x29,0x00
cepl_resourceselect_str_88: .byte 0x45,0x78,0x61,0x6D,0x70,0x6C,0x65,0x3A,0x20,0x6E,0x61,0x6D,0x65,0x3A,0x22,0x41,0x70,0x70,0x75,0x6E,0x74,0x69,0x22,0x20,0x41,0x4E,0x44,0x20,0x73,0x75,0x62,0x6A,0x65,0x63,0x74,0x3A,0x22,0x72,0x6F,0x6D,0x61,0x22,0x00
cepl_resourceselect_str_89: .byte 0x49,0x44,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x28,0x73,0x68,0x6F,0x77,0x6E,0x20,0x49,0x44,0x29,0x00
cepl_resourceselect_str_90: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x6E,0x20,0x49,0x44,0x20,0x66,0x72,0x6F,0x6D,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x20,0x45,0x73,0x63,0x20,0x72,0x65,0x74,0x75,0x72,0x6E,0x73,0x20,0x74,0x6F,0x20,0x74,0x68,0x65,0x20,0x6C,0x69,0x73,0x74,0x2E,0x00
cepl_resourceselect_str_91: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x20,0x2F,0x20,0x20,0x4F,0x50,0x45,0x4E,0x20,0x42,0x59,0x20,0x49,0x44,0x00
cepl_resourceselect_str_92: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x20,0x2F,0x20,0x20,0x53,0x45,0x41,0x52,0x43,0x48,0x20,0x51,0x55,0x45,0x52,0x59,0x00
cepl_resourceselect_str_93: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x74,0x65,0x78,0x74,0x20,0x76,0x61,0x6C,0x75,0x65,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x20,0x61,0x6C,0x6C,0x6F,0x77,0x65,0x64,0x29,0x00
cepl_resourceselect_str_94: .byte 0x54,0x61,0x62,0x20,0x20,0x43,0x68,0x61,0x6E,0x67,0x65,0x20,0x66,0x69,0x65,0x6C,0x64,0x20,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x4E,0x65,0x78,0x74,0x20,0x2F,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x00
cepl_resourceselect_str_95: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x43,0x6F,0x6E,0x66,0x69,0x72,0x6D,0x20,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x42,0x61,0x63,0x6B,0x00
cepl_resourceselect_str_96: .byte 0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x72,0x65,0x6A,0x65,0x63,0x74,0x65,0x64,0x2E,0x20,0x43,0x68,0x65,0x63,0x6B,0x20,0x79,0x6F,0x75,0x72,0x20,0x71,0x75,0x65,0x72,0x79,0x20,0x6F,0x72,0x20,0x70,0x72,0x65,0x73,0x73,0x20,0x45,0x73,0x63,0x2E,0x00
cepl_resourceselect_str_97: .byte 0x46,0x69,0x65,0x6C,0x64,0x20,0x66,0x75,0x6C,0x6C,0x2E,0x20,0x49,0x6E,0x70,0x75,0x74,0x20,0x77,0x61,0x73,0x20,0x6E,0x6F,0x74,0x20,0x69,0x6E,0x73,0x65,0x72,0x74,0x65,0x64,0x2E,0x00
cepl_resourceselect_str_98: .byte 0x55,0x73,0x65,0x20,0x6F,0x6E,0x65,0x20,0x6C,0x69,0x6E,0x65,0x20,0x6F,0x66,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x74,0x65,0x78,0x74,0x2E,0x00
cepl_resourceselect_str_99: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x20,0x6D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x6B,0x65,0x79,0x2E,0x00
cepl_resourceselect_str_100: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x31,0x20,0x74,0x6F,0x20,0x34,0x32,0x39,0x34,0x39,0x36,0x37,0x32,0x39,0x35,0x20,0x77,0x69,0x74,0x68,0x6F,0x75,0x74,0x20,0x6C,0x65,0x61,0x64,0x69,0x6E,0x67,0x20,0x7A,0x65,0x72,0x6F,0x73,0x2E,0x00
cepl_resourceselect_str_101: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x6E,0x20,0x49,0x44,0x20,0x73,0x68,0x6F,0x77,0x6E,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x00
cepl_resourceselect_str_102: .byte 0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x69,0x6E,0x70,0x75,0x74,0x20,0x6F,0x72,0x20,0x71,0x75,0x65,0x72,0x79,0x20,0x74,0x6F,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x2E,0x20,0x45,0x64,0x69,0x74,0x20,0x74,0x68,0x65,0x20,0x66,0x69,0x65,0x6C,0x64,0x20,0x61,0x6E,0x64,0x20,0x72,0x65,0x74,0x72,0x79,0x2E,0x00
cepl_resourceselect_str_103: .byte 0x2D,0x00
cepl_resourceselect_str_104: .byte 0x50,0x41,0x43,0x4B,0x41,0x47,0x45,0x00
cepl_resourceselect_str_105: .byte 0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x73,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x00
cepl_resourceselect_str_106: .byte 0x4E,0x61,0x6D,0x65,0x00
cepl_resourceselect_str_107: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x74,0x79,0x70,0x65,0x00
cepl_resourceselect_str_108: .byte 0x42,0x79,0x74,0x65,0x73,0x00
cepl_resourceselect_str_109: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x20,0x2F,0x20,0x20,0x50,0x61,0x67,0x65,0x20,0x00
cepl_resourceselect_str_110: .byte 0x4C,0x61,0x74,0x65,0x73,0x74,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x61,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_111: .byte 0x41,0x6C,0x6C,0x20,0x76,0x65,0x72,0x73,0x69,0x6F,0x6E,0x73,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x61,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_112: .byte 0x41,0x6C,0x6C,0x20,0x76,0x65,0x72,0x73,0x69,0x6F,0x6E,0x73,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x64,0x65,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_113: .byte 0x4C,0x61,0x74,0x65,0x73,0x74,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x64,0x65,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_114: .byte 0x4F,0x6E,0x6C,0x79,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_115: .byte 0x50,0x67,0x55,0x70,0x20,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_116: .byte 0x50,0x67,0x44,0x6E,0x20,0x20,0x4E,0x65,0x78,0x74,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_117: .byte 0x50,0x67,0x55,0x70,0x20,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x70,0x61,0x67,0x65,0x20,0x20,0x20,0x20,0x50,0x67,0x44,0x6E,0x20,0x20,0x4E,0x65,0x78,0x74,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_118: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x41,0x6C,0x6C,0x00
cepl_resourceselect_str_119: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x4E,0x61,0x6D,0x65,0x00
cepl_resourceselect_str_120: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x00
cepl_resourceselect_str_121: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x00
cepl_resourceselect_str_122: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x00
cepl_resourceselect_str_123: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x49,0x44,0x00
cepl_resourceselect_str_124: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x00
cepl_resourceselect_str_125: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x00
cepl_resourceselect_str_126: .byte 0x44,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_resourceselect_str_127: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x00
cepl_resourceselect_str_128: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x20,0x20,0x20,0x49,0x20,0x20,0x49,0x6E,0x66,0x6F,0x20,0x20,0x20,0x20,0x44,0x20,0x20,0x49,0x44,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x00
cepl_resourceselect_str_129: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x4F,0x70,0x65,0x6E,0x20,0x20,0x20,0x20,0x49,0x20,0x49,0x6E,0x66,0x6F,0x20,0x20,0x20,0x20,0x44,0x20,0x49,0x44,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x45,0x78,0x69,0x74,0x00
cepl_resourceselect_str_130: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x6F,0x72,0x20,0x49,0x20,0x49,0x6E,0x66,0x6F,0x20,0x20,0x20,0x20,0x44,0x20,0x49,0x44,0x20,0x20,0x20,0x20,0x4E,0x20,0x4E,0x65,0x77,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x45,0x78,0x69,0x74,0x00
cepl_resourceselect_str_131: .byte 0x52,0x20,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x20,0x20,0x20,0x54,0x20,0x20,0x48,0x69,0x73,0x74,0x6F,0x72,0x79,0x20,0x20,0x20,0x20,0x4F,0x20,0x20,0x4F,0x72,0x64,0x65,0x72,0x20,0x20,0x20,0x20,0x48,0x6F,0x6D,0x65,0x20,0x20,0x46,0x69,0x72,0x73,0x74,0x20,0x70,0x61,0x67,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x64,0x20,0x20,0x4C,0x61,0x73,0x74,0x20,0x72,0x6F,0x77,0x00
cepl_resourceselect_str_132: .byte 0x4E,0x61,0x76,0x69,0x67,0x61,0x74,0x69,0x6F,0x6E,0x20,0x72,0x65,0x61,0x64,0x79,0x00
cepl_resourceselect_str_133: .byte 0x4E,0x61,0x76,0x69,0x67,0x61,0x74,0x69,0x6F,0x6E,0x20,0x72,0x65,0x61,0x64,0x79,0x20,0x20,0x20,0x20,0x52,0x20,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x61,0x67,0x61,0x69,0x6E,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x52,0x65,0x74,0x75,0x72,0x6E,0x20,0x65,0x6D,0x70,0x74,0x79,0x00
cepl_resourceselect_str_134: .byte 0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x65,0x73,0x20,0x20,0x20,0x20,0x52,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x20,0x20,0x20,0x4E,0x20,0x4E,0x65,0x77,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x45,0x78,0x69,0x74,0x00
cepl_resourceselect_str_135: .byte 0x53,0x65,0x6C,0x65,0x63,0x74,0x69,0x6F,0x6E,0x20,0x6E,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x65,0x72,0x20,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x2E,0x20,0x4C,0x69,0x73,0x74,0x20,0x75,0x70,0x64,0x61,0x74,0x65,0x64,0x2E,0x00
cepl_resourceselect_str_136: .byte 0x2D,0x2D,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x20,0x73,0x65,0x74,0x75,0x70,0x20,0x2D,0x2D,0x0A,0x00
cepl_resourceselect_str_137: .byte 0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x6D,0x6F,0x64,0x65,0x20,0x28,0x45,0x6E,0x74,0x65,0x72,0x20,0x3D,0x20,0x4E,0x61,0x6D,0x65,0x20,0x2F,0x20,0x61,0x6C,0x6C,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_138: .byte 0x30,0x20,0x4E,0x61,0x6D,0x65,0x20,0x7C,0x20,0x31,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x20,0x7C,0x20,0x32,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x7C,0x20,0x33,0x20,0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x0A,0x00
cepl_resourceselect_str_139: .byte 0x34,0x20,0x49,0x44,0x20,0x7C,0x20,0x35,0x20,0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x7C,0x20,0x36,0x20,0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x20,0x7C,0x20,0x51,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x0A,0x00
cepl_resourceselect_str_140: .byte 0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x20,0x6D,0x6F,0x64,0x65,0x3B,0x20,0x74,0x72,0x79,0x20,0x61,0x67,0x61,0x69,0x6E,0x2E,0x0A,0x00
cepl_resourceselect_str_141: .byte 0x2D,0x2D,0x20,0x53,0x45,0x41,0x52,0x43,0x48,0x20,0x51,0x55,0x45,0x52,0x59,0x20,0x28,0x45,0x6E,0x74,0x65,0x72,0x20,0x74,0x6F,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x29,0x20,0x2D,0x2D,0x0A,0x00
cepl_resourceselect_str_142: .byte 0x4E,0x61,0x6D,0x65,0x20,0x63,0x6F,0x6E,0x74,0x61,0x69,0x6E,0x73,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x20,0x3D,0x20,0x61,0x6C,0x6C,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_143: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x20,0x28,0x65,0x78,0x61,0x63,0x74,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_144: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x6B,0x65,0x79,0x3A,0x0A,0x00
cepl_resourceselect_str_145: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x74,0x65,0x78,0x74,0x20,0x76,0x61,0x6C,0x75,0x65,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x20,0x61,0x6C,0x6C,0x6F,0x77,0x65,0x64,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_146: .byte 0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x20,0x49,0x44,0x3A,0x0A,0x00
cepl_resourceselect_str_147: .byte 0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x3A,0x0A,0x00
cepl_resourceselect_str_148: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x63,0x6F,0x6E,0x74,0x61,0x69,0x6E,0x73,0x20,0x28,0x6E,0x6F,0x6E,0x65,0x6D,0x70,0x74,0x79,0x20,0x74,0x65,0x78,0x74,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_149: .byte 0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x20,0x28,0x41,0x4E,0x44,0x20,0x2F,0x20,0x4F,0x52,0x20,0x2F,0x20,0x4E,0x4F,0x54,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_150: .byte 0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x69,0x6E,0x70,0x75,0x74,0x20,0x6F,0x72,0x20,0x71,0x75,0x65,0x72,0x79,0x20,0x74,0x6F,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x3B,0x20,0x74,0x72,0x79,0x20,0x61,0x67,0x61,0x69,0x6E,0x2E,0x0A,0x00
cepl_resourceselect_str_151: .byte 0x43,0x61,0x74,0x61,0x6C,0x6F,0x67,0x20,0x63,0x68,0x61,0x6E,0x67,0x65,0x64,0x3B,0x20,0x72,0x65,0x74,0x75,0x72,0x6E,0x69,0x6E,0x67,0x20,0x74,0x6F,0x20,0x66,0x69,0x72,0x73,0x74,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_152: .byte 0x20,0x3D,0x20,0x00
cepl_resourceselect_str_153: .byte 0x2D,0x2D,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x72,0x65,0x73,0x75,0x6C,0x74,0x73,0x20,0x7C,0x20,0x50,0x61,0x67,0x65,0x20,0x00
cepl_resourceselect_str_154: .byte 0x20,0x7C,0x20,0x00
cepl_resourceselect_str_155: .byte 0x54,0x65,0x72,0x6D,0x69,0x6E,0x61,0x6C,0x00
cepl_resourceselect_str_156: .byte 0x41,0x6C,0x6C,0x00
cepl_resourceselect_str_157: .byte 0x20,0x49,0x44,0x20,0x64,0x65,0x73,0x63,0x00
cepl_resourceselect_str_158: .byte 0x20,0x49,0x44,0x20,0x61,0x73,0x63,0x00
cepl_resourceselect_str_159: .byte 0x20,0x2D,0x2D,0x00
cepl_resourceselect_str_160: .byte 0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x73,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_161: .byte 0x49,0x44,0x20,0x00
cepl_resourceselect_str_162: .byte 0x20,0x20,0x00
cepl_resourceselect_str_163: .byte 0x52,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x7C,0x20,0x4E,0x20,0x4E,0x65,0x78,0x74,0x20,0x7C,0x20,0x50,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x7C,0x20,0x46,0x20,0x46,0x69,0x72,0x73,0x74,0x20,0x7C,0x20,0x54,0x20,0x48,0x69,0x73,0x74,0x6F,0x72,0x79,0x20,0x7C,0x20,0x4F,0x20,0x4F,0x72,0x64,0x65,0x72,0x0A,0x00
cepl_resourceselect_str_164: .byte 0x49,0x20,0x49,0x6E,0x66,0x6F,0x20,0x7C,0x20,0x51,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x20,0x7C,0x20,0x5A,0x20,0x45,0x6D,0x70,0x74,0x79,0x0A,0x00
cepl_resourceselect_str_165: .byte 0x49,0x44,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x28,0x73,0x68,0x6F,0x77,0x6E,0x20,0x49,0x44,0x20,0x6F,0x72,0x20,0x63,0x6F,0x6D,0x6D,0x61,0x6E,0x64,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_166: .byte 0x4C,0x61,0x73,0x74,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_167: .byte 0x49,0x6E,0x66,0x6F,0x20,0x49,0x44,0x20,0x28,0x73,0x68,0x6F,0x77,0x6E,0x20,0x49,0x44,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_168: .byte 0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x6E,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x65,0x72,0x20,0x65,0x6C,0x69,0x67,0x69,0x62,0x6C,0x65,0x3B,0x20,0x73,0x74,0x61,0x72,0x74,0x20,0x61,0x20,0x6E,0x65,0x77,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x2E,0x0A,0x00
cepl_resourceselect_str_169: .byte 0x49,0x44,0x20,0x6E,0x6F,0x74,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_170: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x6E,0x20,0x49,0x44,0x20,0x73,0x68,0x6F,0x77,0x6E,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x20,0x6F,0x72,0x20,0x61,0x20,0x6D,0x65,0x6E,0x75,0x20,0x63,0x6F,0x6D,0x6D,0x61,0x6E,0x64,0x2E,0x0A,0x00
cepl_resourceselect_str_171: .byte 0x55,0x73,0x65,0x20,0x52,0x20,0x2B,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x74,0x6F,0x20,0x65,0x6E,0x74,0x65,0x72,0x20,0x61,0x20,0x6E,0x65,0x77,0x20,0x71,0x75,0x65,0x72,0x79,0x2E,0x0A,0x00
cepl_resourceselect_str_172: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x20,0x76,0x61,0x6C,0x69,0x64,0x20,0x6E,0x6F,0x6E,0x7A,0x65,0x72,0x6F,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x2E,0x0A,0x00
; ---- language scalar data ----
cepl_resourceselect_data_browsing: .word 0
cepl_resourceselect_data_suspended: .word 0
cepl_resourceselect_data_cached: .word 0
cepl_resourceselect_data_has_filter: .word 0
cepl_resourceselect_data_notice: .word 0
cepl_resourceselect_data_nav_depth: .word 0
cepl_resourceselect_data_mode: .word 0
cepl_resourceselect_data_menu_mode: .word 0
cepl_resourceselect_data_nav_mode: .word 0
cepl_resourceselect_data_viewflags: .word 3
cepl_resourceselect_data_nav_row: .word 0
cepl_resourceselect_data_nav_io: .word 0
cepl_resourceselect_data_page_limit: .word 8
cepl_resourceselect_data_label_limit: .word 64
cepl_resourceselect_data_info_mode: .word 0
cepl_resourceselect_data_name_deleted: .word 0
cepl_resourceselect_data_type_limit: .word 24
cepl_resourceselect_data_desc_limit: .word 64
cepl_resourceselect_data_sub_limit: .word 24
cepl_resourceselect_data_row_budget: .word 0
cepl_resourceselect_data_detail_sub_page: .word 1
cepl_resourceselect_data_detail_meta_page: .word 1
cepl_resourceselect_data_ep: .word 0
cepl_resourceselect_data_op: .word 0
cepl_resourceselect_data_len: .word 0
cepl_resourceselect_data_io: .word 0
cepl_resourceselect_data_st: .word 0
cepl_resourceselect_data_accepted: .word 0
cepl_resourceselect_data_remote: .word 65535
cepl_resourceselect_data_err: .word 0
cepl_resourceselect_data_result: .word 0
cepl_resourceselect_data_selected: .word 0,0
cepl_resourceselect_data_own_geometry: .word 0
cepl_resourceselect_data_host_cols: .word 0
cepl_resourceselect_data_host_rows: .word 0
cepl_resourceselect_data_flen: .word 0
cepl_resourceselect_data_qlen: .word 0
cepl_resourceselect_data_cursor: .word 0,0
cepl_resourceselect_data_nextcursor: .word 0,0
cepl_resourceselect_data_page: .word 0,0
cepl_resourceselect_data_cnt: .word 0
cepl_resourceselect_data_choice: .word 0
cepl_resourceselect_data_valid: .word 0
cepl_resourceselect_data_rid: .word 0,0
cepl_resourceselect_data_i: .word 0
cepl_resourceselect_data_temp: .word 0
cepl_resourceselect_data_filterstr: .word 0,0
cepl_resourceselect_data_querystr: .word 0,0
cepl_resourceselect_data_cols_ui: .word 0
cepl_resourceselect_data_rows_ui: .word 0
cepl_resourceselect_data_wide: .word 0
cepl_resourceselect_data_opened: .word 0
cepl_resourceselect_data_ui: .word 0
cepl_resourceselect_data_act: .word 0
cepl_resourceselect_data_keycode: .word 0
cepl_resourceselect_data_textchar: .word 0
cepl_resourceselect_data_field_id: .word 0
cepl_resourceselect_data_chosen: .word 0,0
cepl_resourceselect_data_saved_next: .word 0,0
cepl_resourceselect_data_saved_next_page: .word 0,0
cepl_resourceselect_data_user_id: .word 0,0
; ---- language arrays ----
cepl_resourceselect_array_prev_cursor: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_prev_pick: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_backup_query: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_criterion: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_menu_names: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_events: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_filterbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_querybuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_appbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_answer: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_metakey: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_rbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_detail_cursor: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_browse_label: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_ids: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_tokenword: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_decplaces: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_id_text: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_names: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_kinds: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_sizes: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_descs: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_topics: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_tempbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_titlebuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceselect_array_menu_ids: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0
