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
cepl_resourceselect_while_begin_73:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_74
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
    JZ R0,cepl_resourceselect_if_end_75
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_75:
    MOV R0,[A3+16]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_77
    JMP cepl_resourceselect_if_end_76
cepl_resourceselect_eq_true_77:
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_76:
    MOV R0,[A3+16]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_78
    MOV R0,[A3+16]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_79
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_79:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,[A3+16]
    MOV R1,#224
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_80
    MOV R0,#2
    MOV [A3+24],R0
cepl_resourceselect_if_end_80:
    MOV R0,[A3+16]
    MOV R1,#240
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_81
    MOV R0,#3
    MOV [A3+24],R0
cepl_resourceselect_if_end_81:
    MOV R0,[A3+16]
    MOV R1,#245
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_82
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_82:
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV R0,[A3+16]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_84
    JMP cepl_resourceselect_if_end_83
cepl_resourceselect_eq_true_84:
    MOV R0,#160
    MOV [A3+28],R0
cepl_resourceselect_if_end_83:
    MOV R0,[A3+16]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_86
    JMP cepl_resourceselect_if_end_85
cepl_resourceselect_eq_true_86:
    MOV R0,#159
    MOV [A3+32],R0
cepl_resourceselect_if_end_85:
    MOV R0,[A3+16]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_88
    JMP cepl_resourceselect_if_end_87
cepl_resourceselect_eq_true_88:
    MOV R0,#144
    MOV [A3+28],R0
cepl_resourceselect_if_end_87:
    MOV R0,[A3+16]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_90
    JMP cepl_resourceselect_if_end_89
cepl_resourceselect_eq_true_90:
    MOV R0,#143
    MOV [A3+32],R0
cepl_resourceselect_if_end_89:
cepl_resourceselect_while_begin_91:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_while_end_92
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_93
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_93:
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
    JZ R0,cepl_resourceselect_if_end_94
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_94:
    MOV R0,[A3+32]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_95
    MOV R0,#0
    JMP cepl_resourceselect_fn_utfok_return_0
cepl_resourceselect_if_end_95:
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
    JMP cepl_resourceselect_while_begin_91
cepl_resourceselect_while_end_92:
cepl_resourceselect_if_end_78:
    JMP cepl_resourceselect_while_begin_73
cepl_resourceselect_while_end_74:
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
cepl_resourceselect_while_begin_96:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_flen
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_97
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
    JZ R0,cepl_resourceselect_eq_true_100
    JMP cepl_resourceselect_if_else_98
cepl_resourceselect_eq_true_100:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_103
    JMP cepl_resourceselect_if_else_101
cepl_resourceselect_eq_true_103:
    MOV R0,#0
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_102
cepl_resourceselect_if_else_101:
    MOV R0,[A3+8]
    MOV R1,#92
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_106
    JMP cepl_resourceselect_if_else_104
cepl_resourceselect_eq_true_106:
    MOV R0,#1
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_105
cepl_resourceselect_if_else_104:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_108
    JMP cepl_resourceselect_if_end_107
cepl_resourceselect_eq_true_108:
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_107:
cepl_resourceselect_if_end_105:
cepl_resourceselect_if_end_102:
    JMP cepl_resourceselect_if_end_99
cepl_resourceselect_if_else_98:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_111
    JMP cepl_resourceselect_if_else_109
cepl_resourceselect_eq_true_111:
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_110
cepl_resourceselect_if_else_109:
    MOV R0,[A3+8]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_114
    JMP cepl_resourceselect_if_else_112
cepl_resourceselect_eq_true_114:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_113
cepl_resourceselect_if_else_112:
    MOV R0,[A3+8]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_117
    JMP cepl_resourceselect_if_else_115
cepl_resourceselect_eq_true_117:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_119
    JMP cepl_resourceselect_if_end_118
cepl_resourceselect_eq_zero_true_119:
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_118:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_116
cepl_resourceselect_if_else_115:
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+8]
    MOV R1,#65
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_120
    MOV R0,#90
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_121
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_121:
cepl_resourceselect_if_end_120:
    MOV R0,[A3+8]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_122
    MOV R0,#122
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
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_126
    JMP cepl_resourceselect_if_else_124
cepl_resourceselect_eq_true_126:
    MOV R0,#0
    MOV [A3+24],R0
cepl_resourceselect_while_begin_127:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_129
    JMP cepl_resourceselect_while_end_128
cepl_resourceselect_eq_true_129:
    MOV R0,[A3+24]
    MOV R1,#15
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_130
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_130:
    MOV R0,[A3+8]
    MOV R1,#65
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_131
    MOV R0,#90
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_132
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#32
    MOV [A0],R0
cepl_resourceselect_if_end_132:
cepl_resourceselect_if_end_131:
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
    JZ R0,cepl_resourceselect_if_end_133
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
    JZ R0,cepl_resourceselect_if_end_134
    MOV R0,#90
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_135
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_135:
cepl_resourceselect_if_end_134:
    MOV R0,[A3+8]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_136
    MOV R0,#122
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
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_139
    JMP cepl_resourceselect_if_end_138
cepl_resourceselect_eq_true_139:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceselect_if_end_138:
cepl_resourceselect_if_end_133:
    JMP cepl_resourceselect_while_begin_127
cepl_resourceselect_while_end_128:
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
    JZ R0,cepl_resourceselect_eq_zero_true_141
    JMP cepl_resourceselect_if_end_140
cepl_resourceselect_eq_zero_true_141:
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_140:
    JMP cepl_resourceselect_if_end_125
cepl_resourceselect_if_else_124:
    MOV R0,[A3+8]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_142
    MOV R0,[A3+8]
    MOV R1,#58
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_143
    MOV R0,[A3+8]
    MOV R1,#61
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_144
    MOV R0,[A3+8]
    MOV R1,#45
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_145
    MOV R0,[A3+8]
    MOV R1,#46
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_146
    MOV R0,[A3+8]
    MOV R1,#48
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_147
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_147:
    MOV R0,#57
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_148
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_148:
cepl_resourceselect_if_end_146:
cepl_resourceselect_if_end_145:
cepl_resourceselect_if_end_144:
cepl_resourceselect_if_end_143:
cepl_resourceselect_if_end_142:
cepl_resourceselect_if_end_125:
cepl_resourceselect_if_end_116:
cepl_resourceselect_if_end_113:
cepl_resourceselect_if_end_110:
cepl_resourceselect_if_end_99:
    JMP cepl_resourceselect_while_begin_96
cepl_resourceselect_while_end_97:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_149
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_149:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_150
    MOV R0,#0
    JMP cepl_resourceselect_fn_filterok_return_1
cepl_resourceselect_if_end_150:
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
cepl_resourceselect_text_cmp_151:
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
    JZ R2,cepl_resourceselect_text_cmp_same_152
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_154
cepl_resourceselect_text_cmp_less_153:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_155
cepl_resourceselect_text_cmp_greater_154:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_155
cepl_resourceselect_text_cmp_same_152:
    JZ R0,cepl_resourceselect_text_cmp_done_155
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_151
cepl_resourceselect_text_cmp_done_155:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_157
    JMP cepl_resourceselect_if_end_156
cepl_resourceselect_eq_zero_true_157:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_156:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_1
cepl_resourceselect_text_cmp_158:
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
    JZ R2,cepl_resourceselect_text_cmp_same_159
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_161
cepl_resourceselect_text_cmp_less_160:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_162
cepl_resourceselect_text_cmp_greater_161:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_162
cepl_resourceselect_text_cmp_same_159:
    JZ R0,cepl_resourceselect_text_cmp_done_162
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_158
cepl_resourceselect_text_cmp_done_162:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_164
    JMP cepl_resourceselect_if_end_163
cepl_resourceselect_eq_zero_true_164:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_163:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_2
cepl_resourceselect_text_cmp_165:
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
    JZ R2,cepl_resourceselect_text_cmp_same_166
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_168
cepl_resourceselect_text_cmp_less_167:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_169
cepl_resourceselect_text_cmp_greater_168:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_169
cepl_resourceselect_text_cmp_same_166:
    JZ R0,cepl_resourceselect_text_cmp_done_169
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_165
cepl_resourceselect_text_cmp_done_169:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_171
    JMP cepl_resourceselect_if_end_170
cepl_resourceselect_eq_zero_true_171:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_170:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_3
cepl_resourceselect_text_cmp_172:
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
    JZ R2,cepl_resourceselect_text_cmp_same_173
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_175
cepl_resourceselect_text_cmp_less_174:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_176
cepl_resourceselect_text_cmp_greater_175:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_176
cepl_resourceselect_text_cmp_same_173:
    JZ R0,cepl_resourceselect_text_cmp_done_176
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_172
cepl_resourceselect_text_cmp_done_176:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_178
    JMP cepl_resourceselect_if_end_177
cepl_resourceselect_eq_zero_true_178:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_177:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_4
cepl_resourceselect_text_cmp_179:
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
    JZ R2,cepl_resourceselect_text_cmp_same_180
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_182
cepl_resourceselect_text_cmp_less_181:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_183
cepl_resourceselect_text_cmp_greater_182:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_183
cepl_resourceselect_text_cmp_same_180:
    JZ R0,cepl_resourceselect_text_cmp_done_183
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_179
cepl_resourceselect_text_cmp_done_183:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_185
    JMP cepl_resourceselect_if_end_184
cepl_resourceselect_eq_zero_true_185:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_184:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_5
cepl_resourceselect_text_cmp_186:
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
    JZ R2,cepl_resourceselect_text_cmp_same_187
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_189
cepl_resourceselect_text_cmp_less_188:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_190
cepl_resourceselect_text_cmp_greater_189:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_190
cepl_resourceselect_text_cmp_same_187:
    JZ R0,cepl_resourceselect_text_cmp_done_190
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_186
cepl_resourceselect_text_cmp_done_190:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_192
    JMP cepl_resourceselect_if_end_191
cepl_resourceselect_eq_zero_true_192:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_191:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_6
cepl_resourceselect_text_cmp_193:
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
    JZ R2,cepl_resourceselect_text_cmp_same_194
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_196
cepl_resourceselect_text_cmp_less_195:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_197
cepl_resourceselect_text_cmp_greater_196:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_197
cepl_resourceselect_text_cmp_same_194:
    JZ R0,cepl_resourceselect_text_cmp_done_197
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_193
cepl_resourceselect_text_cmp_done_197:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_199
    JMP cepl_resourceselect_if_end_198
cepl_resourceselect_eq_zero_true_199:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_198:
    LEA A0,cepl_resourceselect_array_tokenword
    LEA A1,cepl_resourceselect_str_7
cepl_resourceselect_text_cmp_200:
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
    JZ R2,cepl_resourceselect_text_cmp_same_201
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_203
cepl_resourceselect_text_cmp_less_202:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_204
cepl_resourceselect_text_cmp_greater_203:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_204
cepl_resourceselect_text_cmp_same_201:
    JZ R0,cepl_resourceselect_text_cmp_done_204
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_200
cepl_resourceselect_text_cmp_done_204:
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_resourceselect_eq_zero_true_206
    JMP cepl_resourceselect_if_end_205
cepl_resourceselect_eq_zero_true_206:
    MOV R0,#1
    JMP cepl_resourceselect_fn_keywordok_return_2
cepl_resourceselect_if_end_205:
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
    JZ R0,cepl_resourceselect_if_else_207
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
    JMP cepl_resourceselect_if_end_208
cepl_resourceselect_if_else_207:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_valid
    MOV [A1],R0
cepl_resourceselect_if_end_208:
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
    JZ R3,cepl_resourceselect_text_copy_trunc_212
cepl_resourceselect_text_copy_209:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_210
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_211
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
    JMP cepl_resourceselect_text_copy_209
cepl_resourceselect_text_copy_last_210:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_211
    JMP cepl_resourceselect_text_copy_trunc_212
cepl_resourceselect_text_copy_fit_211:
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
    JMP cepl_resourceselect_text_copy_done_213
cepl_resourceselect_text_copy_trunc_212:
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
cepl_resourceselect_text_copy_done_213:
    LEA A1,cepl_resourceselect_data_temp
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_temp
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_214
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_valid
    MOV [A1],R0
    JMP cepl_resourceselect_fn_append_text_return_4
cepl_resourceselect_if_end_214:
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
cepl_resourceselect_while_begin_215:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_while_end_216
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
    JMP cepl_resourceselect_while_begin_215
cepl_resourceselect_while_end_216:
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
    JZ R0,cepl_resourceselect_if_end_217
    MOV R0,#40
    CALL A2,cepl_resourceselect_fn_append_byte
    LEA A1,cepl_resourceselect_data_filterstr
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_append_text
    LEA A0,cepl_resourceselect_str_8
    CALL A2,cepl_resourceselect_fn_append_text
cepl_resourceselect_if_end_217:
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
cepl_resourceselect_while_begin_218:
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_219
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
    JZ R0,cepl_resourceselect_eq_true_221
    JMP cepl_resourceselect_if_end_220
cepl_resourceselect_eq_true_221:
    MOV R0,#92
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_if_end_220:
    MOV R0,[A3+20]
    MOV R1,#92
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_223
    JMP cepl_resourceselect_if_end_222
cepl_resourceselect_eq_true_223:
    MOV R0,#92
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_if_end_222:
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
    JMP cepl_resourceselect_while_begin_218
cepl_resourceselect_while_end_219:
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
    JZ R0,cepl_resourceselect_eq_zero_true_225
    JMP cepl_resourceselect_if_end_224
cepl_resourceselect_eq_zero_true_225:
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_224:
    MOV R0,#10
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_226
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_226:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#48
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_228
    JMP cepl_resourceselect_if_end_227
cepl_resourceselect_eq_true_228:
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_227:
    LEA A0,cepl_resourceselect_array_appbuf
    LEA A1,cepl_resourceselect_str_9
    MOV R3,#249
    JZ R3,cepl_resourceselect_text_copy_trunc_232
cepl_resourceselect_text_copy_229:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_230
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_231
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
    JMP cepl_resourceselect_text_copy_229
cepl_resourceselect_text_copy_last_230:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_231
    JMP cepl_resourceselect_text_copy_trunc_232
cepl_resourceselect_text_copy_fit_231:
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
    JMP cepl_resourceselect_text_copy_done_233
cepl_resourceselect_text_copy_trunc_232:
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
cepl_resourceselect_text_copy_done_233:
    LEA A1,cepl_resourceselect_data_temp
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_appbuf
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
cepl_resourceselect_while_begin_234:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_235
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
    JZ R0,cepl_resourceselect_if_end_236
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_236:
    MOV R0,#57
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_237
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_237:
    MOV R0,[A3]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_239
    JMP cepl_resourceselect_if_end_238
cepl_resourceselect_eq_true_239:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_241
    JMP cepl_resourceselect_if_end_240
cepl_resourceselect_eq_zero_true_241:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_242
    MOV R0,#0
    JMP cepl_resourceselect_fn_decimal_ok_return_7
cepl_resourceselect_if_end_242:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_243
    MOV R0,#1
    MOV [A3+16],R0
cepl_resourceselect_if_end_243:
cepl_resourceselect_if_end_240:
cepl_resourceselect_if_end_238:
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
    JMP cepl_resourceselect_while_begin_234
cepl_resourceselect_while_end_235:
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
cepl_resourceselect_while_begin_244:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_245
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
    JZ R0,cepl_resourceselect_if_end_246
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_246:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_249
    JMP cepl_resourceselect_if_else_247
cepl_resourceselect_eq_true_249:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_252
    JMP cepl_resourceselect_if_else_250
cepl_resourceselect_eq_true_252:
    MOV R0,#0
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_251
cepl_resourceselect_if_else_250:
    MOV R0,[A3+8]
    MOV R1,#92
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_255
    JMP cepl_resourceselect_if_else_253
cepl_resourceselect_eq_true_255:
    MOV R0,#1
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_254
cepl_resourceselect_if_else_253:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_257
    JMP cepl_resourceselect_if_end_256
cepl_resourceselect_eq_true_257:
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_256:
cepl_resourceselect_if_end_254:
cepl_resourceselect_if_end_251:
    JMP cepl_resourceselect_if_end_248
cepl_resourceselect_if_else_247:
    MOV R0,[A3+8]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_260
    JMP cepl_resourceselect_if_else_258
cepl_resourceselect_eq_true_260:
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_259
cepl_resourceselect_if_else_258:
    MOV R0,[A3+8]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_263
    JMP cepl_resourceselect_if_else_261
cepl_resourceselect_eq_true_263:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_262
cepl_resourceselect_if_else_261:
    MOV R0,[A3+8]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_265
    JMP cepl_resourceselect_if_end_264
cepl_resourceselect_eq_true_265:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_267
    JMP cepl_resourceselect_if_end_266
cepl_resourceselect_eq_zero_true_267:
    MOV R0,#0
    JMP cepl_resourceselect_fn_expression_boundary_return_8
cepl_resourceselect_if_end_266:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_resourceselect_if_end_264:
cepl_resourceselect_if_end_262:
cepl_resourceselect_if_end_259:
cepl_resourceselect_if_end_248:
    JMP cepl_resourceselect_while_begin_244
cepl_resourceselect_while_end_245:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_268
    MOV R0,#0
    JMP cepl_resourceselect_fn_expression_boundary_return_8
cepl_resourceselect_if_end_268:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_269
    MOV R0,#0
    JMP cepl_resourceselect_fn_expression_boundary_return_8
cepl_resourceselect_if_end_269:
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
cepl_resourceselect_text_len_pair_272:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_271
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_271
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_270
    JMP cepl_resourceselect_text_len_pair_272
cepl_resourceselect_text_len_270:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_271
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_270
cepl_resourceselect_text_len_done_271:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_utfok
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_274
    JMP cepl_resourceselect_if_end_273
cepl_resourceselect_eq_zero_true_274:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_273:
    CALL A2,cepl_resourceselect_fn_prefix
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_276
    JMP cepl_resourceselect_if_end_275
cepl_resourceselect_eq_zero_true_276:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_279
    JMP cepl_resourceselect_if_else_277
cepl_resourceselect_eq_zero_true_279:
    LEA A0,cepl_resourceselect_str_10
    CALL A2,cepl_resourceselect_fn_append_text
    JMP cepl_resourceselect_if_end_278
cepl_resourceselect_if_else_277:
    LEA A0,cepl_resourceselect_str_11
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_append_quoted
cepl_resourceselect_if_end_278:
cepl_resourceselect_if_end_275:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_281
    JMP cepl_resourceselect_if_end_280
cepl_resourceselect_eq_true_281:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_283
    JMP cepl_resourceselect_if_end_282
cepl_resourceselect_eq_zero_true_283:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_282:
    MOV R0,#128
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_284
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_284:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceselect_while_begin_285:
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_286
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
    JZ R0,cepl_resourceselect_if_end_287
    MOV R0,#2
    MOV [A3+12],R0
cepl_resourceselect_if_end_287:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_285
cepl_resourceselect_while_end_286:
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_288
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_288:
    LEA A0,cepl_resourceselect_str_12
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_append_quoted
cepl_resourceselect_if_end_280:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_290
    JMP cepl_resourceselect_if_end_289
cepl_resourceselect_eq_true_290:
    MOV R0,#128
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_291
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_291:
    LEA A0,cepl_resourceselect_array_metakey
    MOV R0,#0
    MOV R3,#48
cepl_resourceselect_text_len_pair_294:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_293
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_293
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_292
    JMP cepl_resourceselect_text_len_pair_294
cepl_resourceselect_text_len_292:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_293
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_292
cepl_resourceselect_text_len_done_293:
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
cepl_resourceselect_if_end_289:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_296
    JMP cepl_resourceselect_if_end_295
cepl_resourceselect_eq_true_296:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_298
    JMP cepl_resourceselect_if_end_297
cepl_resourceselect_eq_zero_true_298:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_297:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceselect_while_begin_299:
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_300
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
    JZ R0,cepl_resourceselect_if_end_301
    MOV R0,#2
    MOV [A3+12],R0
cepl_resourceselect_if_end_301:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_299
cepl_resourceselect_while_end_300:
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_302
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_302:
    LEA A0,cepl_resourceselect_str_14
    CALL A2,cepl_resourceselect_fn_append_text
    MOV R0,[A3+4]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_append_quoted
cepl_resourceselect_if_end_295:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_304
    JMP cepl_resourceselect_if_end_303
cepl_resourceselect_eq_true_304:
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_expression_boundary
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_306
    JMP cepl_resourceselect_if_end_305
cepl_resourceselect_eq_zero_true_306:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_305:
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
cepl_resourceselect_if_end_303:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_308
    JMP cepl_resourceselect_if_end_307
cepl_resourceselect_eq_true_308:
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_310
    JMP cepl_resourceselect_if_end_309
cepl_resourceselect_eq_zero_true_310:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_309:
    LEA A0,cepl_resourceselect_str_15
    CALL A2,cepl_resourceselect_fn_append_text
    LEA A0,cepl_resourceselect_array_answer
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_append_text
cepl_resourceselect_if_end_307:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_312
    JMP cepl_resourceselect_if_end_311
cepl_resourceselect_eq_true_312:
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_314
    JMP cepl_resourceselect_if_end_313
cepl_resourceselect_eq_zero_true_314:
    MOV R0,#0
    JMP cepl_resourceselect_fn_build_query_return_9
cepl_resourceselect_if_end_313:
    LEA A0,cepl_resourceselect_str_16
    CALL A2,cepl_resourceselect_fn_append_text
    LEA A0,cepl_resourceselect_array_answer
    LEA A1,cepl_resourceselect_data_querystr
    MOV [A1],A0
    LEA A1,cepl_resourceselect_data_querystr
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_append_text
cepl_resourceselect_if_end_311:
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
cepl_resourceselect_while_begin_315:
    MOV R0,[A3+16]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_316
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
cepl_resourceselect_while_begin_317:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_319
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_320
cepl_resourceselect_u32_lt_heq_319:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_resourceselect_u32_lt_done_320:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_318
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
    JMP cepl_resourceselect_while_begin_317
cepl_resourceselect_while_end_318:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_321
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_321:
    MOV R0,[A3+16]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_323
    JMP cepl_resourceselect_if_end_322
cepl_resourceselect_eq_true_323:
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_322:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_325
    JMP cepl_resourceselect_if_end_324
cepl_resourceselect_eq_true_325:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#48
    MOV [A0],R0
    MOV R0,[A3+20]
    CALL A2,cepl_resourceselect_fn_append_byte
cepl_resourceselect_if_end_324:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_315
cepl_resourceselect_while_end_316:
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
    JZ R0,cepl_resourceselect_if_end_326
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_326:
cepl_resourceselect_while_begin_327:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceselect_event_bounded_329
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceselect_event_done_330
cepl_resourceselect_event_bounded_329:
    LEA A0,cepl_resourceselect_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceselect_abi_after_331
    JMP A1
cepl_resourceselect_abi_after_331:
cepl_resourceselect_event_done_330:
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
    JZ R0,cepl_resourceselect_if_end_332
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_332:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_334
    JMP cepl_resourceselect_if_end_333
cepl_resourceselect_eq_zero_true_334:
    LEA A0,cepl_resourceselect_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_336
    JMP cepl_resourceselect_if_end_335
cepl_resourceselect_eq_true_336:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_335:
cepl_resourceselect_if_end_333:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_339
    JMP cepl_resourceselect_if_else_337
cepl_resourceselect_eq_true_339:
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
    JMP cepl_resourceselect_if_end_338
cepl_resourceselect_if_else_337:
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
cepl_resourceselect_if_end_338:
    LEA A0,cepl_resourceselect_data_accepted
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_341
    JMP cepl_resourceselect_if_end_340
cepl_resourceselect_eq_true_341:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_340:
    LEA A0,cepl_resourceselect_data_accepted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_343
    JMP cepl_resourceselect_if_end_342
cepl_resourceselect_eq_true_343:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_346
    JMP cepl_resourceselect_if_else_344
cepl_resourceselect_eq_true_346:
    SEARCH STATUS
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_345
cepl_resourceselect_if_else_344:
    FILE STATUS
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
cepl_resourceselect_if_end_345:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_347
    MOV R0,#5
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_347:
    MOV R0,#1
    JMP cepl_resourceselect_fn_wait_reply_return_11
cepl_resourceselect_if_end_342:
    JMP cepl_resourceselect_while_begin_327
cepl_resourceselect_while_end_328:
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
    JZ R0,cepl_resourceselect_eq_true_350
    JMP cepl_resourceselect_if_else_348
cepl_resourceselect_eq_true_350:
    LEA A0,cepl_resourceselect_data_host_cols
    MOV R0,[A0]
    MOV [A3+4],R0
    LEA A0,cepl_resourceselect_data_host_rows
    MOV R0,[A0]
    MOV [A3+8],R0
    JMP cepl_resourceselect_if_end_349
cepl_resourceselect_if_else_348:
    TERMINAL FORGET
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_353
    JMP cepl_resourceselect_if_else_351
cepl_resourceselect_eq_true_353:
    TERMINAL QUERY_UI
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_352
cepl_resourceselect_if_else_351:
    TERMINAL QUERY
    MOV [A3+12],R0
cepl_resourceselect_if_end_352:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_354
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    JMP cepl_resourceselect_fn_display_setup_return_12
cepl_resourceselect_if_end_354:
    TERMINAL COLUMNS
    MOV [A3+4],R0
    TERMINAL ROWS
    MOV [A3+8],R0
cepl_resourceselect_if_end_349:
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_356
    JMP cepl_resourceselect_if_end_355
cepl_resourceselect_eq_true_356:
    MOV R0,[A3+4]
    MOV R1,#80
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_357
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
cepl_resourceselect_if_end_357:
    MOV R0,[A3+8]
    MOV R1,#30
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_358
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
cepl_resourceselect_if_end_358:
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_360
    JMP cepl_resourceselect_if_end_359
cepl_resourceselect_eq_true_360:
    MOV R0,#0
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_361
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
cepl_resourceselect_if_end_361:
cepl_resourceselect_if_end_359:
cepl_resourceselect_if_end_355:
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
    JZ R0,cepl_resourceselect_if_end_362
    MOV R0,#170
    LEA A1,cepl_resourceselect_data_wide
    MOV [A1],R0
cepl_resourceselect_if_end_362:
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
    JZ R0,cepl_resourceselect_if_end_363
    MOV R0,[A3+8]
    MOV R1,#16
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_364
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
    JZ R0,cepl_resourceselect_if_end_365
    MOV R0,#60
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
cepl_resourceselect_if_end_365:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_detail_sub_page
    MOV [A1],R0
cepl_resourceselect_while_begin_366:
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_367
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_detail_sub_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_366
cepl_resourceselect_while_end_367:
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
    JZ R0,cepl_resourceselect_if_end_368
    MOV R0,#60
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
cepl_resourceselect_if_end_368:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_detail_meta_page
    MOV [A1],R0
cepl_resourceselect_while_begin_369:
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    MOV R1,#5
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_370
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-5
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_detail_meta_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_369
cepl_resourceselect_while_end_370:
cepl_resourceselect_if_end_364:
cepl_resourceselect_if_end_363:
    MOV R0,[A3+4]
    MOV R1,#64
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_371
    MOV R0,[A3+8]
    MOV R1,#20
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_372
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_info_mode
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,#80
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_373
    MOV R0,#50
    LEA A1,cepl_resourceselect_data_desc_limit
    MOV [A1],R0
    MOV R0,#18
    LEA A1,cepl_resourceselect_data_sub_limit
    MOV [A1],R0
cepl_resourceselect_if_end_373:
    MOV R0,[A3+4]
    MOV R1,#120
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_374
    MOV R0,#48
    LEA A1,cepl_resourceselect_data_sub_limit
    MOV [A1],R0
    MOV R0,#48
    LEA A1,cepl_resourceselect_data_type_limit
    MOV [A1],R0
cepl_resourceselect_if_end_374:
cepl_resourceselect_if_end_372:
cepl_resourceselect_if_end_371:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_377
    JMP cepl_resourceselect_if_else_375
cepl_resourceselect_eq_true_377:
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
    JZ R0,cepl_resourceselect_if_end_378
    MOV R0,[A3+4]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
cepl_resourceselect_if_end_378:
    JMP cepl_resourceselect_if_end_376
cepl_resourceselect_if_else_375:
    MOV R0,[A3+4]
    MOV R1,#20
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_379
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-16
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
cepl_resourceselect_if_end_379:
cepl_resourceselect_if_end_376:
    MOV R0,[A3+8]
    MOV R1,#10
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_381
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-8
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_384
    JMP cepl_resourceselect_if_else_382
cepl_resourceselect_eq_true_384:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
    MOV R0,#180
    LEA A1,cepl_resourceselect_data_row_budget
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_385
    MOV R0,#180
    LEA A1,cepl_resourceselect_data_row_budget
    MOV [A1],R0
cepl_resourceselect_if_end_385:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_page_limit
    MOV [A1],R0
cepl_resourceselect_while_begin_386:
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_387
    LEA A0,cepl_resourceselect_data_row_budget
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_386
cepl_resourceselect_while_end_387:
    JMP cepl_resourceselect_if_end_383
cepl_resourceselect_if_else_382:
    MOV R0,#60
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_388
    MOV R0,#60
    MOV [A3+8],R0
cepl_resourceselect_if_end_388:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_page_limit
    MOV [A1],R0
cepl_resourceselect_if_end_383:
cepl_resourceselect_if_end_381:
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_390
    JMP cepl_resourceselect_if_end_389
cepl_resourceselect_eq_true_390:
    MOV R0,#12
    LEA A1,cepl_resourceselect_data_page_limit
    MOV [A1],R0
cepl_resourceselect_if_end_389:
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
    JZ R0,cepl_resourceselect_eq_zero_true_392
    JMP cepl_resourceselect_if_end_391
cepl_resourceselect_eq_zero_true_392:
    MOV R0,#0
    JMP cepl_resourceselect_fn_fetch_return_13
cepl_resourceselect_if_end_391:
    SEARCH COUNT
    LEA A1,cepl_resourceselect_data_cnt
    MOV [A1],R0
    SEARCH NEXT
    LEA A1,cepl_resourceselect_data_nextcursor
    MOV [A1],A0
cepl_resourceselect_while_begin_393:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_394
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
    JMP cepl_resourceselect_while_begin_393
cepl_resourceselect_while_end_394:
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
cepl_resourceselect_while_begin_395:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_396
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_397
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
    JZ R0,cepl_resourceselect_eq_true_401
    JMP cepl_resourceselect_if_else_399
cepl_resourceselect_eq_true_401:
    MOV R0,[A3]
    MOV [A3+4],R0
    JMP cepl_resourceselect_if_end_400
cepl_resourceselect_if_else_399:
    MOV R0,[A3+44]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_404
    JMP cepl_resourceselect_if_else_402
cepl_resourceselect_eq_true_404:
    MOV R0,[A3]
    MOV [A3+4],R0
    JMP cepl_resourceselect_if_end_403
cepl_resourceselect_if_else_402:
    MOV R0,[A3+44]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_405
    MOV R0,[A3+44]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_407
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceselect_if_end_407:
    MOV R0,[A3+44]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_409
    JMP cepl_resourceselect_if_end_408
cepl_resourceselect_eq_true_409:
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceselect_if_end_408:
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
    JMP cepl_resourceselect_if_end_406
cepl_resourceselect_if_else_405:
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+44]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_410
    MOV R0,#1
    MOV [A3+32],R0
    JMP cepl_resourceselect_if_end_411
cepl_resourceselect_if_else_410:
    MOV R0,[A3+44]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_412
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_413
cepl_resourceselect_if_else_412:
    MOV R0,[A3+44]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_414
    MOV R0,#2
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_415
cepl_resourceselect_if_else_414:
    MOV R0,[A3+44]
    MOV R1,#245
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_416
    MOV R0,#3
    MOV [A3+12],R0
    JMP cepl_resourceselect_if_end_417
cepl_resourceselect_if_else_416:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_417:
cepl_resourceselect_if_end_415:
cepl_resourceselect_if_end_413:
cepl_resourceselect_if_end_411:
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
    JZ R0,cepl_resourceselect_if_end_418
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_418:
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
    JZ R0,cepl_resourceselect_if_end_419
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
cepl_resourceselect_if_end_419:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV R0,[A3+44]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_421
    JMP cepl_resourceselect_if_end_420
cepl_resourceselect_eq_true_421:
    MOV R0,#160
    MOV [A3+36],R0
cepl_resourceselect_if_end_420:
    MOV R0,[A3+44]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_423
    JMP cepl_resourceselect_if_end_422
cepl_resourceselect_eq_true_423:
    MOV R0,#159
    MOV [A3+40],R0
cepl_resourceselect_if_end_422:
    MOV R0,[A3+44]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_425
    JMP cepl_resourceselect_if_end_424
cepl_resourceselect_eq_true_425:
    MOV R0,#144
    MOV [A3+36],R0
cepl_resourceselect_if_end_424:
    MOV R0,[A3+44]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_427
    JMP cepl_resourceselect_if_end_426
cepl_resourceselect_eq_true_427:
    MOV R0,#143
    MOV [A3+40],R0
cepl_resourceselect_if_end_426:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_429
    JMP cepl_resourceselect_if_end_428
cepl_resourceselect_eq_zero_true_429:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceselect_while_begin_430:
    MOV R0,[A3+28]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_431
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
    JZ R0,cepl_resourceselect_if_end_432
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_432:
    MOV R0,[A3+40]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_433
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_433:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_430
cepl_resourceselect_while_end_431:
cepl_resourceselect_if_end_428:
    MOV R0,[A3+44]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_435
    JMP cepl_resourceselect_if_end_434
cepl_resourceselect_eq_true_435:
    MOV R0,[A3+48]
    MOV R1,#160
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_436
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_436:
cepl_resourceselect_if_end_434:
    MOV R0,[A3+44]
    MOV R1,#239
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_438
    JMP cepl_resourceselect_if_end_437
cepl_resourceselect_eq_true_438:
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_440
    JMP cepl_resourceselect_if_end_439
cepl_resourceselect_eq_true_440:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_442
    JMP cepl_resourceselect_if_end_441
cepl_resourceselect_eq_zero_true_442:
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
    JZ R0,cepl_resourceselect_eq_true_444
    JMP cepl_resourceselect_if_end_443
cepl_resourceselect_eq_true_444:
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
    JZ R0,cepl_resourceselect_eq_true_446
    JMP cepl_resourceselect_if_end_445
cepl_resourceselect_eq_true_446:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceselect_if_end_445:
cepl_resourceselect_if_end_443:
cepl_resourceselect_if_end_441:
cepl_resourceselect_if_end_439:
cepl_resourceselect_if_end_437:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_449
    JMP cepl_resourceselect_if_else_447
cepl_resourceselect_eq_true_449:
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
    JMP cepl_resourceselect_if_end_448
cepl_resourceselect_if_else_447:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceselect_while_begin_450:
    MOV R0,[A3+28]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_451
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
    JMP cepl_resourceselect_while_begin_450
cepl_resourceselect_while_end_451:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
cepl_resourceselect_if_end_448:
cepl_resourceselect_if_end_406:
cepl_resourceselect_if_end_403:
cepl_resourceselect_if_end_400:
    JMP cepl_resourceselect_if_end_398
cepl_resourceselect_if_else_397:
    MOV R0,[A3]
    MOV [A3+4],R0
cepl_resourceselect_if_end_398:
    JMP cepl_resourceselect_while_begin_395
cepl_resourceselect_while_end_396:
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
    JZ R0,cepl_resourceselect_eq_zero_true_453
    JMP cepl_resourceselect_if_end_452
cepl_resourceselect_eq_zero_true_453:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_455
    JMP cepl_resourceselect_if_end_454
cepl_resourceselect_eq_true_455:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_457
    JMP cepl_resourceselect_if_end_456
cepl_resourceselect_eq_true_457:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_name_deleted
    MOV [A1],R0
    LEA A0,cepl_resourceselect_str_17
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_458
    JMP A1
cepl_resourceselect_abi_after_458:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_name_return_15
cepl_resourceselect_if_end_456:
cepl_resourceselect_if_end_454:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_name_return_15
cepl_resourceselect_if_end_452:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE NAME_DATA A0 R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_460
    JMP cepl_resourceselect_if_end_459
cepl_resourceselect_eq_true_460:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_name_return_15
cepl_resourceselect_if_end_459:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_463
    JMP cepl_resourceselect_if_else_461
cepl_resourceselect_eq_zero_true_463:
    LEA A0,cepl_resourceselect_str_18
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_464
    JMP A1
cepl_resourceselect_abi_after_464:
    JMP cepl_resourceselect_if_end_462
cepl_resourceselect_if_else_461:
    MOV R0,[A3+8]
    MOV [A3+12],R0
    MOV R0,[A3+8]
    CALL A2,cepl_resourceselect_fn_build_label
    MOV [A3+8],R0
    LEA A0,cepl_resourceselect_array_browse_label
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_465
    JMP A1
cepl_resourceselect_abi_after_465:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_467
    JMP cepl_resourceselect_if_end_466
cepl_resourceselect_eq_true_467:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_468
    LEA A0,cepl_resourceselect_str_19
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_469
    JMP A1
cepl_resourceselect_abi_after_469:
cepl_resourceselect_if_end_468:
cepl_resourceselect_if_end_466:
cepl_resourceselect_if_end_462:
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
    JZ R0,cepl_resourceselect_eq_zero_true_472
    JMP cepl_resourceselect_if_else_470
cepl_resourceselect_eq_zero_true_472:
    LEA A0,cepl_resourceselect_str_20
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_473
    JMP A1
cepl_resourceselect_abi_after_473:
    JMP cepl_resourceselect_if_end_471
cepl_resourceselect_if_else_470:
    LEA A0,cepl_resourceselect_array_browse_label
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_474
    JMP A1
cepl_resourceselect_abi_after_474:
cepl_resourceselect_if_end_471:
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_475
    LEA A0,cepl_resourceselect_str_19
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_476
    JMP A1
cepl_resourceselect_abi_after_476:
cepl_resourceselect_if_end_475:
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
    JZ R0,cepl_resourceselect_eq_true_478
    JMP cepl_resourceselect_if_end_477
cepl_resourceselect_eq_true_478:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_477:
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
    JZ R0,cepl_resourceselect_eq_zero_true_481
    JMP cepl_resourceselect_if_else_479
cepl_resourceselect_eq_zero_true_481:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_482
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_482:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_483
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_483:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_480
cepl_resourceselect_if_else_479:
    FILE META_TYPE
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_485
    JMP cepl_resourceselect_if_end_484
cepl_resourceselect_eq_zero_true_485:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_487
    JMP cepl_resourceselect_if_end_486
cepl_resourceselect_eq_true_487:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_486:
    MOV R0,[A3+16]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_489
    JMP cepl_resourceselect_if_end_488
cepl_resourceselect_eq_true_489:
    LEA A0,cepl_resourceselect_array_rbuf
    LEA A1,cepl_resourceselect_str_3
cepl_resourceselect_text_cmp_490:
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
    JZ R2,cepl_resourceselect_text_cmp_same_491
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_493
cepl_resourceselect_text_cmp_less_492:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_494
cepl_resourceselect_text_cmp_greater_493:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_494
cepl_resourceselect_text_cmp_same_491:
    JZ R0,cepl_resourceselect_text_cmp_done_494
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_490
cepl_resourceselect_text_cmp_done_494:
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_496
    JMP cepl_resourceselect_if_end_495
cepl_resourceselect_eq_zero_true_496:
    LEA A0,cepl_resourceselect_str_22
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_497
    JMP A1
cepl_resourceselect_abi_after_497:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_495:
cepl_resourceselect_if_end_488:
cepl_resourceselect_if_end_484:
cepl_resourceselect_if_end_480:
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
    JZ R0,cepl_resourceselect_eq_zero_true_499
    JMP cepl_resourceselect_if_end_498
cepl_resourceselect_eq_zero_true_499:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_500
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_500:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_501
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_501:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    LEA A0,cepl_resourceselect_str_24
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_502
    JMP A1
cepl_resourceselect_abi_after_502:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_498:
    FILE META_TYPE
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_503
    LEA A0,cepl_resourceselect_str_25
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_504
    JMP A1
cepl_resourceselect_abi_after_504:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_503:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_506
    JMP cepl_resourceselect_if_end_505
cepl_resourceselect_eq_true_506:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_505:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_508
    JMP cepl_resourceselect_if_end_507
cepl_resourceselect_eq_zero_true_508:
    LEA A0,cepl_resourceselect_str_26
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_509
    JMP A1
cepl_resourceselect_abi_after_509:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_type_return_17
cepl_resourceselect_if_end_507:
    LEA A0,cepl_resourceselect_str_27
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_510
    JMP A1
cepl_resourceselect_abi_after_510:
    MOV R0,[A3+16]
    LEA A0,cepl_resourceselect_data_type_limit
    MOV R1,[A0]
    CALL A2,cepl_resourceselect_fn_print_info_label
    LEA A0,cepl_resourceselect_str_28
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_511
    JMP A1
cepl_resourceselect_abi_after_511:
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
    LEA A2,cepl_resourceselect_abi_after_512
    JMP A1
cepl_resourceselect_abi_after_512:
    LEA A0,cepl_resourceselect_data_name_deleted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_514
    JMP cepl_resourceselect_if_end_513
cepl_resourceselect_eq_true_514:
    LEA A0,cepl_resourceselect_str_30
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_515
    JMP A1
cepl_resourceselect_abi_after_515:
    LEA A0,cepl_resourceselect_str_31
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_516
    JMP A1
cepl_resourceselect_abi_after_516:
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_513:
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
    JZ R0,cepl_resourceselect_eq_zero_true_519
    JMP cepl_resourceselect_if_else_517
cepl_resourceselect_eq_zero_true_519:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_522
    JMP cepl_resourceselect_if_else_520
cepl_resourceselect_eq_true_522:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_525
    JMP cepl_resourceselect_if_else_523
cepl_resourceselect_eq_true_525:
    LEA A0,cepl_resourceselect_str_33
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_526
    JMP A1
cepl_resourceselect_abi_after_526:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_524
cepl_resourceselect_if_else_523:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_524:
    JMP cepl_resourceselect_if_end_521
cepl_resourceselect_if_else_520:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_521:
    JMP cepl_resourceselect_if_end_518
cepl_resourceselect_if_else_517:
    FILE META_TYPE
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_529
    JMP cepl_resourceselect_if_else_527
cepl_resourceselect_eq_zero_true_529:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_531
    JMP cepl_resourceselect_if_end_530
cepl_resourceselect_eq_true_531:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_530:
    MOV R0,[A3+12]
    LEA A0,cepl_resourceselect_data_desc_limit
    MOV R1,[A0]
    CALL A2,cepl_resourceselect_fn_print_info_label
    JMP cepl_resourceselect_if_end_528
cepl_resourceselect_if_else_527:
    LEA A0,cepl_resourceselect_str_34
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_532
    JMP A1
cepl_resourceselect_abi_after_532:
cepl_resourceselect_if_end_528:
cepl_resourceselect_if_end_518:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_533
    JMP A1
cepl_resourceselect_abi_after_533:
    LEA A0,cepl_resourceselect_str_35
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_534
    JMP A1
cepl_resourceselect_abi_after_534:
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
    JZ R0,cepl_resourceselect_eq_zero_true_536
    JMP cepl_resourceselect_if_end_535
cepl_resourceselect_eq_zero_true_536:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_538
    JMP cepl_resourceselect_if_end_537
cepl_resourceselect_eq_true_538:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_540
    JMP cepl_resourceselect_if_end_539
cepl_resourceselect_eq_true_540:
    LEA A0,cepl_resourceselect_str_37
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_541
    JMP A1
cepl_resourceselect_abi_after_541:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_539:
cepl_resourceselect_if_end_537:
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_535:
    FILE SUBJECT_COUNT
    MOV [A3+20],R0
    FILE SUBJECT_MORE
    MOV [A3+24],R0
    MOV R0,#2
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_542
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_542:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_545
    JMP cepl_resourceselect_if_else_543
cepl_resourceselect_eq_zero_true_545:
    LEA A0,cepl_resourceselect_str_38
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_546
    JMP A1
cepl_resourceselect_abi_after_546:
    JMP cepl_resourceselect_if_end_544
cepl_resourceselect_if_else_543:
cepl_resourceselect_while_begin_547:
    MOV R0,[A3+28]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_548
    MOV R0,[A3+28]
    JZ R0,cepl_resourceselect_if_end_549
    LEA A0,cepl_resourceselect_str_39
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_550
    JMP A1
cepl_resourceselect_abi_after_550:
cepl_resourceselect_if_end_549:
    MOV R0,[A3+28]
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_552
    JMP cepl_resourceselect_if_end_551
cepl_resourceselect_eq_true_552:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_print_info_return_18
cepl_resourceselect_if_end_551:
    MOV R0,[A3+12]
    LEA A0,cepl_resourceselect_data_sub_limit
    MOV R1,[A0]
    CALL A2,cepl_resourceselect_fn_print_info_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_547
cepl_resourceselect_while_end_548:
cepl_resourceselect_if_end_544:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_if_end_553
    LEA A0,cepl_resourceselect_str_40
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_554
    JMP A1
cepl_resourceselect_abi_after_554:
cepl_resourceselect_if_end_553:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_555
    JMP A1
cepl_resourceselect_abi_after_555:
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
    JZ R0,cepl_resourceselect_eq_zero_true_557
    JMP cepl_resourceselect_if_end_556
cepl_resourceselect_eq_zero_true_557:
    LEA A0,cepl_resourceselect_str_41
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_558
    JMP A1
cepl_resourceselect_abi_after_558:
    JMP cepl_resourceselect_fn_detail_text_return_19
cepl_resourceselect_if_end_556:
cepl_resourceselect_while_begin_559:
    MOV R0,[A3+8]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_560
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
    JZ R0,cepl_resourceselect_if_end_561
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
cepl_resourceselect_if_end_561:
    MOV R0,[A3+12]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_563
    JMP cepl_resourceselect_if_end_562
cepl_resourceselect_eq_true_563:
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
cepl_resourceselect_if_end_562:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_559
cepl_resourceselect_while_end_560:
    LEA A0,cepl_resourceselect_data_label_limit
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV R0,#64
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
cepl_resourceselect_while_begin_564:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_while_end_565
    MOV R0,[A3+4]
    CALL A2,cepl_resourceselect_fn_build_label
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_array_browse_label
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_566
    JMP A1
cepl_resourceselect_abi_after_566:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_567
    JMP A1
cepl_resourceselect_abi_after_567:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_569
    JMP cepl_resourceselect_if_end_568
cepl_resourceselect_eq_zero_true_569:
    MOV R0,[A3+28]
    LEA A1,cepl_resourceselect_data_label_limit
    MOV [A1],R0
    JMP cepl_resourceselect_fn_detail_text_return_19
cepl_resourceselect_if_end_568:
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
cepl_resourceselect_while_begin_570:
    MOV R0,[A3+8]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_571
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
    JMP cepl_resourceselect_while_begin_570
cepl_resourceselect_while_end_571:
    JMP cepl_resourceselect_while_begin_564
cepl_resourceselect_while_end_565:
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
    JZ R0,cepl_resourceselect_eq_true_573
    JMP cepl_resourceselect_if_end_572
cepl_resourceselect_eq_true_573:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_575
    JMP cepl_resourceselect_if_end_574
cepl_resourceselect_eq_true_575:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_missing_return_20
cepl_resourceselect_if_end_574:
cepl_resourceselect_if_end_572:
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
    JZ R0,cepl_resourceselect_eq_zero_true_577
    JMP cepl_resourceselect_if_end_576
cepl_resourceselect_eq_zero_true_577:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_579
    JMP cepl_resourceselect_if_end_578
cepl_resourceselect_eq_true_579:
    LEA A0,cepl_resourceselect_str_42
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_580
    JMP A1
cepl_resourceselect_abi_after_580:
cepl_resourceselect_if_end_578:
    MOV R0,[A3+12]
    JMP cepl_resourceselect_fn_detail_meta_return_21
cepl_resourceselect_if_end_576:
    FILE META_TYPE
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_582
    JMP cepl_resourceselect_if_end_581
cepl_resourceselect_eq_true_582:
    LEA A0,cepl_resourceselect_str_43
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_583
    JMP A1
cepl_resourceselect_abi_after_583:
cepl_resourceselect_if_end_581:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_585
    JMP cepl_resourceselect_if_end_584
cepl_resourceselect_eq_true_585:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_meta_return_21
cepl_resourceselect_if_end_584:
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
    JZ R0,cepl_resourceselect_eq_true_587
    JMP cepl_resourceselect_if_end_586
cepl_resourceselect_eq_true_587:
    LEA A0,cepl_resourceselect_data_detail_meta_page
    MOV R0,[A0]
    MOV [A3+44],R0
cepl_resourceselect_if_end_586:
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
cepl_resourceselect_while_begin_588:
    MOV R0,[A3+40]
    JZ R0,cepl_resourceselect_eq_zero_true_591
    JMP cepl_resourceselect_if_end_590
cepl_resourceselect_eq_zero_true_591:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_594
    JMP cepl_resourceselect_if_else_592
cepl_resourceselect_eq_zero_true_594:
    LEA A0,cepl_resourceselect_str_44
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_595
    JMP A1
cepl_resourceselect_abi_after_595:
    JMP cepl_resourceselect_if_end_593
cepl_resourceselect_if_else_592:
    LEA A0,cepl_resourceselect_str_45
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_596
    JMP A1
cepl_resourceselect_abi_after_596:
cepl_resourceselect_if_end_593:
cepl_resourceselect_if_end_590:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_599
    JMP cepl_resourceselect_if_else_597
cepl_resourceselect_eq_zero_true_599:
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
    JMP cepl_resourceselect_if_end_598
cepl_resourceselect_if_else_597:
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
cepl_resourceselect_if_end_598:
    MOV R0,#2
    CALL A2,cepl_resourceselect_fn_wait_reply
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_601
    JMP cepl_resourceselect_if_end_600
cepl_resourceselect_eq_zero_true_601:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_603
    JMP cepl_resourceselect_if_end_602
cepl_resourceselect_eq_true_603:
    LEA A0,cepl_resourceselect_str_37
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_604
    JMP A1
cepl_resourceselect_abi_after_604:
cepl_resourceselect_if_end_602:
    MOV R0,[A3+12]
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_600:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_607
    JMP cepl_resourceselect_if_else_605
cepl_resourceselect_eq_zero_true_607:
    FILE SUBJECT_COUNT
    MOV [A3+20],R0
    FILE SUBJECT_MORE
    MOV [A3+24],R0
    JMP cepl_resourceselect_if_end_606
cepl_resourceselect_if_else_605:
    FILE KEY_COUNT
    MOV [A3+20],R0
    FILE KEY_MORE
    MOV [A3+24],R0
cepl_resourceselect_if_end_606:
    MOV R0,#1
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_608
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_608:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_610
    JMP cepl_resourceselect_if_end_609
cepl_resourceselect_eq_zero_true_610:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_if_end_611
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_611:
    LEA A0,cepl_resourceselect_str_46
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_612
    JMP A1
cepl_resourceselect_abi_after_612:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_609:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_615
    JMP cepl_resourceselect_if_else_613
cepl_resourceselect_eq_zero_true_615:
    MOV R0,#0
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+16],R0
    JMP cepl_resourceselect_if_end_614
cepl_resourceselect_if_else_613:
    MOV R0,#0
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE KEY_DATA R0 A0 R1
    MOV [A3+16],R0
cepl_resourceselect_if_end_614:
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_617
    JMP cepl_resourceselect_if_end_616
cepl_resourceselect_eq_true_617:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_616:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_619
    JMP cepl_resourceselect_if_end_618
cepl_resourceselect_eq_zero_true_619:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_618:
    LEA A0,cepl_resourceselect_array_rbuf
    LEA A1,cepl_resourceselect_array_detail_cursor
    MOV R3,#80
cepl_resourceselect_text_cmp_pair_625:
    MOV R0,[A0]
    MOV R1,[A1]
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceselect_text_cmp_pair_equal_626
    JMP cepl_resourceselect_text_cmp_620
cepl_resourceselect_text_cmp_pair_equal_626:
    MOV R2,#0x00FF
    NAND R2,R0
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_cmp_pair_zero_627
    SUB R0,R2
    JZ R0,cepl_resourceselect_text_cmp_pair_zero_627
    ADD A0,#2
    ADD A1,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_cmp_620
    JMP cepl_resourceselect_text_cmp_pair_625
cepl_resourceselect_text_cmp_pair_zero_627:
    MOV R0,#0
    JMP cepl_resourceselect_text_cmp_done_624
cepl_resourceselect_text_cmp_620:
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
    JZ R2,cepl_resourceselect_text_cmp_same_621
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_623
cepl_resourceselect_text_cmp_less_622:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_624
cepl_resourceselect_text_cmp_greater_623:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_624
cepl_resourceselect_text_cmp_same_621:
    JZ R0,cepl_resourceselect_text_cmp_done_624
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_620
cepl_resourceselect_text_cmp_done_624:
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_629
    JMP cepl_resourceselect_if_end_628
cepl_resourceselect_eq_zero_true_629:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_628:
    LEA A0,cepl_resourceselect_array_detail_cursor
    LEA A1,cepl_resourceselect_array_rbuf
    MOV R3,#161
    JZ R3,cepl_resourceselect_text_copy_trunc_633
cepl_resourceselect_text_copy_630:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_631
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_632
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
    JMP cepl_resourceselect_text_copy_630
cepl_resourceselect_text_copy_last_631:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_632
    JMP cepl_resourceselect_text_copy_trunc_633
cepl_resourceselect_text_copy_fit_632:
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
    JMP cepl_resourceselect_text_copy_done_634
cepl_resourceselect_text_copy_trunc_633:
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
cepl_resourceselect_text_copy_done_634:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_635
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_635:
    MOV R0,[A3+16]
    CALL A2,cepl_resourceselect_fn_detail_text
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_637
    JMP cepl_resourceselect_if_end_636
cepl_resourceselect_eq_true_637:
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
    JZ R0,cepl_resourceselect_eq_zero_true_639
    JMP cepl_resourceselect_if_end_638
cepl_resourceselect_eq_zero_true_639:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_638:
cepl_resourceselect_if_end_636:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_eq_zero_true_641
    JMP cepl_resourceselect_if_end_640
cepl_resourceselect_eq_zero_true_641:
    LEA A0,cepl_resourceselect_str_47
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_642
    JMP A1
cepl_resourceselect_abi_after_642:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_640:
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+44]
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_644
    JMP cepl_resourceselect_if_end_643
cepl_resourceselect_eq_true_644:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceselect_while_begin_645:
    MOV R0,[A3+28]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_while_end_646
    LEA A0,cepl_resourceselect_str_48
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_647
    JMP A1
cepl_resourceselect_abi_after_647:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_649
    JMP cepl_resourceselect_if_end_648
cepl_resourceselect_eq_true_649:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_648:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_652:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_651
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_651
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_650
    JMP cepl_resourceselect_text_len_pair_652
cepl_resourceselect_text_len_650:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_651
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_650
cepl_resourceselect_text_len_done_651:
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_654
    JMP cepl_resourceselect_if_end_653
cepl_resourceselect_eq_zero_true_654:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_656
    JMP cepl_resourceselect_if_end_655
cepl_resourceselect_eq_true_656:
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
    JZ R0,cepl_resourceselect_if_end_657
    MOV R0,#122
    MOV R1,[A3+28]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_658
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_658:
cepl_resourceselect_if_end_657:
    MOV R0,[A3+28]
    MOV R1,#66
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_660
    JMP cepl_resourceselect_if_end_659
cepl_resourceselect_eq_true_660:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_list_return_22
cepl_resourceselect_if_end_659:
cepl_resourceselect_if_end_655:
cepl_resourceselect_if_end_653:
    JMP cepl_resourceselect_while_begin_645
cepl_resourceselect_while_end_646:
    MOV R0,#0
    MOV [A3+40],R0
cepl_resourceselect_if_end_643:
    JMP cepl_resourceselect_while_begin_588
cepl_resourceselect_while_end_589:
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
    LEA A2,cepl_resourceselect_abi_after_661
    JMP A1
cepl_resourceselect_abi_after_661:
    LEA A0,cepl_resourceselect_str_50
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_662
    JMP A1
cepl_resourceselect_abi_after_662:
    MOV R1,#10
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_663
    JMP A1
cepl_resourceselect_abi_after_663:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_664
    JMP A1
cepl_resourceselect_abi_after_664:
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
    JZ R0,cepl_resourceselect_eq_zero_true_666
    JMP cepl_resourceselect_if_end_665
cepl_resourceselect_eq_zero_true_666:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_668
    JMP cepl_resourceselect_if_end_667
cepl_resourceselect_eq_true_668:
    LEA A0,cepl_resourceselect_str_51
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_669
    JMP A1
cepl_resourceselect_abi_after_669:
cepl_resourceselect_if_end_667:
    MOV R0,[A3+8]
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_665:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE NAME_DATA A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_671
    JMP cepl_resourceselect_if_end_670
cepl_resourceselect_eq_true_671:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_670:
    LEA A0,cepl_resourceselect_str_52
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_672
    JMP A1
cepl_resourceselect_abi_after_672:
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
    JZ R0,cepl_resourceselect_eq_zero_true_674
    JMP cepl_resourceselect_if_end_673
cepl_resourceselect_eq_zero_true_674:
    CALL A2,cepl_resourceselect_fn_detail_missing
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_676
    JMP cepl_resourceselect_if_end_675
cepl_resourceselect_eq_true_676:
    LEA A0,cepl_resourceselect_str_51
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_677
    JMP A1
cepl_resourceselect_abi_after_677:
cepl_resourceselect_if_end_675:
    MOV R0,[A3+8]
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_673:
    FILE SIZE
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_53
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_678
    JMP A1
cepl_resourceselect_abi_after_678:
    MOV R1,#10
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_679
    JMP A1
cepl_resourceselect_abi_after_679:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_680
    JMP A1
cepl_resourceselect_abi_after_680:
    LEA A0,cepl_resourceselect_str_54
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_681
    JMP A1
cepl_resourceselect_abi_after_681:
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
    JZ R0,cepl_resourceselect_eq_zero_true_683
    JMP cepl_resourceselect_if_end_682
cepl_resourceselect_eq_zero_true_683:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_682:
    LEA A0,cepl_resourceselect_str_55
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_684
    JMP A1
cepl_resourceselect_abi_after_684:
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
    JZ R0,cepl_resourceselect_eq_zero_true_686
    JMP cepl_resourceselect_if_end_685
cepl_resourceselect_eq_zero_true_686:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_685:
    LEA A0,cepl_resourceselect_str_56
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_687
    JMP A1
cepl_resourceselect_abi_after_687:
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
    JZ R0,cepl_resourceselect_eq_zero_true_689
    JMP cepl_resourceselect_if_end_688
cepl_resourceselect_eq_zero_true_689:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_688:
    LEA A0,cepl_resourceselect_str_58
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_690
    JMP A1
cepl_resourceselect_abi_after_690:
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
    JZ R0,cepl_resourceselect_eq_zero_true_692
    JMP cepl_resourceselect_if_end_691
cepl_resourceselect_eq_zero_true_692:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_691:
    LEA A0,cepl_resourceselect_str_59
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_693
    JMP A1
cepl_resourceselect_abi_after_693:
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
    JZ R0,cepl_resourceselect_eq_zero_true_695
    JMP cepl_resourceselect_if_end_694
cepl_resourceselect_eq_zero_true_695:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_694:
    LEA A0,cepl_resourceselect_str_61
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_696
    JMP A1
cepl_resourceselect_abi_after_696:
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
    JZ R0,cepl_resourceselect_eq_zero_true_698
    JMP cepl_resourceselect_if_end_697
cepl_resourceselect_eq_zero_true_698:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_697:
cepl_resourceselect_while_begin_699:
    LEA A0,cepl_resourceselect_str_63
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_701
    JMP A1
cepl_resourceselect_abi_after_701:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_703
    JMP cepl_resourceselect_if_end_702
cepl_resourceselect_eq_true_703:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_702:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_706:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_705
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_705
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_704
    JMP cepl_resourceselect_text_len_pair_706
cepl_resourceselect_text_len_704:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_705
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_704
cepl_resourceselect_text_len_done_705:
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_708
    JMP cepl_resourceselect_if_end_707
cepl_resourceselect_eq_zero_true_708:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_710
    JMP cepl_resourceselect_if_end_709
cepl_resourceselect_eq_true_710:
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
    JZ R0,cepl_resourceselect_if_end_711
    MOV R0,#122
    MOV R1,[A3+20]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_712
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_712:
cepl_resourceselect_if_end_711:
    MOV R0,[A3+20]
    MOV R1,#66
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_714
    JMP cepl_resourceselect_if_end_713
cepl_resourceselect_eq_true_714:
    MOV R0,#1
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_713:
    MOV R0,[A3+20]
    MOV R1,#83
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_716
    JMP cepl_resourceselect_if_end_715
cepl_resourceselect_eq_true_716:
    MOV R0,#0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_detail_list
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_718
    JMP cepl_resourceselect_if_end_717
cepl_resourceselect_eq_zero_true_718:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_717:
cepl_resourceselect_if_end_715:
    MOV R0,[A3+20]
    MOV R1,#77
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_720
    JMP cepl_resourceselect_if_end_719
cepl_resourceselect_eq_true_720:
    MOV R0,#1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_detail_list
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_722
    JMP cepl_resourceselect_if_end_721
cepl_resourceselect_eq_zero_true_722:
    MOV R0,#0
    JMP cepl_resourceselect_fn_detail_card_return_23
cepl_resourceselect_if_end_721:
cepl_resourceselect_if_end_719:
cepl_resourceselect_if_end_709:
cepl_resourceselect_if_end_707:
    JMP cepl_resourceselect_while_begin_699
cepl_resourceselect_while_end_700:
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
    LEA A2,cepl_resourceselect_abi_after_723
    JMP A1
cepl_resourceselect_abi_after_723:
    MOV [A3+8],R0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_724
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_725
cepl_resourceselect_addr_u16_low_724:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_725:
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
    JZ R3,cepl_resourceselect_text_copy_trunc_729
cepl_resourceselect_text_copy_726:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_727
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_728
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
    JMP cepl_resourceselect_text_copy_726
cepl_resourceselect_text_copy_last_727:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_728
    JMP cepl_resourceselect_text_copy_trunc_729
cepl_resourceselect_text_copy_fit_728:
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
    JMP cepl_resourceselect_text_copy_done_730
cepl_resourceselect_text_copy_trunc_729:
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
cepl_resourceselect_text_copy_done_730:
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
cepl_resourceselect_while_begin_731:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_while_end_732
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
    JMP cepl_resourceselect_while_begin_731
cepl_resourceselect_while_end_732:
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
cepl_resourceselect_while_begin_733:
    MOV R0,[A3+16]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_734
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
cepl_resourceselect_while_begin_735:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_737
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_738
cepl_resourceselect_u32_lt_heq_737:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_resourceselect_u32_lt_done_738:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_while_end_736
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
    JMP cepl_resourceselect_while_begin_735
cepl_resourceselect_while_end_736:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_if_end_739
    MOV R0,#1
    MOV [A3+28],R0
cepl_resourceselect_if_end_739:
    MOV R0,[A3+16]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_741
    JMP cepl_resourceselect_if_end_740
cepl_resourceselect_eq_true_741:
    MOV R0,#1
    MOV [A3+28],R0
cepl_resourceselect_if_end_740:
    MOV R0,[A3+28]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_743
    JMP cepl_resourceselect_if_end_742
cepl_resourceselect_eq_true_743:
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
cepl_resourceselect_if_end_742:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_733
cepl_resourceselect_while_end_734:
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
    JZ R0,cepl_resourceselect_eq_zero_true_745
    JMP cepl_resourceselect_if_end_744
cepl_resourceselect_eq_zero_true_745:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_opened
    MOV [A1],R0
    INPUT RESET
cepl_resourceselect_if_end_744:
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
    JZ R0,cepl_resourceselect_eq_true_747
    JMP cepl_resourceselect_if_end_746
cepl_resourceselect_eq_true_747:
    FORM CLOSE
    MOV [A3+8],R0
    INPUT RESET
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_opened
    MOV [A1],R0
cepl_resourceselect_if_end_746:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_if_end_748
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_748:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_749
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_end_form_return_28
cepl_resourceselect_if_end_749:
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
    JZ R0,cepl_resourceselect_eq_zero_true_751
    JMP cepl_resourceselect_if_end_750
cepl_resourceselect_eq_zero_true_751:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,[A3+12]
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_753
    JMP cepl_resourceselect_if_end_752
cepl_resourceselect_eq_zero_true_753:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_752:
cepl_resourceselect_if_end_750:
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
    JZ R0,cepl_resourceselect_eq_zero_true_755
    JMP cepl_resourceselect_if_end_754
cepl_resourceselect_eq_zero_true_755:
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
    JZ R0,cepl_resourceselect_eq_zero_true_757
    JMP cepl_resourceselect_if_end_756
cepl_resourceselect_eq_zero_true_757:
    MOV R0,[A3+4]
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FORM BIND R0 A0 R1
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_756:
cepl_resourceselect_if_end_754:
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
    JZ R0,cepl_resourceselect_if_end_758
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_758:
    FORM PAINT
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_759
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_759:
cepl_resourceselect_while_begin_760:
    MOV R0,#255
    LEA A0,cepl_resourceselect_array_events
    TERMINAL POLL_UI A0 R0
    LEA A1,cepl_resourceselect_data_len
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_764
    JMP cepl_resourceselect_if_else_762
cepl_resourceselect_eq_true_764:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceselect_event_bounded_765
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceselect_event_done_766
cepl_resourceselect_event_bounded_765:
    LEA A0,cepl_resourceselect_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceselect_abi_after_767
    JMP A1
cepl_resourceselect_abi_after_767:
cepl_resourceselect_event_done_766:
    LEA A1,cepl_resourceselect_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_op
    MOV [A1],R1
    LEA A1,cepl_resourceselect_data_len
    MOV [A1],R3
    LEA A1,cepl_resourceselect_data_io
    MOV [A1],R2
    JMP cepl_resourceselect_if_end_763
cepl_resourceselect_if_else_762:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_io
    MOV [A1],R0
    TERMINAL UI_ENDPOINT
    LEA A1,cepl_resourceselect_data_ep
    MOV [A1],R0
    TERMINAL UI_OPCODE
    LEA A1,cepl_resourceselect_data_op
    MOV [A1],R0
cepl_resourceselect_if_end_763:
    LEA A0,cepl_resourceselect_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_768
    MOV R0,#8
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_768:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_771
    JMP cepl_resourceselect_if_else_769
cepl_resourceselect_eq_zero_true_771:
    LEA A0,cepl_resourceselect_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_773
    JMP cepl_resourceselect_if_end_772
cepl_resourceselect_eq_true_773:
    MOV R0,#8
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_772:
    JMP cepl_resourceselect_if_end_770
cepl_resourceselect_if_else_769:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_ep
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_774
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_776
    JMP cepl_resourceselect_if_end_775
cepl_resourceselect_eq_true_776:
    LEA A0,cepl_resourceselect_data_ep
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_778
    JMP cepl_resourceselect_if_end_777
cepl_resourceselect_eq_true_778:
    LEA A0,cepl_resourceselect_data_op
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_780
    JMP cepl_resourceselect_if_end_779
cepl_resourceselect_eq_true_780:
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_781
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
    JZ R0,cepl_resourceselect_eq_true_783
    JMP cepl_resourceselect_if_end_782
cepl_resourceselect_eq_true_783:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceselect_data_len
    MOV [A1],R0
    MOV R0,#1
    MOV [A3+24],R0
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_785
    JMP cepl_resourceselect_if_end_784
cepl_resourceselect_eq_zero_true_785:
    MOV R0,#40
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_784:
cepl_resourceselect_if_end_782:
cepl_resourceselect_if_end_781:
cepl_resourceselect_if_end_779:
cepl_resourceselect_if_end_777:
cepl_resourceselect_if_end_775:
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
    JZ R0,cepl_resourceselect_eq_zero_true_787
    JMP cepl_resourceselect_if_end_786
cepl_resourceselect_eq_zero_true_787:
    INPUT KIND
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_789
    JMP cepl_resourceselect_if_end_788
cepl_resourceselect_eq_true_789:
    INPUT KEY
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
cepl_resourceselect_if_end_788:
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_791
    JMP cepl_resourceselect_if_end_790
cepl_resourceselect_eq_true_791:
    LEA A0,cepl_resourceselect_data_len
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_793
    JMP cepl_resourceselect_if_end_792
cepl_resourceselect_eq_true_793:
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
    JZ R0,cepl_resourceselect_if_end_794
    MOV R0,#122
    LEA A1,cepl_resourceselect_data_textchar
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_795
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_795:
cepl_resourceselect_if_end_794:
cepl_resourceselect_if_end_792:
cepl_resourceselect_if_end_790:
    FORM STEP
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_796
    MOV R0,#0
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_796:
    FORM ACTION
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_798
    JMP cepl_resourceselect_if_end_797
cepl_resourceselect_eq_true_798:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_800
    JMP cepl_resourceselect_if_end_799
cepl_resourceselect_eq_true_800:
    MOV R0,#40
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
cepl_resourceselect_if_end_799:
cepl_resourceselect_if_end_797:
    MOV R0,#1
    JMP cepl_resourceselect_fn_event_step_return_31
cepl_resourceselect_if_end_786:
cepl_resourceselect_if_end_774:
cepl_resourceselect_if_end_770:
    JMP cepl_resourceselect_while_begin_760
cepl_resourceselect_while_end_761:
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
    JZ R2,cepl_resourceselect_addr_u16_low_801
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_802
cepl_resourceselect_addr_u16_low_801:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_802:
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
    JZ R0,cepl_resourceselect_eq_zero_true_806
    JMP cepl_resourceselect_if_end_805
cepl_resourceselect_eq_zero_true_806:
    MOV R0,#7
    LISTVIEW INIT R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_805:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_808
    JMP cepl_resourceselect_if_end_807
cepl_resourceselect_eq_zero_true_808:
    MOV R0,#40
    MOV R1,#36
    MOV R2,#0
    LEA A0,cepl_resourceselect_array_menu_names
    LISTVIEW COLUMN A0 R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_807:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_810
    JMP cepl_resourceselect_if_end_809
cepl_resourceselect_eq_zero_true_810:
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
cepl_resourceselect_if_end_809:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_812
    JMP cepl_resourceselect_if_end_811
cepl_resourceselect_eq_zero_true_812:
    MOV R0,#4
    MOV R1,#4
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_811:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_814
    JMP cepl_resourceselect_if_end_813
cepl_resourceselect_eq_zero_true_814:
    MOV R0,#4
    FORM START R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_813:
cepl_resourceselect_while_begin_815:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_817
    JMP cepl_resourceselect_while_end_816
cepl_resourceselect_eq_zero_true_817:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_event_step
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_819
    JMP cepl_resourceselect_if_end_818
cepl_resourceselect_eq_zero_true_819:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_menu_return_33
cepl_resourceselect_if_end_818:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_821
    JMP cepl_resourceselect_if_end_820
cepl_resourceselect_eq_true_821:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
cepl_resourceselect_if_end_820:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_823
    JMP cepl_resourceselect_if_end_822
cepl_resourceselect_eq_true_823:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_menu_return_33
cepl_resourceselect_if_end_822:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_825
    JMP cepl_resourceselect_if_end_824
cepl_resourceselect_eq_true_825:
    LISTVIEW INDEX
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JMP cepl_resourceselect_fn_nav_menu_return_33
cepl_resourceselect_if_end_824:
    JMP cepl_resourceselect_while_begin_815
cepl_resourceselect_while_end_816:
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
cepl_resourceselect_while_begin_826:
    MOV R0,[A3+12]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_827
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
    JZ R2,cepl_resourceselect_addr_u16_low_828
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_829
cepl_resourceselect_addr_u16_low_828:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_829:
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_826
cepl_resourceselect_while_end_827:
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
    JZ R0,cepl_resourceselect_eq_zero_true_831
    JMP cepl_resourceselect_if_end_830
cepl_resourceselect_eq_zero_true_831:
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
cepl_resourceselect_if_end_830:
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
    JZ R0,cepl_resourceselect_eq_true_833
    JMP cepl_resourceselect_if_end_832
cepl_resourceselect_eq_true_833:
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
cepl_resourceselect_if_end_832:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_835
    JMP cepl_resourceselect_if_end_834
cepl_resourceselect_eq_true_835:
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
cepl_resourceselect_if_end_834:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_837
    JMP cepl_resourceselect_if_end_836
cepl_resourceselect_eq_true_837:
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
cepl_resourceselect_if_end_836:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_839
    JMP cepl_resourceselect_if_end_838
cepl_resourceselect_eq_true_839:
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
cepl_resourceselect_if_end_838:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_841
    JMP cepl_resourceselect_if_end_840
cepl_resourceselect_eq_true_841:
    LEA A0,cepl_resourceselect_str_85
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_86
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_840:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_843
    JMP cepl_resourceselect_if_end_842
cepl_resourceselect_eq_true_843:
    LEA A0,cepl_resourceselect_str_87
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceselect_str_88
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourceselect_if_end_842:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_845
    JMP cepl_resourceselect_if_end_844
cepl_resourceselect_eq_true_845:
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
cepl_resourceselect_if_end_844:
    CALL A2,cepl_resourceselect_fn_open_form
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_91
    CALL A2,cepl_resourceselect_fn_add_label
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
    JZ R0,cepl_resourceselect_eq_true_848
    JMP cepl_resourceselect_if_else_846
cepl_resourceselect_eq_true_848:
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
    LEA A0,cepl_resourceselect_str_92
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
    LEA A0,cepl_resourceselect_str_93
    CALL A2,cepl_resourceselect_fn_add_label
    JMP cepl_resourceselect_if_end_847
cepl_resourceselect_if_else_846:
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
    LEA A0,cepl_resourceselect_str_94
    CALL A2,cepl_resourceselect_fn_add_label
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_850
    JMP cepl_resourceselect_if_end_849
cepl_resourceselect_eq_zero_true_850:
    MOV R0,#1
    FORM POLICY R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_849:
cepl_resourceselect_if_end_847:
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
    JZ R0,cepl_resourceselect_eq_true_853
    JMP cepl_resourceselect_if_else_851
cepl_resourceselect_eq_true_853:
    MOV R0,#8
    MOV R1,#16
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_95
    CALL A2,cepl_resourceselect_fn_add_label
    JMP cepl_resourceselect_if_end_852
cepl_resourceselect_if_else_851:
    MOV R0,#8
    MOV R1,#16
    MOV R2,#2
    LEA A0,cepl_resourceselect_data_wide
    MOV R3,[A0]
    LEA A0,cepl_resourceselect_str_36
    CALL A2,cepl_resourceselect_fn_add_label
cepl_resourceselect_if_end_852:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_855
    JMP cepl_resourceselect_if_end_854
cepl_resourceselect_eq_zero_true_855:
    MOV R0,#3
    FORM START R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_854:
cepl_resourceselect_while_begin_856:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_858
    JMP cepl_resourceselect_while_end_857
cepl_resourceselect_eq_zero_true_858:
    LEA A0,cepl_resourceselect_data_field_id
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_event_step
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_860
    JMP cepl_resourceselect_if_end_859
cepl_resourceselect_eq_zero_true_860:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+20],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_query_form_return_35
cepl_resourceselect_if_end_859:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_862
    JMP cepl_resourceselect_if_end_861
cepl_resourceselect_eq_true_862:
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_864
    JMP cepl_resourceselect_if_end_863
cepl_resourceselect_eq_zero_true_864:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
cepl_resourceselect_if_end_863:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+20],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_query_form_return_35
cepl_resourceselect_if_end_861:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_866
    JMP cepl_resourceselect_if_end_865
cepl_resourceselect_eq_true_866:
    FORM SOURCE
    LEA A1,cepl_resourceselect_data_field_id
    MOV [A1],R0
cepl_resourceselect_if_end_865:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_868
    JMP cepl_resourceselect_if_end_867
cepl_resourceselect_eq_true_868:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_36
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_867:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_870
    JMP cepl_resourceselect_if_end_869
cepl_resourceselect_eq_true_870:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_96
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_869:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_872
    JMP cepl_resourceselect_if_end_871
cepl_resourceselect_eq_true_872:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_97
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_871:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#88
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_874
    JMP cepl_resourceselect_if_end_873
cepl_resourceselect_eq_true_874:
    MOV R0,#40
    LEA A1,cepl_resourceselect_data_keycode
    MOV [A1],R0
cepl_resourceselect_if_end_873:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_876
    JMP cepl_resourceselect_if_end_875
cepl_resourceselect_eq_true_876:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_act
    MOV [A1],R0
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_878
    JMP cepl_resourceselect_if_end_877
cepl_resourceselect_eq_true_878:
    MOV R0,[A3+40]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_880
    JMP cepl_resourceselect_if_end_879
cepl_resourceselect_eq_true_880:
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
cepl_resourceselect_if_end_879:
cepl_resourceselect_if_end_877:
cepl_resourceselect_if_end_875:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_882
    JMP cepl_resourceselect_if_end_881
cepl_resourceselect_eq_true_882:
    MOV R0,#1
    MOV [A3+20],R0
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_884
    JMP cepl_resourceselect_if_end_883
cepl_resourceselect_eq_true_884:
    LEA A0,cepl_resourceselect_array_metakey
    MOV R0,#0
    MOV R3,#48
cepl_resourceselect_text_len_pair_887:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_886
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_886
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_885
    JMP cepl_resourceselect_text_len_pair_887
cepl_resourceselect_text_len_885:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_886
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_885
cepl_resourceselect_text_len_done_886:
    MOV [A3+28],R0
    MOV R0,[A3+28]
    JZ R0,cepl_resourceselect_eq_zero_true_890
    JMP cepl_resourceselect_if_else_888
cepl_resourceselect_eq_zero_true_890:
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
    LEA A0,cepl_resourceselect_str_98
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_889
cepl_resourceselect_if_else_888:
    MOV R0,#5
    LEA A1,cepl_resourceselect_data_field_id
    MOV [A1],R0
    MOV R0,#5
    FORM FOCUS R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_889:
cepl_resourceselect_if_end_883:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_892
    JMP cepl_resourceselect_if_end_891
cepl_resourceselect_eq_true_892:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_895
    JMP cepl_resourceselect_if_else_893
cepl_resourceselect_eq_true_895:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_898:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_897
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_897
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_896
    JMP cepl_resourceselect_text_len_pair_898
cepl_resourceselect_text_len_896:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_897
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_896
cepl_resourceselect_text_len_done_897:
    MOV [A3+28],R0
    MOV R0,[A3+28]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_900
    JMP cepl_resourceselect_if_end_899
cepl_resourceselect_eq_true_900:
    MOV R0,[A3+28]
    CALL A2,cepl_resourceselect_fn_read_id
    LEA A1,cepl_resourceselect_data_user_id
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+44],R0
cepl_resourceselect_while_begin_901:
    MOV R0,[A3+24]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_902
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
    JZ R0,cepl_resourceselect_u32_eq_zero_904
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_905
cepl_resourceselect_u32_eq_zero_904:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_905:
    JZ R0,cepl_resourceselect_if_end_903
    MOV R0,#1
    MOV [A3+44],R0
    MOV R0,[A3+24]
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
cepl_resourceselect_if_end_903:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_901
cepl_resourceselect_while_end_902:
    MOV R0,[A3+44]
    MOV [A3+20],R0
cepl_resourceselect_if_end_899:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_907
    JMP cepl_resourceselect_if_end_906
cepl_resourceselect_eq_zero_true_907:
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_99
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_906:
    JMP cepl_resourceselect_if_end_894
cepl_resourceselect_if_else_893:
    CALL A2,cepl_resourceselect_fn_build_query
    MOV [A3+20],R0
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
cepl_resourceselect_if_end_894:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_911
    JMP cepl_resourceselect_if_end_910
cepl_resourceselect_eq_true_911:
    MOV R0,#1
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JMP cepl_resourceselect_fn_query_form_return_35
cepl_resourceselect_if_end_910:
cepl_resourceselect_if_end_891:
cepl_resourceselect_if_end_881:
    JMP cepl_resourceselect_while_begin_856
cepl_resourceselect_while_end_857:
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
    JZ R0,cepl_resourceselect_eq_zero_true_913
    JMP cepl_resourceselect_if_end_912
cepl_resourceselect_eq_zero_true_913:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_101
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
cepl_resourceselect_if_end_912:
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
    JZ R0,cepl_resourceselect_if_end_914
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_915
    JMP cepl_resourceselect_fn_clean_text_return_36
cepl_resourceselect_if_end_915:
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
    JZ R2,cepl_resourceselect_addr_u16_low_916
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_917
cepl_resourceselect_addr_u16_low_916:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_917:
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
cepl_resourceselect_if_end_914:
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
    JZ R0,cepl_resourceselect_eq_true_919
    JMP cepl_resourceselect_if_end_918
cepl_resourceselect_eq_true_919:
    MOV R0,#1
    JMP cepl_resourceselect_fn_optional_return_37
cepl_resourceselect_if_end_918:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_921
    JMP cepl_resourceselect_if_end_920
cepl_resourceselect_eq_true_921:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_923
    JMP cepl_resourceselect_if_end_922
cepl_resourceselect_eq_true_923:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceselect_data_remote
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceselect_fn_optional_return_37
cepl_resourceselect_if_end_922:
cepl_resourceselect_if_end_920:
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
    LEA A0,cepl_resourceselect_str_101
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
    JZ R0,cepl_resourceselect_if_end_924
    MOV R0,[A3+16]
    JMP cepl_resourceselect_fn_read_meta_return_38
cepl_resourceselect_if_end_924:
    FILE META_TYPE
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_if_end_925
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
cepl_resourceselect_if_end_925:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_927
    JMP cepl_resourceselect_if_end_926
cepl_resourceselect_eq_true_927:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_meta_return_38
cepl_resourceselect_if_end_926:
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
    LEA A0,cepl_resourceselect_str_101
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
    LEA A0,cepl_resourceselect_str_101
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
    LEA A0,cepl_resourceselect_str_101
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
    LEA A0,cepl_resourceselect_str_101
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
    JZ R0,cepl_resourceselect_eq_zero_true_929
    JMP cepl_resourceselect_if_end_928
cepl_resourceselect_eq_zero_true_929:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_928:
    MOV R0,[A3+20]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_931
    JMP cepl_resourceselect_if_end_930
cepl_resourceselect_eq_true_931:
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
cepl_resourceselect_if_end_930:
    MOV R0,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE NAME_DATA A0 R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_933
    JMP cepl_resourceselect_if_end_932
cepl_resourceselect_eq_true_933:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_932:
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
    JZ R0,cepl_resourceselect_eq_zero_true_935
    JMP cepl_resourceselect_if_end_934
cepl_resourceselect_eq_zero_true_935:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_934:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_937
    JMP cepl_resourceselect_if_end_936
cepl_resourceselect_eq_true_937:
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
cepl_resourceselect_if_end_936:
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
    JZ R0,cepl_resourceselect_eq_zero_true_939
    JMP cepl_resourceselect_if_end_938
cepl_resourceselect_eq_zero_true_939:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_938:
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
cepl_resourceselect_text_cmp_940:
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
    JZ R2,cepl_resourceselect_text_cmp_same_941
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceselect_text_cmp_greater_943
cepl_resourceselect_text_cmp_less_942:
    MOV R0,#1
    JMP cepl_resourceselect_text_cmp_done_944
cepl_resourceselect_text_cmp_greater_943:
    MOV R0,#2
    JMP cepl_resourceselect_text_cmp_done_944
cepl_resourceselect_text_cmp_same_941:
    JZ R0,cepl_resourceselect_text_cmp_done_944
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceselect_text_cmp_940
cepl_resourceselect_text_cmp_done_944:
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_eq_zero_true_947
    JMP cepl_resourceselect_if_else_945
cepl_resourceselect_eq_zero_true_947:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_102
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
    JMP cepl_resourceselect_if_end_946
cepl_resourceselect_if_else_945:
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
    JZ R0,cepl_resourceselect_eq_zero_true_949
    JMP cepl_resourceselect_if_end_948
cepl_resourceselect_eq_zero_true_949:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_948:
cepl_resourceselect_if_end_946:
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
    JZ R0,cepl_resourceselect_eq_zero_true_951
    JMP cepl_resourceselect_if_end_950
cepl_resourceselect_eq_zero_true_951:
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_950:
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
    JZ R0,cepl_resourceselect_if_end_952
    MOV R0,[A3+20]
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_952:
    FILE SUBJECT_COUNT
    MOV [A3+64],R0
    FILE SUBJECT_MORE
    MOV [A3+60],R0
    MOV R0,#2
    MOV R1,[A3+64]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_953
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_953:
    MOV R0,#0
    MOV [A3+16],R0
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#48
    MOV [A1],A0
cepl_resourceselect_while_begin_954:
    MOV R0,[A3+16]
    MOV R1,[A3+64]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_955
    MOV R0,[A3+16]
    MOV R1,#161
    LEA A0,cepl_resourceselect_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_957
    JMP cepl_resourceselect_if_end_956
cepl_resourceselect_eq_true_957:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_read_row_return_39
cepl_resourceselect_if_end_956:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_if_end_958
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
cepl_resourceselect_if_end_958:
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
cepl_resourceselect_while_begin_959:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_while_end_960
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
    JMP cepl_resourceselect_while_begin_959
cepl_resourceselect_while_end_960:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_954
cepl_resourceselect_while_end_955:
    MOV R0,[A3+60]
    JZ R0,cepl_resourceselect_if_end_961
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
cepl_resourceselect_if_end_961:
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
    JZ R0,cepl_resourceselect_if_end_962
    JMP cepl_resourceselect_fn_preview_return_40
cepl_resourceselect_if_end_962:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_964
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_965
cepl_resourceselect_u32_eq_zero_964:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_965:
    JZ R0,cepl_resourceselect_if_end_963
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,#8
    LEA A0,cepl_resourceselect_str_103
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
    JMP cepl_resourceselect_fn_preview_return_40
cepl_resourceselect_if_end_963:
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
    JZ R0,cepl_resourceselect_eq_zero_true_967
    JMP cepl_resourceselect_if_end_966
cepl_resourceselect_eq_zero_true_967:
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
cepl_resourceselect_if_end_966:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_969
    JMP cepl_resourceselect_if_end_968
cepl_resourceselect_eq_zero_true_969:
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
cepl_resourceselect_if_end_968:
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
    JZ R0,cepl_resourceselect_eq_zero_true_971
    JMP cepl_resourceselect_if_end_970
cepl_resourceselect_eq_zero_true_971:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV R2,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LISTVIEW COLUMN A0 R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_970:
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
    ADD A3,#-8
    LEA A0,cepl_resourceselect_array_kinds
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_105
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
    LEA A0,cepl_resourceselect_data_cached
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_973
    JMP cepl_resourceselect_if_end_972
cepl_resourceselect_eq_zero_true_973:
cepl_resourceselect_while_begin_974:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_975
    MOV R0,[A3+12]
    CALL A2,cepl_resourceselect_fn_read_row
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_977
    JMP cepl_resourceselect_if_end_976
cepl_resourceselect_eq_zero_true_977:
    MOV R0,#0
    JMP cepl_resourceselect_fn_show_page_return_42
cepl_resourceselect_if_end_976:
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_974
cepl_resourceselect_while_end_975:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_cached
    MOV [A1],R0
cepl_resourceselect_if_end_972:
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
    LEA A0,cepl_resourceselect_array_titlebuf
    MOV R0,#0
    MOV R3,#40
cepl_resourceselect_text_len_pair_980:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_979
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_979
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_978
    JMP cepl_resourceselect_text_len_pair_980
cepl_resourceselect_text_len_978:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_979
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_978
cepl_resourceselect_text_len_done_979:
    MOV [A3+12],R0
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceselect_addr_u16_low_981
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_982
cepl_resourceselect_addr_u16_low_981:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_982:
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
    LEA A0,cepl_resourceselect_str_108
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_984
    JMP cepl_resourceselect_if_end_983
cepl_resourceselect_eq_zero_true_984:
    LEA A0,cepl_resourceselect_str_109
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_983:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_986
    JMP cepl_resourceselect_if_end_985
cepl_resourceselect_eq_true_986:
    LEA A0,cepl_resourceselect_str_110
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_985:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_988
    JMP cepl_resourceselect_if_end_987
cepl_resourceselect_eq_true_988:
    LEA A0,cepl_resourceselect_str_111
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_987:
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
    JZ R0,cepl_resourceselect_if_end_989
    MOV R0,#38
    MOV [A3+24],R0
cepl_resourceselect_if_end_989:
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
    JZ R0,cepl_resourceselect_eq_zero_true_991
    JMP cepl_resourceselect_if_end_990
cepl_resourceselect_eq_zero_true_991:
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R0,[A0]
    LISTVIEW INIT R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_990:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_993
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_994
cepl_resourceselect_u32_eq_zero_993:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_994:
    JZ R0,cepl_resourceselect_if_end_992
    MOV R0,#1
    MOV [A3+16],R0
cepl_resourceselect_if_end_992:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_996
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_997
cepl_resourceselect_u32_eq_zero_996:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_997:
    JZ R0,cepl_resourceselect_if_end_995
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceselect_if_end_995:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_999
    JMP cepl_resourceselect_if_end_998
cepl_resourceselect_eq_zero_true_999:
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
cepl_resourceselect_if_end_998:
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1001
    JMP cepl_resourceselect_if_end_1000
cepl_resourceselect_eq_zero_true_1001:
    MOV R0,#3
    MOV R1,#3
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_1000:
    LEA A0,cepl_resourceselect_data_page_limit
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#5
    MOV [A0],R0
    LEA A0,cepl_resourceselect_str_112
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1003
    JMP cepl_resourceselect_if_end_1002
cepl_resourceselect_eq_true_1003:
    LEA A0,cepl_resourceselect_str_113
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1002:
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1005
    JMP cepl_resourceselect_if_end_1004
cepl_resourceselect_eq_true_1005:
    LEA A0,cepl_resourceselect_str_114
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1004:
    MOV R0,[A3+16]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1007
    JMP cepl_resourceselect_if_end_1006
cepl_resourceselect_eq_true_1007:
    LEA A0,cepl_resourceselect_str_115
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1006:
    MOV R0,#5
    MOV R1,[A3+28]
    MOV R2,#2
    MOV R3,#41
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_add_label
    LEA A0,cepl_resourceselect_str_116
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_has_filter
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1008
    LEA A0,cepl_resourceselect_str_117
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1010
    JMP cepl_resourceselect_if_end_1009
cepl_resourceselect_eq_true_1010:
    LEA A0,cepl_resourceselect_str_118
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1009:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1012
    JMP cepl_resourceselect_if_end_1011
cepl_resourceselect_eq_true_1012:
    LEA A0,cepl_resourceselect_str_119
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1011:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1014
    JMP cepl_resourceselect_if_end_1013
cepl_resourceselect_eq_true_1014:
    LEA A0,cepl_resourceselect_str_120
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1013:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1016
    JMP cepl_resourceselect_if_end_1015
cepl_resourceselect_eq_true_1016:
    LEA A0,cepl_resourceselect_str_121
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1015:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1018
    JMP cepl_resourceselect_if_end_1017
cepl_resourceselect_eq_true_1018:
    LEA A0,cepl_resourceselect_str_122
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1017:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1020
    JMP cepl_resourceselect_if_end_1019
cepl_resourceselect_eq_true_1020:
    LEA A0,cepl_resourceselect_str_123
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1019:
cepl_resourceselect_if_end_1008:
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
    LEA A0,cepl_resourceselect_str_104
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
    LEA A0,cepl_resourceselect_str_124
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
    LEA A0,cepl_resourceselect_str_125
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
    LEA A0,cepl_resourceselect_str_126
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1022
    JMP cepl_resourceselect_if_end_1021
cepl_resourceselect_eq_true_1022:
    LEA A0,cepl_resourceselect_str_127
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1021:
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
    LEA A0,cepl_resourceselect_str_128
    CALL A2,cepl_resourceselect_fn_add_label
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    LEA A0,cepl_resourceselect_str_129
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1024
    JMP cepl_resourceselect_if_end_1023
cepl_resourceselect_eq_zero_true_1024:
    LEA A0,cepl_resourceselect_str_130
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1023:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1026
    JMP cepl_resourceselect_if_end_1025
cepl_resourceselect_eq_true_1026:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1028
    JMP cepl_resourceselect_if_end_1027
cepl_resourceselect_eq_zero_true_1028:
    LEA A0,cepl_resourceselect_str_131
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1027:
cepl_resourceselect_if_end_1025:
    LEA A0,cepl_resourceselect_data_notice
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1030
    JMP cepl_resourceselect_if_end_1029
cepl_resourceselect_eq_true_1030:
    LEA A0,cepl_resourceselect_str_132
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1029:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1032
    JMP cepl_resourceselect_if_end_1031
cepl_resourceselect_eq_zero_true_1032:
    MOV R0,#3
    FORM START R0
    LEA A1,cepl_resourceselect_data_ui
    MOV [A1],R0
cepl_resourceselect_if_end_1031:
    CALL A2,cepl_resourceselect_fn_preview
    LEA A0,cepl_resourceselect_data_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1033
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+32],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_show_page_return_42
cepl_resourceselect_if_end_1033:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1035
    JMP cepl_resourceselect_if_end_1034
cepl_resourceselect_eq_zero_true_1035:
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1034:
cepl_resourceselect_while_begin_1036:
    MOV R0,[A3+16]
    JZ R0,cepl_resourceselect_eq_zero_true_1038
    JMP cepl_resourceselect_while_end_1037
cepl_resourceselect_eq_zero_true_1038:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_event_step
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1040
    JMP cepl_resourceselect_if_end_1039
cepl_resourceselect_eq_zero_true_1040:
    MOV R0,#0
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+4],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1039:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1042
    JMP cepl_resourceselect_if_end_1041
cepl_resourceselect_eq_true_1042:
    CALL A2,cepl_resourceselect_fn_preview
cepl_resourceselect_if_end_1041:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1044
    JMP cepl_resourceselect_if_end_1043
cepl_resourceselect_eq_true_1044:
    MOV R0,#4
    MOV [A3+16],R0
cepl_resourceselect_if_end_1043:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1046
    JMP cepl_resourceselect_if_end_1045
cepl_resourceselect_eq_true_1046:
    MOV R0,#81
    MOV [A3+8],R0
cepl_resourceselect_if_end_1045:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1048
    JMP cepl_resourceselect_if_end_1047
cepl_resourceselect_eq_true_1048:
    MOV R0,#80
    MOV [A3+8],R0
cepl_resourceselect_if_end_1047:
    LEA A0,cepl_resourceselect_data_act
    MOV R0,[A0]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1050
    JMP cepl_resourceselect_if_end_1049
cepl_resourceselect_eq_true_1050:
    MOV R0,#78
    MOV [A3+8],R0
cepl_resourceselect_if_end_1049:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#74
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1052
    JMP cepl_resourceselect_if_end_1051
cepl_resourceselect_eq_true_1052:
    MOV R0,#70
    MOV [A3+8],R0
cepl_resourceselect_if_end_1051:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#60
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1054
    JMP cepl_resourceselect_if_end_1053
cepl_resourceselect_eq_true_1054:
    MOV R0,#82
    MOV [A3+8],R0
cepl_resourceselect_if_end_1053:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1056
    JMP cepl_resourceselect_if_end_1055
cepl_resourceselect_eq_true_1056:
    MOV R0,#82
    MOV [A3+8],R0
cepl_resourceselect_if_end_1055:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1058
    JMP cepl_resourceselect_if_end_1057
cepl_resourceselect_eq_true_1058:
    MOV R0,#81
    MOV [A3+8],R0
cepl_resourceselect_if_end_1057:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#84
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1060
    JMP cepl_resourceselect_if_end_1059
cepl_resourceselect_eq_true_1060:
    MOV R0,#84
    MOV [A3+8],R0
cepl_resourceselect_if_end_1059:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1062
    JMP cepl_resourceselect_if_end_1061
cepl_resourceselect_eq_true_1062:
    MOV R0,#79
    MOV [A3+8],R0
cepl_resourceselect_if_end_1061:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1065
    JMP cepl_resourceselect_if_else_1063
cepl_resourceselect_eq_zero_true_1065:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1067
    JMP cepl_resourceselect_if_end_1066
cepl_resourceselect_eq_true_1067:
    MOV R0,#90
    MOV [A3+8],R0
cepl_resourceselect_if_end_1066:
    LEA A0,cepl_resourceselect_data_keycode
    MOV R0,[A0]
    MOV R1,#88
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1069
    JMP cepl_resourceselect_if_end_1068
cepl_resourceselect_eq_true_1069:
    MOV R0,#90
    MOV [A3+8],R0
cepl_resourceselect_if_end_1068:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1071
    JMP cepl_resourceselect_if_end_1070
cepl_resourceselect_eq_true_1071:
    MOV R0,#90
    MOV [A3+8],R0
cepl_resourceselect_if_end_1070:
    MOV R0,[A3+8]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1073
    JMP cepl_resourceselect_if_end_1072
cepl_resourceselect_eq_true_1073:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1075
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1076
cepl_resourceselect_u32_eq_zero_1075:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1076:
    JZ R0,cepl_resourceselect_if_end_1074
    MOV R0,#70
    MOV [A3+8],R0
cepl_resourceselect_if_end_1074:
cepl_resourceselect_if_end_1072:
    JMP cepl_resourceselect_if_end_1064
cepl_resourceselect_if_else_1063:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#73
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1078
    JMP cepl_resourceselect_if_end_1077
cepl_resourceselect_eq_true_1078:
    MOV R0,#3
    MOV [A3+16],R0
cepl_resourceselect_if_end_1077:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#68
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1080
    JMP cepl_resourceselect_if_end_1079
cepl_resourceselect_eq_true_1080:
    MOV R0,#2
    MOV [A3+16],R0
cepl_resourceselect_if_end_1079:
cepl_resourceselect_if_end_1064:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_if_end_1081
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
cepl_resourceselect_if_end_1081:
    LEA A0,cepl_resourceselect_data_textchar
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1083
    JMP cepl_resourceselect_if_end_1082
cepl_resourceselect_eq_true_1083:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1085
    JMP cepl_resourceselect_if_end_1084
cepl_resourceselect_eq_true_1085:
    MOV R0,#5
    MOV [A3+16],R0
cepl_resourceselect_if_end_1084:
cepl_resourceselect_if_end_1082:
    JMP cepl_resourceselect_while_begin_1036
cepl_resourceselect_while_end_1037:
    MOV R0,[A3+16]
    CALL A2,cepl_resourceselect_fn_end_form
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1087
    JMP cepl_resourceselect_if_end_1086
cepl_resourceselect_eq_true_1087:
    MOV R0,#1
    MOV R1,#0
    CALL A2,cepl_resourceselect_fn_query_form
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1089
    JMP cepl_resourceselect_if_end_1088
cepl_resourceselect_eq_zero_true_1089:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1090
    MOV R0,#0
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1090:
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
cepl_resourceselect_if_end_1088:
    LEA A1,cepl_resourceselect_data_user_id
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
    MOV R0,#4
    JMP cepl_resourceselect_fn_nav_result_return_43
cepl_resourceselect_if_end_1086:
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
    LEA A0,cepl_resourceselect_str_133
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1091
    JMP A1
cepl_resourceselect_abi_after_1091:
cepl_resourceselect_while_begin_1092:
    LEA A0,cepl_resourceselect_str_134
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1094
    JMP A1
cepl_resourceselect_abi_after_1094:
    LEA A0,cepl_resourceselect_str_135
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1095
    JMP A1
cepl_resourceselect_abi_after_1095:
    LEA A0,cepl_resourceselect_str_136
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1096
    JMP A1
cepl_resourceselect_abi_after_1096:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1098
    JMP cepl_resourceselect_if_end_1097
cepl_resourceselect_eq_true_1098:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1097:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1100
    JMP cepl_resourceselect_if_end_1099
cepl_resourceselect_eq_zero_true_1100:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1103:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1102
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1102
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1101
    JMP cepl_resourceselect_text_len_pair_1103
cepl_resourceselect_text_len_1101:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1102
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1101
cepl_resourceselect_text_len_done_1102:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1105
    JMP cepl_resourceselect_if_end_1104
cepl_resourceselect_eq_zero_true_1105:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1104:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1107
    JMP cepl_resourceselect_if_end_1106
cepl_resourceselect_eq_true_1107:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1109
    JMP cepl_resourceselect_if_end_1108
cepl_resourceselect_eq_true_1109:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1108:
    MOV R0,[A3+8]
    MOV R1,#113
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1111
    JMP cepl_resourceselect_if_end_1110
cepl_resourceselect_eq_true_1111:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_menu_input_return_44
cepl_resourceselect_if_end_1110:
    MOV R0,[A3+8]
    MOV R1,#48
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1112
    MOV R0,#54
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1113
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
cepl_resourceselect_if_end_1113:
cepl_resourceselect_if_end_1112:
cepl_resourceselect_if_end_1106:
cepl_resourceselect_if_end_1099:
    LEA A0,cepl_resourceselect_str_137
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1114
    JMP A1
cepl_resourceselect_abi_after_1114:
    JMP cepl_resourceselect_while_begin_1092
cepl_resourceselect_while_end_1093:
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
    JZ R0,cepl_resourceselect_eq_true_1116
    JMP cepl_resourceselect_if_end_1115
cepl_resourceselect_eq_true_1116:
    CALL A2,cepl_resourceselect_fn_menu_input
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1118
    JMP cepl_resourceselect_if_end_1117
cepl_resourceselect_eq_zero_true_1118:
    MOV R0,#0
    JMP cepl_resourceselect_fn_new_query_return_45
cepl_resourceselect_if_end_1117:
cepl_resourceselect_if_end_1115:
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
    JZ R0,cepl_resourceselect_if_end_1119
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
cepl_resourceselect_if_end_1119:
cepl_resourceselect_while_begin_1120:
    LEA A0,cepl_resourceselect_str_138
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1122
    JMP A1
cepl_resourceselect_abi_after_1122:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1124
    JMP cepl_resourceselect_if_end_1123
cepl_resourceselect_eq_zero_true_1124:
    LEA A0,cepl_resourceselect_str_139
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1125
    JMP A1
cepl_resourceselect_abi_after_1125:
cepl_resourceselect_if_end_1123:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1127
    JMP cepl_resourceselect_if_end_1126
cepl_resourceselect_eq_true_1127:
    LEA A0,cepl_resourceselect_str_140
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1128
    JMP A1
cepl_resourceselect_abi_after_1128:
cepl_resourceselect_if_end_1126:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1131
    JMP cepl_resourceselect_if_else_1129
cepl_resourceselect_eq_true_1131:
    LEA A0,cepl_resourceselect_str_141
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1132
    JMP A1
cepl_resourceselect_abi_after_1132:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1134
    JMP cepl_resourceselect_if_end_1133
cepl_resourceselect_eq_true_1134:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_new_query_return_45
cepl_resourceselect_if_end_1133:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1136
    JMP cepl_resourceselect_if_end_1135
cepl_resourceselect_eq_zero_true_1136:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1139:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1138
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1138
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1137
    JMP cepl_resourceselect_text_len_pair_1139
cepl_resourceselect_text_len_1137:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1138
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1137
cepl_resourceselect_text_len_done_1138:
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1140
    MOV R0,#96
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1142
    MOV R0,[A3+8]
    LEA A0,cepl_resourceselect_array_answer
    CALL A2,cepl_resourceselect_fn_utfok
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1146
    JMP cepl_resourceselect_if_else_1144
cepl_resourceselect_eq_true_1146:
    LEA A0,cepl_resourceselect_array_metakey
    LEA A1,cepl_resourceselect_array_answer
    MOV R3,#97
    JZ R3,cepl_resourceselect_text_copy_trunc_1150
cepl_resourceselect_text_copy_1147:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1148
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1149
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
    JMP cepl_resourceselect_text_copy_1147
cepl_resourceselect_text_copy_last_1148:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1149
    JMP cepl_resourceselect_text_copy_trunc_1150
cepl_resourceselect_text_copy_fit_1149:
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
    JMP cepl_resourceselect_text_copy_done_1151
cepl_resourceselect_text_copy_trunc_1150:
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
cepl_resourceselect_text_copy_done_1151:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1153
    JMP cepl_resourceselect_if_end_1152
cepl_resourceselect_eq_zero_true_1153:
    LEA A0,cepl_resourceselect_str_142
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1154
    JMP A1
cepl_resourceselect_abi_after_1154:
cepl_resourceselect_if_end_1152:
    JMP cepl_resourceselect_if_end_1145
cepl_resourceselect_if_else_1144:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1145:
    JMP cepl_resourceselect_if_end_1143
cepl_resourceselect_if_else_1142:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1143:
    JMP cepl_resourceselect_if_end_1141
cepl_resourceselect_if_else_1140:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1141:
cepl_resourceselect_if_end_1135:
    JMP cepl_resourceselect_if_end_1130
cepl_resourceselect_if_else_1129:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
cepl_resourceselect_if_end_1130:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1156
    JMP cepl_resourceselect_if_end_1155
cepl_resourceselect_eq_true_1156:
    LEA A0,cepl_resourceselect_str_143
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1157
    JMP A1
cepl_resourceselect_abi_after_1157:
cepl_resourceselect_if_end_1155:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1159
    JMP cepl_resourceselect_if_end_1158
cepl_resourceselect_eq_true_1159:
    LEA A0,cepl_resourceselect_str_144
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1160
    JMP A1
cepl_resourceselect_abi_after_1160:
cepl_resourceselect_if_end_1158:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1162
    JMP cepl_resourceselect_if_end_1161
cepl_resourceselect_eq_true_1162:
    LEA A0,cepl_resourceselect_str_145
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1163
    JMP A1
cepl_resourceselect_abi_after_1163:
cepl_resourceselect_if_end_1161:
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1165
    JMP cepl_resourceselect_if_end_1164
cepl_resourceselect_eq_true_1165:
    LEA A0,cepl_resourceselect_str_146
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1166
    JMP A1
cepl_resourceselect_abi_after_1166:
cepl_resourceselect_if_end_1164:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1168
    JMP cepl_resourceselect_if_end_1167
cepl_resourceselect_eq_zero_true_1168:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1170
    JMP cepl_resourceselect_if_end_1169
cepl_resourceselect_eq_true_1170:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_new_query_return_45
cepl_resourceselect_if_end_1169:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1172
    JMP cepl_resourceselect_if_end_1171
cepl_resourceselect_eq_zero_true_1172:
    CALL A2,cepl_resourceselect_fn_build_query
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1174
    JMP cepl_resourceselect_if_end_1173
cepl_resourceselect_eq_true_1174:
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
cepl_resourceselect_if_end_1173:
cepl_resourceselect_if_end_1171:
cepl_resourceselect_if_end_1167:
    LEA A0,cepl_resourceselect_str_147
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1175
    JMP A1
cepl_resourceselect_abi_after_1175:
    JMP cepl_resourceselect_while_begin_1120
cepl_resourceselect_while_end_1121:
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
cepl_resourceselect_while_begin_1176:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_1178
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_1179
cepl_resourceselect_u32_lt_heq_1178:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_resourceselect_u32_lt_done_1179:
    JZ R0,cepl_resourceselect_while_end_1177
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_eq_zero_true_1181
    JMP cepl_resourceselect_if_end_1180
cepl_resourceselect_eq_zero_true_1181:
    MOV R0,#0
    JMP cepl_resourceselect_fn_previous_return_46
cepl_resourceselect_if_end_1180:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1183
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1184
cepl_resourceselect_u32_eq_zero_1183:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1184:
    JZ R0,cepl_resourceselect_if_end_1182
    LEA A0,cepl_resourceselect_str_148
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1185
    JMP A1
cepl_resourceselect_abi_after_1185:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV R0,#1
    JMP cepl_resourceselect_fn_previous_return_46
cepl_resourceselect_if_end_1182:
    LEA A1,cepl_resourceselect_data_nextcursor
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP cepl_resourceselect_while_begin_1176
cepl_resourceselect_while_end_1177:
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
    JZ R0,cepl_resourceselect_eq_true_1187
    JMP cepl_resourceselect_if_end_1186
cepl_resourceselect_eq_true_1187:
cepl_resourceselect_while_begin_1188:
    MOV R0,[A3]
    MOV R1,#15
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1189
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
    JMP cepl_resourceselect_while_begin_1188
cepl_resourceselect_while_end_1189:
    MOV R0,#15
    LEA A1,cepl_resourceselect_data_nav_depth
    MOV [A1],R0
cepl_resourceselect_if_end_1186:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1191
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1192
cepl_resourceselect_u32_eq_zero_1191:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1192:
    JZ R0,cepl_resourceselect_if_end_1190
    LEA A1,cepl_resourceselect_data_saved_next
    MOV A0,[A1]
    LEA A1,cepl_resourceselect_data_chosen
    MOV [A1],A0
cepl_resourceselect_if_end_1190:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1194
    JMP cepl_resourceselect_if_end_1193
cepl_resourceselect_eq_zero_true_1194:
    CALL A2,cepl_resourceselect_fn_previous
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JMP cepl_resourceselect_fn_go_back_return_49
cepl_resourceselect_if_end_1193:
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
cepl_resourceselect_while_begin_1195:
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1198
    JMP cepl_resourceselect_if_end_1197
cepl_resourceselect_eq_zero_true_1198:
    MOV R0,#0
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1197:
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_while_begin_1199:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1200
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1202
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1203
cepl_resourceselect_u32_eq_zero_1202:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1203:
    JZ R0,cepl_resourceselect_if_end_1201
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1201:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1204
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_1207
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_1208
cepl_resourceselect_u32_lt_heq_1207:
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    LT R0,R2
cepl_resourceselect_u32_lt_done_1208:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1206
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1206:
    JMP cepl_resourceselect_if_end_1205
cepl_resourceselect_if_else_1204:
    MOV R0,[A3+16]
    MOV R1,[A3+18]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceselect_u32_lt_heq_1210
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceselect_u32_lt_done_1211
cepl_resourceselect_u32_lt_heq_1210:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_resourceselect_u32_lt_done_1211:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1209
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1209:
cepl_resourceselect_if_end_1205:
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1199
cepl_resourceselect_while_end_1200:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1213
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1214
cepl_resourceselect_u32_eq_zero_1213:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1214:
    JZ R0,cepl_resourceselect_if_end_1212
    MOV R0,#1
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1212:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1216
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1217
cepl_resourceselect_u32_eq_zero_1216:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1217:
    JZ R0,cepl_resourceselect_if_end_1215
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_relocate_return_50
cepl_resourceselect_if_end_1215:
    CALL A2,cepl_resourceselect_fn_advance
    JMP cepl_resourceselect_while_begin_1195
cepl_resourceselect_while_end_1196:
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
    JZ R3,cepl_resourceselect_text_copy_trunc_1221
cepl_resourceselect_text_copy_1218:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1219
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1220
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
    JMP cepl_resourceselect_text_copy_1218
cepl_resourceselect_text_copy_last_1219:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1220
    JMP cepl_resourceselect_text_copy_trunc_1221
cepl_resourceselect_text_copy_fit_1220:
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
    JMP cepl_resourceselect_text_copy_done_1222
cepl_resourceselect_text_copy_trunc_1221:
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
cepl_resourceselect_text_copy_done_1222:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1223
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1223:
cepl_resourceselect_while_begin_1224:
    CALL A2,cepl_resourceselect_fn_nav_menu
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1227
    JMP cepl_resourceselect_if_end_1226
cepl_resourceselect_eq_zero_true_1227:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1228
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1228:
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
    JZ R3,cepl_resourceselect_text_copy_trunc_1232
cepl_resourceselect_text_copy_1229:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1230
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1231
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
    JMP cepl_resourceselect_text_copy_1229
cepl_resourceselect_text_copy_last_1230:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1231
    JMP cepl_resourceselect_text_copy_trunc_1232
cepl_resourceselect_text_copy_fit_1231:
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
    JMP cepl_resourceselect_text_copy_done_1233
cepl_resourceselect_text_copy_trunc_1232:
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
cepl_resourceselect_text_copy_done_1233:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1226:
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#1
    MOV [A3+4],R0
cepl_resourceselect_while_begin_1234:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1236
    JMP cepl_resourceselect_while_end_1235
cepl_resourceselect_eq_true_1236:
    MOV R0,#0
    MOV R1,[A3+8]
    CALL A2,cepl_resourceselect_fn_query_form
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1239
    JMP cepl_resourceselect_if_else_1237
cepl_resourceselect_eq_zero_true_1239:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1240
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1240:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1238
cepl_resourceselect_if_else_1237:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1242
    JMP cepl_resourceselect_if_end_1241
cepl_resourceselect_eq_true_1242:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_has_filter
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1244
    JMP cepl_resourceselect_if_end_1243
cepl_resourceselect_eq_zero_true_1244:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1247:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1246
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1246
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1245
    JMP cepl_resourceselect_text_len_pair_1247
cepl_resourceselect_text_len_1245:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1246
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1245
cepl_resourceselect_text_len_done_1246:
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JZ R0,cepl_resourceselect_eq_zero_true_1249
    JMP cepl_resourceselect_if_end_1248
cepl_resourceselect_eq_zero_true_1249:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_has_filter
    MOV [A1],R0
cepl_resourceselect_if_end_1248:
cepl_resourceselect_if_end_1243:
    LEA A0,cepl_resourceselect_array_answer
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_criterion
    MOV A1,A3
    ADD A1,#28
    MOV A1,[A1]
    MOV R3,#228
    JZ R3,cepl_resourceselect_text_copy_trunc_1253
cepl_resourceselect_text_copy_1250:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1251
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1252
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
    JMP cepl_resourceselect_text_copy_1250
cepl_resourceselect_text_copy_last_1251:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1252
    JMP cepl_resourceselect_text_copy_trunc_1253
cepl_resourceselect_text_copy_fit_1252:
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
    JMP cepl_resourceselect_text_copy_done_1254
cepl_resourceselect_text_copy_trunc_1253:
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
cepl_resourceselect_text_copy_done_1254:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_mode
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1256
    JMP cepl_resourceselect_if_end_1255
cepl_resourceselect_eq_true_1256:
    LEA A0,cepl_resourceselect_array_metakey
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_resourceselect_array_criterion
    MOV A1,A3
    ADD A1,#28
    MOV A1,[A1]
    MOV R3,#228
    JZ R3,cepl_resourceselect_text_copy_trunc_1260
cepl_resourceselect_text_copy_1257:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1258
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1259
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
    JMP cepl_resourceselect_text_copy_1257
cepl_resourceselect_text_copy_last_1258:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1259
    JMP cepl_resourceselect_text_copy_trunc_1260
cepl_resourceselect_text_copy_fit_1259:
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
    JMP cepl_resourceselect_text_copy_done_1261
cepl_resourceselect_text_copy_trunc_1260:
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
cepl_resourceselect_text_copy_done_1261:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_criterion
    MOV R0,#0
    MOV R3,#114
cepl_resourceselect_text_len_pair_1264:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1263
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1263
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1262
    JMP cepl_resourceselect_text_len_pair_1264
cepl_resourceselect_text_len_1262:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1263
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1262
cepl_resourceselect_text_len_done_1263:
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
    JZ R2,cepl_resourceselect_addr_u16_low_1265
    ADD A0,R1
    JMP cepl_resourceselect_addr_u16_done_1266
cepl_resourceselect_addr_u16_low_1265:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceselect_addr_u16_done_1266:
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceselect_str_149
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
cepl_resourceselect_if_end_1255:
    MOV R0,#1
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1241:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1267
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1267:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1268
    MOV R0,#0
    JMP cepl_resourceselect_fn_change_filter_return_51
cepl_resourceselect_if_end_1268:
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
cepl_resourceselect_if_end_1238:
    JMP cepl_resourceselect_while_begin_1234
cepl_resourceselect_while_end_1235:
    JMP cepl_resourceselect_while_begin_1224
cepl_resourceselect_while_end_1225:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1270
    JMP cepl_resourceselect_if_end_1269
cepl_resourceselect_eq_zero_true_1270:
    MOV R0,#0
    JMP cepl_resourceselect_fn_verify_pick_return_52
cepl_resourceselect_if_end_1269:
    SEARCH COUNT
    MOV [A3+16],R0
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    MOV R1,[A3+16]
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1271
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_if_end_1271:
cepl_resourceselect_while_begin_1272:
    MOV R0,[A3+8]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1273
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1275
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1276
cepl_resourceselect_u32_eq_zero_1275:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1276:
    JZ R0,cepl_resourceselect_if_end_1274
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_if_end_1274:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1272
cepl_resourceselect_while_end_1273:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1278
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1279
cepl_resourceselect_u32_eq_zero_1278:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1279:
    JZ R0,cepl_resourceselect_if_end_1277
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourceselect_if_end_1277:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceselect_eq_zero_true_1281
    JMP cepl_resourceselect_if_end_1280
cepl_resourceselect_eq_zero_true_1281:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1283
    JMP cepl_resourceselect_if_end_1282
cepl_resourceselect_eq_zero_true_1283:
    MOV R0,#0
    JMP cepl_resourceselect_fn_verify_pick_return_52
cepl_resourceselect_if_end_1282:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1285
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1286
cepl_resourceselect_u32_eq_zero_1285:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1286:
    JZ R0,cepl_resourceselect_if_end_1284
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_notice
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceselect_fn_verify_pick_return_52
cepl_resourceselect_if_end_1284:
cepl_resourceselect_if_end_1280:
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
cepl_resourceselect_while_begin_1287:
    CALL A2,cepl_resourceselect_fn_nav_result
    MOV [A3+8],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_notice
    MOV [A1],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1290
    JMP cepl_resourceselect_if_end_1289
cepl_resourceselect_eq_zero_true_1290:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1289:
    MOV R0,[A3+8]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1292
    JMP cepl_resourceselect_if_end_1291
cepl_resourceselect_eq_true_1292:
    MOV R0,#5
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1291:
    MOV R0,[A3+8]
    MOV R1,#3
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1293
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1296
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1297
cepl_resourceselect_u32_eq_zero_1296:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1297:
    JZ R0,cepl_resourceselect_if_end_1295
    CALL A2,cepl_resourceselect_fn_verify_pick
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1299
    JMP cepl_resourceselect_if_end_1298
cepl_resourceselect_eq_zero_true_1299:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1298:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1301
    JMP cepl_resourceselect_if_end_1300
cepl_resourceselect_eq_true_1301:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1303
    JMP cepl_resourceselect_if_end_1302
cepl_resourceselect_eq_true_1303:
    MOV R0,#4
    MOV [A3+8],R0
cepl_resourceselect_if_end_1302:
    MOV R0,[A3+8]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1305
    JMP cepl_resourceselect_if_end_1304
cepl_resourceselect_eq_true_1305:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1304:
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
    JZ R0,cepl_resourceselect_if_end_1306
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
    JZ R0,cepl_resourceselect_eq_true_1308
    JMP cepl_resourceselect_if_end_1307
cepl_resourceselect_eq_true_1308:
    LEA A0,cepl_resourceselect_data_remote
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1310
    JMP cepl_resourceselect_if_end_1309
cepl_resourceselect_eq_true_1310:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1312
    JMP cepl_resourceselect_if_end_1311
cepl_resourceselect_eq_zero_true_1312:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1311:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_notice
    MOV [A1],R0
cepl_resourceselect_if_end_1309:
cepl_resourceselect_if_end_1307:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1313
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1313:
cepl_resourceselect_if_end_1306:
cepl_resourceselect_if_end_1300:
cepl_resourceselect_if_end_1295:
    JMP cepl_resourceselect_if_end_1294
cepl_resourceselect_if_else_1293:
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
    JZ R0,cepl_resourceselect_eq_true_1315
    JMP cepl_resourceselect_if_end_1314
cepl_resourceselect_eq_true_1315:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1314:
    MOV R0,[A3+12]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1317
    JMP cepl_resourceselect_if_end_1316
cepl_resourceselect_eq_true_1317:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1319
    JMP cepl_resourceselect_if_end_1318
cepl_resourceselect_eq_zero_true_1319:
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1318:
cepl_resourceselect_if_end_1316:
    MOV R0,[A3+12]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1321
    JMP cepl_resourceselect_if_end_1320
cepl_resourceselect_eq_true_1321:
    CALL A2,cepl_resourceselect_fn_change_filter
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1323
    JMP cepl_resourceselect_if_end_1322
cepl_resourceselect_eq_zero_true_1323:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1322:
cepl_resourceselect_if_end_1320:
    MOV R0,[A3+12]
    MOV R1,#84
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1325
    JMP cepl_resourceselect_if_end_1324
cepl_resourceselect_eq_true_1325:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1328
    JMP cepl_resourceselect_if_else_1326
cepl_resourceselect_eq_zero_true_1328:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1327
cepl_resourceselect_if_else_1326:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1331
    JMP cepl_resourceselect_if_else_1329
cepl_resourceselect_eq_true_1331:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1330
cepl_resourceselect_if_else_1329:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1334
    JMP cepl_resourceselect_if_else_1332
cepl_resourceselect_eq_true_1334:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1333
cepl_resourceselect_if_else_1332:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
cepl_resourceselect_if_end_1333:
cepl_resourceselect_if_end_1330:
cepl_resourceselect_if_end_1327:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1324:
    MOV R0,[A3+12]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1336
    JMP cepl_resourceselect_if_end_1335
cepl_resourceselect_eq_true_1336:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1337
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#-2
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_1338
cepl_resourceselect_if_else_1337:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceselect_if_end_1338:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1335:
    MOV R0,[A3+12]
    MOV R1,#70
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1340
    JMP cepl_resourceselect_if_end_1339
cepl_resourceselect_eq_true_1340:
    CALL A2,cepl_resourceselect_fn_reset_page
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1339:
    MOV R0,[A3+12]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1342
    JMP cepl_resourceselect_if_end_1341
cepl_resourceselect_eq_true_1342:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1344
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1345
cepl_resourceselect_u32_eq_zero_1344:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1345:
    JZ R0,cepl_resourceselect_if_end_1343
    CALL A2,cepl_resourceselect_fn_advance
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1343:
cepl_resourceselect_if_end_1341:
    MOV R0,[A3+12]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1347
    JMP cepl_resourceselect_if_end_1346
cepl_resourceselect_eq_true_1347:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1349
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1350
cepl_resourceselect_u32_eq_zero_1349:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1350:
    JZ R0,cepl_resourceselect_if_end_1348
    CALL A2,cepl_resourceselect_fn_go_back
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1352
    JMP cepl_resourceselect_if_end_1351
cepl_resourceselect_eq_zero_true_1352:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1351:
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceselect_if_end_1348:
cepl_resourceselect_if_end_1346:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1354
    JMP cepl_resourceselect_if_end_1353
cepl_resourceselect_eq_true_1354:
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1356
    JMP cepl_resourceselect_if_end_1355
cepl_resourceselect_eq_zero_true_1356:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1355:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1358
    JMP cepl_resourceselect_if_end_1357
cepl_resourceselect_eq_zero_true_1358:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1360
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1361
cepl_resourceselect_u32_eq_zero_1360:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1361:
    JZ R0,cepl_resourceselect_if_end_1359
    MOV A0,#0
    CALL A2,cepl_resourceselect_fn_relocate
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1363
    JMP cepl_resourceselect_if_end_1362
cepl_resourceselect_eq_zero_true_1363:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_loop_return_53
cepl_resourceselect_if_end_1362:
cepl_resourceselect_if_end_1359:
cepl_resourceselect_if_end_1357:
cepl_resourceselect_if_end_1353:
cepl_resourceselect_if_end_1294:
    JMP cepl_resourceselect_while_begin_1287
cepl_resourceselect_while_end_1288:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1365
    JMP cepl_resourceselect_if_end_1364
cepl_resourceselect_eq_zero_true_1365:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_start_return_54
cepl_resourceselect_if_end_1364:
    CALL A2,cepl_resourceselect_fn_reset_page
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_eq_zero_true_1367
    JMP cepl_resourceselect_if_end_1366
cepl_resourceselect_eq_zero_true_1367:
    MOV A0,#0
    JMP cepl_resourceselect_fn_visual_start_return_54
cepl_resourceselect_if_end_1366:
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
    JZ R3,cepl_resourceselect_text_copy_trunc_1371
cepl_resourceselect_text_copy_1368:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceselect_text_copy_last_1369
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1370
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
    JMP cepl_resourceselect_text_copy_1368
cepl_resourceselect_text_copy_last_1369:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceselect_text_copy_fit_1370
    JMP cepl_resourceselect_text_copy_trunc_1371
cepl_resourceselect_text_copy_fit_1370:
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
    JMP cepl_resourceselect_text_copy_done_1372
cepl_resourceselect_text_copy_trunc_1371:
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
cepl_resourceselect_text_copy_done_1372:
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1373
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1373:
    LEA A0,cepl_resourceselect_array_filterbuf
    MOV R0,#0
    MOV R3,#124
cepl_resourceselect_text_len_pair_1376:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1375
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1375
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1374
    JMP cepl_resourceselect_text_len_pair_1376
cepl_resourceselect_text_len_1374:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1375
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1374
cepl_resourceselect_text_len_done_1375:
    LEA A1,cepl_resourceselect_data_flen
    MOV [A1],R0
    LEA A0,cepl_resourceselect_array_filterbuf
    LEA A1,cepl_resourceselect_data_filterstr
    MOV [A1],A0
    MOV R0,#220
    LEA A1,cepl_resourceselect_data_flen
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_end_1377
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1377:
    LEA A0,cepl_resourceselect_data_flen
    MOV R0,[A0]
    LEA A0,cepl_resourceselect_array_filterbuf
    CALL A2,cepl_resourceselect_fn_utfok
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1379
    JMP cepl_resourceselect_if_end_1378
cepl_resourceselect_eq_zero_true_1379:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1378:
    CALL A2,cepl_resourceselect_fn_filterok
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1381
    JMP cepl_resourceselect_if_end_1380
cepl_resourceselect_eq_zero_true_1381:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1380:
    LEA A0,cepl_resourceselect_data_flen
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1382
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
    JZ R0,cepl_resourceselect_eq_zero_true_1384
    JMP cepl_resourceselect_if_end_1383
cepl_resourceselect_eq_zero_true_1384:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1383:
cepl_resourceselect_if_end_1382:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    CALL A2,cepl_resourceselect_fn_display_setup
    LEA A0,cepl_resourceselect_data_nav_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1386
    JMP cepl_resourceselect_if_end_1385
cepl_resourceselect_eq_true_1386:
    CALL A2,cepl_resourceselect_fn_visual_start
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1385:
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1388
    JMP cepl_resourceselect_if_end_1387
cepl_resourceselect_eq_true_1388:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1387:
    CALL A2,cepl_resourceselect_fn_new_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1390
    JMP cepl_resourceselect_if_end_1389
cepl_resourceselect_eq_zero_true_1390:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1389:
cepl_resourceselect_while_begin_1391:
    CALL A2,cepl_resourceselect_fn_fetch
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1394
    JMP cepl_resourceselect_if_end_1393
cepl_resourceselect_eq_zero_true_1394:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1393:
    LEA A0,cepl_resourceselect_str_150
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1395
    JMP A1
cepl_resourceselect_abi_after_1395:
    LEA A1,cepl_resourceselect_data_page
    MOV A0,[A1]
    ADD A0,#1
    LEA A1,cepl_resourceselect_data_rid
    MOV [A1],A0
    MOV R1,#10
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_1396
    JMP A1
cepl_resourceselect_abi_after_1396:
    LEA A0,cepl_resourceselect_str_151
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1397
    JMP A1
cepl_resourceselect_abi_after_1397:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1400
    JMP cepl_resourceselect_if_else_1398
cepl_resourceselect_eq_true_1400:
    LEA A0,cepl_resourceselect_str_152
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1401
    JMP A1
cepl_resourceselect_abi_after_1401:
    JMP cepl_resourceselect_if_end_1399
cepl_resourceselect_if_else_1398:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1404
    JMP cepl_resourceselect_if_else_1402
cepl_resourceselect_eq_true_1404:
    LEA A0,cepl_resourceselect_str_152
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1405
    JMP A1
cepl_resourceselect_abi_after_1405:
    JMP cepl_resourceselect_if_end_1403
cepl_resourceselect_if_else_1402:
    LEA A0,cepl_resourceselect_str_153
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1406
    JMP A1
cepl_resourceselect_abi_after_1406:
cepl_resourceselect_if_end_1403:
cepl_resourceselect_if_end_1399:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1407
    LEA A0,cepl_resourceselect_str_154
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1409
    JMP A1
cepl_resourceselect_abi_after_1409:
    JMP cepl_resourceselect_if_end_1408
cepl_resourceselect_if_else_1407:
    LEA A0,cepl_resourceselect_str_155
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1410
    JMP A1
cepl_resourceselect_abi_after_1410:
cepl_resourceselect_if_end_1408:
    LEA A0,cepl_resourceselect_str_156
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1411
    JMP A1
cepl_resourceselect_abi_after_1411:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1412
    JMP A1
cepl_resourceselect_abi_after_1412:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1414
    JMP cepl_resourceselect_if_end_1413
cepl_resourceselect_eq_zero_true_1414:
    LEA A0,cepl_resourceselect_str_157
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1415
    JMP A1
cepl_resourceselect_abi_after_1415:
cepl_resourceselect_if_end_1413:
    MOV R0,#0
    MOV [A3+32],R0
cepl_resourceselect_while_begin_1416:
    MOV R0,[A3+32]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1417
    LEA A0,cepl_resourceselect_array_ids
    MOV R1,[A3+32]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceselect_data_rid
    MOV [A0],A1
    LEA A0,cepl_resourceselect_str_158
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1418
    JMP A1
cepl_resourceselect_abi_after_1418:
    MOV R1,#10
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_resourceselect_abi_after_1419
    JMP A1
cepl_resourceselect_abi_after_1419:
    LEA A0,cepl_resourceselect_str_159
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1420
    JMP A1
cepl_resourceselect_abi_after_1420:
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_print_name
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1422
    JMP cepl_resourceselect_if_end_1421
cepl_resourceselect_eq_zero_true_1422:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1423
    JMP A1
cepl_resourceselect_abi_after_1423:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1421:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1425
    JMP cepl_resourceselect_if_end_1424
cepl_resourceselect_eq_true_1425:
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_print_type
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1427
    JMP cepl_resourceselect_if_end_1426
cepl_resourceselect_eq_zero_true_1427:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1428
    JMP A1
cepl_resourceselect_abi_after_1428:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1426:
cepl_resourceselect_if_end_1424:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_resourceselect_abi_after_1429
    JMP A1
cepl_resourceselect_abi_after_1429:
    LEA A0,cepl_resourceselect_data_info_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1431
    JMP cepl_resourceselect_if_end_1430
cepl_resourceselect_eq_true_1431:
    LEA A1,cepl_resourceselect_data_rid
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_print_info
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1433
    JMP cepl_resourceselect_if_end_1432
cepl_resourceselect_eq_zero_true_1433:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1432:
cepl_resourceselect_if_end_1430:
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1416
cepl_resourceselect_while_end_1417:
    LEA A0,cepl_resourceselect_str_160
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1434
    JMP A1
cepl_resourceselect_abi_after_1434:
    LEA A0,cepl_resourceselect_str_161
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1435
    JMP A1
cepl_resourceselect_abi_after_1435:
    LEA A0,cepl_resourceselect_str_162
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1436
    JMP A1
cepl_resourceselect_abi_after_1436:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1438
    JMP cepl_resourceselect_if_end_1437
cepl_resourceselect_eq_true_1438:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1437:
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1440
    JMP cepl_resourceselect_if_end_1439
cepl_resourceselect_eq_zero_true_1440:
    MOV R0,#0
    MOV [A3+36],R0
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1443:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1442
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1442
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1441
    JMP cepl_resourceselect_text_len_pair_1443
cepl_resourceselect_text_len_1441:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1442
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1441
cepl_resourceselect_text_len_done_1442:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1445
    JMP cepl_resourceselect_if_end_1444
cepl_resourceselect_eq_true_1445:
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
    JZ R0,cepl_resourceselect_if_end_1446
    MOV R0,#122
    LEA A1,cepl_resourceselect_data_choice
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1447
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceselect_if_end_1447:
cepl_resourceselect_if_end_1446:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1449
    JMP cepl_resourceselect_if_end_1448
cepl_resourceselect_eq_true_1449:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1448:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#90
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1451
    JMP cepl_resourceselect_if_end_1450
cepl_resourceselect_eq_true_1451:
    LEA A0,cepl_resourceselect_data_cnt
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1453
    JMP cepl_resourceselect_if_end_1452
cepl_resourceselect_eq_zero_true_1453:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1455
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1456
cepl_resourceselect_u32_eq_zero_1455:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1456:
    JZ R0,cepl_resourceselect_if_end_1454
    MOV R0,#4
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1454:
cepl_resourceselect_if_end_1452:
cepl_resourceselect_if_end_1450:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1458
    JMP cepl_resourceselect_if_end_1457
cepl_resourceselect_eq_true_1458:
    MOV R0,#0
    MOV [A3+12],R0
    CALL A2,cepl_resourceselect_fn_new_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1460
    JMP cepl_resourceselect_if_end_1459
cepl_resourceselect_eq_zero_true_1460:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1459:
cepl_resourceselect_if_end_1457:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#84
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1462
    JMP cepl_resourceselect_if_end_1461
cepl_resourceselect_eq_true_1462:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_eq_zero_true_1465
    JMP cepl_resourceselect_if_else_1463
cepl_resourceselect_eq_zero_true_1465:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1464
cepl_resourceselect_if_else_1463:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1468
    JMP cepl_resourceselect_if_else_1466
cepl_resourceselect_eq_true_1468:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1467
cepl_resourceselect_if_else_1466:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1471
    JMP cepl_resourceselect_if_else_1469
cepl_resourceselect_eq_true_1471:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
    JMP cepl_resourceselect_if_end_1470
cepl_resourceselect_if_else_1469:
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_viewflags
    MOV [A1],R0
cepl_resourceselect_if_end_1470:
cepl_resourceselect_if_end_1467:
cepl_resourceselect_if_end_1464:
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
cepl_resourceselect_if_end_1461:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1473
    JMP cepl_resourceselect_if_end_1472
cepl_resourceselect_eq_true_1473:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_else_1474
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#-2
    MOV [A0],R0
    JMP cepl_resourceselect_if_end_1475
cepl_resourceselect_if_else_1474:
    LEA A0,cepl_resourceselect_data_viewflags
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceselect_if_end_1475:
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
cepl_resourceselect_if_end_1472:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#70
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1477
    JMP cepl_resourceselect_if_end_1476
cepl_resourceselect_eq_true_1477:
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_page
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_cursor
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
cepl_resourceselect_if_end_1476:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1479
    JMP cepl_resourceselect_if_end_1478
cepl_resourceselect_eq_true_1479:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1482
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1483
cepl_resourceselect_u32_eq_zero_1482:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1483:
    JZ R0,cepl_resourceselect_if_else_1480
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
    JMP cepl_resourceselect_if_end_1481
cepl_resourceselect_if_else_1480:
    LEA A0,cepl_resourceselect_str_163
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1484
    JMP A1
cepl_resourceselect_abi_after_1484:
cepl_resourceselect_if_end_1481:
cepl_resourceselect_if_end_1478:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1486
    JMP cepl_resourceselect_if_end_1485
cepl_resourceselect_eq_true_1486:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1488
    MOV R0,#1
    JMP cepl_resourceselect_u32_eq_done_1489
cepl_resourceselect_u32_eq_zero_1488:
    MOV R0,#0
cepl_resourceselect_u32_eq_done_1489:
    JZ R0,cepl_resourceselect_if_end_1487
    CALL A2,cepl_resourceselect_fn_previous
    MOV [A3+8],R0
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_nav_row
    MOV [A1],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1491
    JMP cepl_resourceselect_if_end_1490
cepl_resourceselect_eq_zero_true_1491:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1490:
cepl_resourceselect_if_end_1487:
cepl_resourceselect_if_end_1485:
cepl_resourceselect_if_end_1444:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1493
    JMP cepl_resourceselect_if_end_1492
cepl_resourceselect_eq_true_1493:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#73
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1495
    JMP cepl_resourceselect_if_end_1494
cepl_resourceselect_eq_true_1495:
    MOV R0,#1
    MOV [A3+36],R0
    LEA A0,cepl_resourceselect_str_164
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1496
    JMP A1
cepl_resourceselect_abi_after_1496:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#161
    CALL A2,cepl_resourceselect_helper_readline
    LEA A1,cepl_resourceselect_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1498
    JMP cepl_resourceselect_if_end_1497
cepl_resourceselect_eq_true_1498:
    MOV R0,#3
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1497:
    LEA A0,cepl_resourceselect_array_answer
    MOV R0,#0
    MOV R3,#80
cepl_resourceselect_text_len_pair_1501:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceselect_text_len_done_1500
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceselect_text_len_done_1500
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceselect_text_len_1499
    JMP cepl_resourceselect_text_len_pair_1501
cepl_resourceselect_text_len_1499:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceselect_text_len_done_1500
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceselect_text_len_1499
cepl_resourceselect_text_len_done_1500:
    MOV [A3+12],R0
    LEA A0,cepl_resourceselect_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceselect_if_end_1502
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourceselect_if_end_1502:
cepl_resourceselect_if_end_1494:
cepl_resourceselect_if_end_1492:
    MOV R0,[A3+12]
    CALL A2,cepl_resourceselect_fn_decimal_ok
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1505
    JMP cepl_resourceselect_if_else_1503
cepl_resourceselect_eq_true_1505:
    MOV R0,[A3+12]
    CALL A2,cepl_resourceselect_fn_read_id
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+32],R0
cepl_resourceselect_while_begin_1506:
    MOV R0,[A3+32]
    LEA A1,cepl_resourceselect_data_cnt
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceselect_while_end_1507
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1509
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1510
cepl_resourceselect_u32_eq_zero_1509:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1510:
    JZ R0,cepl_resourceselect_if_end_1508
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceselect_if_end_1508:
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceselect_while_begin_1506
cepl_resourceselect_while_end_1507:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1513
    JMP cepl_resourceselect_if_else_1511
cepl_resourceselect_eq_true_1513:
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1516
    JMP cepl_resourceselect_if_else_1514
cepl_resourceselect_eq_true_1516:
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_detail_card
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1518
    JMP cepl_resourceselect_if_end_1517
cepl_resourceselect_eq_zero_true_1518:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1517:
    JMP cepl_resourceselect_if_end_1515
cepl_resourceselect_if_else_1514:
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_id_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1520
    JMP cepl_resourceselect_if_end_1519
cepl_resourceselect_eq_zero_true_1520:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1519:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1522
    JMP cepl_resourceselect_if_end_1521
cepl_resourceselect_eq_zero_true_1522:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1521:
    SEARCH COUNT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1524
    JMP cepl_resourceselect_if_end_1523
cepl_resourceselect_eq_true_1524:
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
    JZ R0,cepl_resourceselect_u32_eq_zero_1526
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1527
cepl_resourceselect_u32_eq_zero_1526:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1527:
    JZ R0,cepl_resourceselect_if_end_1525
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_result
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1525:
cepl_resourceselect_if_end_1523:
    LEA A0,cepl_resourceselect_str_165
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1528
    JMP A1
cepl_resourceselect_abi_after_1528:
    CALL A2,cepl_resourceselect_fn_new_query
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourceselect_eq_zero_true_1530
    JMP cepl_resourceselect_if_end_1529
cepl_resourceselect_eq_zero_true_1530:
    MOV A0,#0
    JMP cepl_resourceselect_fn_session_return_55
cepl_resourceselect_if_end_1529:
cepl_resourceselect_if_end_1515:
    JMP cepl_resourceselect_if_end_1512
cepl_resourceselect_if_else_1511:
    LEA A0,cepl_resourceselect_str_166
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1531
    JMP A1
cepl_resourceselect_abi_after_1531:
cepl_resourceselect_if_end_1512:
    JMP cepl_resourceselect_if_end_1504
cepl_resourceselect_if_else_1503:
    MOV R0,#1
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceselect_if_else_1532
    LEA A0,cepl_resourceselect_str_167
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1534
    JMP A1
cepl_resourceselect_abi_after_1534:
    LEA A0,cepl_resourceselect_str_168
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1535
    JMP A1
cepl_resourceselect_abi_after_1535:
    JMP cepl_resourceselect_if_end_1533
cepl_resourceselect_if_else_1532:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1537
    JMP cepl_resourceselect_if_end_1536
cepl_resourceselect_eq_true_1537:
    LEA A0,cepl_resourceselect_data_choice
    MOV R0,[A0]
    MOV R1,#48
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1538
    MOV R0,#57
    LEA A1,cepl_resourceselect_data_choice
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceselect_if_end_1539
    LEA A0,cepl_resourceselect_str_169
    MOV A1,#ABI_WRITE
    LEA A2,cepl_resourceselect_abi_after_1540
    JMP A1
cepl_resourceselect_abi_after_1540:
cepl_resourceselect_if_end_1539:
cepl_resourceselect_if_end_1538:
cepl_resourceselect_if_end_1536:
cepl_resourceselect_if_end_1533:
cepl_resourceselect_if_end_1504:
cepl_resourceselect_if_end_1439:
    JMP cepl_resourceselect_while_begin_1391
cepl_resourceselect_while_end_1392:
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
    JZ R0,cepl_resourceselect_if_end_1541
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_choose_core_return_56
cepl_resourceselect_if_end_1541:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceselect_data_mode
    MOV [A1],R0
    FILE INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1542
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_choose_core_return_56
cepl_resourceselect_if_end_1542:
    SEARCH INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1543
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_choose_core_return_56
cepl_resourceselect_if_end_1543:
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
cepl_resourceselect_while_begin_1544:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceselect_while_end_1545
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
    JMP cepl_resourceselect_while_begin_1544
cepl_resourceselect_while_end_1545:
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
    JZ R0,cepl_resourceselect_eq_true_1547
    JMP cepl_resourceselect_if_end_1546
cepl_resourceselect_eq_true_1547:
    LEA A0,cepl_resourceselect_data_err
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1548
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
cepl_resourceselect_if_end_1548:
    INPUT RESET
    LEA A0,cepl_resourceselect_data_browsing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1550
    JMP cepl_resourceselect_if_end_1549
cepl_resourceselect_eq_true_1550:
    LEA A0,cepl_resourceselect_data_result
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1552
    JMP cepl_resourceselect_if_end_1551
cepl_resourceselect_eq_true_1552:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
cepl_resourceselect_if_end_1551:
    LEA A0,cepl_resourceselect_data_result
    MOV R0,[A0]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1554
    JMP cepl_resourceselect_if_end_1553
cepl_resourceselect_eq_true_1554:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
cepl_resourceselect_if_end_1553:
cepl_resourceselect_if_end_1549:
cepl_resourceselect_if_end_1546:
    LEA A0,cepl_resourceselect_data_result
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_if_end_1555
    MOV A0,#0
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
cepl_resourceselect_if_end_1555:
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
    JZ R0,cepl_resourceselect_eq_zero_true_1557
    JMP cepl_resourceselect_if_end_1556
cepl_resourceselect_eq_zero_true_1557:
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_return_to_list_return_70
cepl_resourceselect_if_end_1556:
    FILE INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1558
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_return_to_list_return_70
cepl_resourceselect_if_end_1558:
    SEARCH INFLIGHT
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceselect_if_end_1559
    MOV R0,#2
    LEA A1,cepl_resourceselect_data_err
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourceselect_fn_return_to_list_return_70
cepl_resourceselect_if_end_1559:
    MOV R0,#0
    LEA A1,cepl_resourceselect_data_suspended
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_browsing
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceselect_data_nav_mode
    MOV [A1],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceselect_if_end_1560
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceselect_u32_eq_zero_1562
    MOV R0,#0
    JMP cepl_resourceselect_u32_eq_done_1563
cepl_resourceselect_u32_eq_zero_1562:
    MOV R0,#1
cepl_resourceselect_u32_eq_done_1563:
    JZ R0,cepl_resourceselect_if_end_1561
    LEA A1,cepl_resourceselect_data_chosen
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
cepl_resourceselect_if_end_1561:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceselect_fn_relocate
    MOV [A3+16],R0
cepl_resourceselect_if_end_1560:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceselect_eq_true_1565
    JMP cepl_resourceselect_if_end_1564
cepl_resourceselect_eq_true_1565:
    CALL A2,cepl_resourceselect_fn_visual_loop
    LEA A1,cepl_resourceselect_data_selected
    MOV [A1],A0
cepl_resourceselect_if_end_1564:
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
cepl_resourceselect_str_91: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x20,0x2F,0x20,0x20,0x53,0x45,0x41,0x52,0x43,0x48,0x20,0x51,0x55,0x45,0x52,0x59,0x00
cepl_resourceselect_str_92: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x74,0x65,0x78,0x74,0x20,0x76,0x61,0x6C,0x75,0x65,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x20,0x61,0x6C,0x6C,0x6F,0x77,0x65,0x64,0x29,0x00
cepl_resourceselect_str_93: .byte 0x54,0x61,0x62,0x20,0x20,0x43,0x68,0x61,0x6E,0x67,0x65,0x20,0x66,0x69,0x65,0x6C,0x64,0x20,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x4E,0x65,0x78,0x74,0x20,0x2F,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x00
cepl_resourceselect_str_94: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x43,0x6F,0x6E,0x66,0x69,0x72,0x6D,0x20,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x42,0x61,0x63,0x6B,0x00
cepl_resourceselect_str_95: .byte 0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x72,0x65,0x6A,0x65,0x63,0x74,0x65,0x64,0x2E,0x20,0x43,0x68,0x65,0x63,0x6B,0x20,0x79,0x6F,0x75,0x72,0x20,0x71,0x75,0x65,0x72,0x79,0x20,0x6F,0x72,0x20,0x70,0x72,0x65,0x73,0x73,0x20,0x45,0x73,0x63,0x2E,0x00
cepl_resourceselect_str_96: .byte 0x46,0x69,0x65,0x6C,0x64,0x20,0x66,0x75,0x6C,0x6C,0x2E,0x20,0x49,0x6E,0x70,0x75,0x74,0x20,0x77,0x61,0x73,0x20,0x6E,0x6F,0x74,0x20,0x69,0x6E,0x73,0x65,0x72,0x74,0x65,0x64,0x2E,0x00
cepl_resourceselect_str_97: .byte 0x55,0x73,0x65,0x20,0x6F,0x6E,0x65,0x20,0x6C,0x69,0x6E,0x65,0x20,0x6F,0x66,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x74,0x65,0x78,0x74,0x2E,0x00
cepl_resourceselect_str_98: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x20,0x6D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x6B,0x65,0x79,0x2E,0x00
cepl_resourceselect_str_99: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x6E,0x20,0x49,0x44,0x20,0x73,0x68,0x6F,0x77,0x6E,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x00
cepl_resourceselect_str_100: .byte 0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x69,0x6E,0x70,0x75,0x74,0x20,0x6F,0x72,0x20,0x71,0x75,0x65,0x72,0x79,0x20,0x74,0x6F,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x2E,0x20,0x45,0x64,0x69,0x74,0x20,0x74,0x68,0x65,0x20,0x66,0x69,0x65,0x6C,0x64,0x20,0x61,0x6E,0x64,0x20,0x72,0x65,0x74,0x72,0x79,0x2E,0x00
cepl_resourceselect_str_101: .byte 0x2D,0x00
cepl_resourceselect_str_102: .byte 0x50,0x41,0x43,0x4B,0x41,0x47,0x45,0x00
cepl_resourceselect_str_103: .byte 0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x73,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x00
cepl_resourceselect_str_104: .byte 0x4E,0x61,0x6D,0x65,0x00
cepl_resourceselect_str_105: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x74,0x79,0x70,0x65,0x00
cepl_resourceselect_str_106: .byte 0x42,0x79,0x74,0x65,0x73,0x00
cepl_resourceselect_str_107: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x20,0x2F,0x20,0x20,0x50,0x61,0x67,0x65,0x20,0x00
cepl_resourceselect_str_108: .byte 0x4C,0x61,0x74,0x65,0x73,0x74,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x61,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_109: .byte 0x41,0x6C,0x6C,0x20,0x76,0x65,0x72,0x73,0x69,0x6F,0x6E,0x73,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x61,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_110: .byte 0x41,0x6C,0x6C,0x20,0x76,0x65,0x72,0x73,0x69,0x6F,0x6E,0x73,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x64,0x65,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_111: .byte 0x4C,0x61,0x74,0x65,0x73,0x74,0x20,0x20,0x20,0x20,0x7C,0x20,0x20,0x20,0x20,0x49,0x44,0x20,0x64,0x65,0x73,0x63,0x65,0x6E,0x64,0x69,0x6E,0x67,0x00
cepl_resourceselect_str_112: .byte 0x4F,0x6E,0x6C,0x79,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_113: .byte 0x50,0x67,0x55,0x70,0x20,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_114: .byte 0x50,0x67,0x44,0x6E,0x20,0x20,0x4E,0x65,0x78,0x74,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_115: .byte 0x50,0x67,0x55,0x70,0x20,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x70,0x61,0x67,0x65,0x20,0x20,0x20,0x20,0x50,0x67,0x44,0x6E,0x20,0x20,0x4E,0x65,0x78,0x74,0x20,0x70,0x61,0x67,0x65,0x00
cepl_resourceselect_str_116: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x41,0x6C,0x6C,0x00
cepl_resourceselect_str_117: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x4E,0x61,0x6D,0x65,0x00
cepl_resourceselect_str_118: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x00
cepl_resourceselect_str_119: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x00
cepl_resourceselect_str_120: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x00
cepl_resourceselect_str_121: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x49,0x44,0x00
cepl_resourceselect_str_122: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x00
cepl_resourceselect_str_123: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x20,0x20,0x20,0x20,0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x00
cepl_resourceselect_str_124: .byte 0x44,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_resourceselect_str_125: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x00
cepl_resourceselect_str_126: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x20,0x20,0x20,0x49,0x20,0x20,0x49,0x6E,0x66,0x6F,0x20,0x20,0x20,0x20,0x44,0x20,0x20,0x49,0x44,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x00
cepl_resourceselect_str_127: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x6F,0x72,0x20,0x49,0x20,0x49,0x6E,0x66,0x6F,0x20,0x20,0x20,0x20,0x44,0x20,0x49,0x44,0x20,0x20,0x20,0x20,0x4E,0x20,0x4E,0x65,0x77,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x45,0x78,0x69,0x74,0x00
cepl_resourceselect_str_128: .byte 0x52,0x20,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x20,0x20,0x20,0x54,0x20,0x20,0x48,0x69,0x73,0x74,0x6F,0x72,0x79,0x20,0x20,0x20,0x20,0x4F,0x20,0x20,0x4F,0x72,0x64,0x65,0x72,0x20,0x20,0x20,0x20,0x48,0x6F,0x6D,0x65,0x20,0x20,0x46,0x69,0x72,0x73,0x74,0x20,0x70,0x61,0x67,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x64,0x20,0x20,0x4C,0x61,0x73,0x74,0x20,0x72,0x6F,0x77,0x00
cepl_resourceselect_str_129: .byte 0x4E,0x61,0x76,0x69,0x67,0x61,0x74,0x69,0x6F,0x6E,0x20,0x72,0x65,0x61,0x64,0x79,0x00
cepl_resourceselect_str_130: .byte 0x4E,0x61,0x76,0x69,0x67,0x61,0x74,0x69,0x6F,0x6E,0x20,0x72,0x65,0x61,0x64,0x79,0x20,0x20,0x20,0x20,0x52,0x20,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x61,0x67,0x61,0x69,0x6E,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x52,0x65,0x74,0x75,0x72,0x6E,0x20,0x65,0x6D,0x70,0x74,0x79,0x00
cepl_resourceselect_str_131: .byte 0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x65,0x73,0x20,0x20,0x20,0x20,0x52,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x20,0x20,0x20,0x4E,0x20,0x4E,0x65,0x77,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x45,0x78,0x69,0x74,0x00
cepl_resourceselect_str_132: .byte 0x53,0x65,0x6C,0x65,0x63,0x74,0x69,0x6F,0x6E,0x20,0x6E,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x65,0x72,0x20,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x2E,0x20,0x4C,0x69,0x73,0x74,0x20,0x75,0x70,0x64,0x61,0x74,0x65,0x64,0x2E,0x00
cepl_resourceselect_str_133: .byte 0x2D,0x2D,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x20,0x73,0x65,0x74,0x75,0x70,0x20,0x2D,0x2D,0x0A,0x00
cepl_resourceselect_str_134: .byte 0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x6D,0x6F,0x64,0x65,0x20,0x28,0x45,0x6E,0x74,0x65,0x72,0x20,0x3D,0x20,0x4E,0x61,0x6D,0x65,0x20,0x2F,0x20,0x61,0x6C,0x6C,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_135: .byte 0x30,0x20,0x4E,0x61,0x6D,0x65,0x20,0x7C,0x20,0x31,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x20,0x7C,0x20,0x32,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x7C,0x20,0x33,0x20,0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x0A,0x00
cepl_resourceselect_str_136: .byte 0x34,0x20,0x49,0x44,0x20,0x7C,0x20,0x35,0x20,0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x7C,0x20,0x36,0x20,0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x20,0x7C,0x20,0x51,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x0A,0x00
cepl_resourceselect_str_137: .byte 0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x20,0x6D,0x6F,0x64,0x65,0x3B,0x20,0x74,0x72,0x79,0x20,0x61,0x67,0x61,0x69,0x6E,0x2E,0x0A,0x00
cepl_resourceselect_str_138: .byte 0x2D,0x2D,0x20,0x53,0x45,0x41,0x52,0x43,0x48,0x20,0x51,0x55,0x45,0x52,0x59,0x20,0x28,0x45,0x6E,0x74,0x65,0x72,0x20,0x74,0x6F,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x29,0x20,0x2D,0x2D,0x0A,0x00
cepl_resourceselect_str_139: .byte 0x4E,0x61,0x6D,0x65,0x20,0x63,0x6F,0x6E,0x74,0x61,0x69,0x6E,0x73,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x20,0x3D,0x20,0x61,0x6C,0x6C,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_140: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x20,0x28,0x65,0x78,0x61,0x63,0x74,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_141: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x6B,0x65,0x79,0x3A,0x0A,0x00
cepl_resourceselect_str_142: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x74,0x65,0x78,0x74,0x20,0x76,0x61,0x6C,0x75,0x65,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x20,0x61,0x6C,0x6C,0x6F,0x77,0x65,0x64,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_143: .byte 0x50,0x61,0x63,0x6B,0x61,0x67,0x65,0x20,0x49,0x44,0x3A,0x0A,0x00
cepl_resourceselect_str_144: .byte 0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x3A,0x0A,0x00
cepl_resourceselect_str_145: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x63,0x6F,0x6E,0x74,0x61,0x69,0x6E,0x73,0x20,0x28,0x6E,0x6F,0x6E,0x65,0x6D,0x70,0x74,0x79,0x20,0x74,0x65,0x78,0x74,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_146: .byte 0x45,0x78,0x70,0x72,0x65,0x73,0x73,0x69,0x6F,0x6E,0x20,0x28,0x41,0x4E,0x44,0x20,0x2F,0x20,0x4F,0x52,0x20,0x2F,0x20,0x4E,0x4F,0x54,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_147: .byte 0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x69,0x6E,0x70,0x75,0x74,0x20,0x6F,0x72,0x20,0x71,0x75,0x65,0x72,0x79,0x20,0x74,0x6F,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x3B,0x20,0x74,0x72,0x79,0x20,0x61,0x67,0x61,0x69,0x6E,0x2E,0x0A,0x00
cepl_resourceselect_str_148: .byte 0x43,0x61,0x74,0x61,0x6C,0x6F,0x67,0x20,0x63,0x68,0x61,0x6E,0x67,0x65,0x64,0x3B,0x20,0x72,0x65,0x74,0x75,0x72,0x6E,0x69,0x6E,0x67,0x20,0x74,0x6F,0x20,0x66,0x69,0x72,0x73,0x74,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_149: .byte 0x20,0x3D,0x20,0x00
cepl_resourceselect_str_150: .byte 0x2D,0x2D,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x72,0x65,0x73,0x75,0x6C,0x74,0x73,0x20,0x7C,0x20,0x50,0x61,0x67,0x65,0x20,0x00
cepl_resourceselect_str_151: .byte 0x20,0x7C,0x20,0x00
cepl_resourceselect_str_152: .byte 0x54,0x65,0x72,0x6D,0x69,0x6E,0x61,0x6C,0x00
cepl_resourceselect_str_153: .byte 0x41,0x6C,0x6C,0x00
cepl_resourceselect_str_154: .byte 0x20,0x49,0x44,0x20,0x64,0x65,0x73,0x63,0x00
cepl_resourceselect_str_155: .byte 0x20,0x49,0x44,0x20,0x61,0x73,0x63,0x00
cepl_resourceselect_str_156: .byte 0x20,0x2D,0x2D,0x00
cepl_resourceselect_str_157: .byte 0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x73,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_158: .byte 0x49,0x44,0x20,0x00
cepl_resourceselect_str_159: .byte 0x20,0x20,0x00
cepl_resourceselect_str_160: .byte 0x52,0x20,0x53,0x65,0x61,0x72,0x63,0x68,0x20,0x7C,0x20,0x4E,0x20,0x4E,0x65,0x78,0x74,0x20,0x7C,0x20,0x50,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x7C,0x20,0x46,0x20,0x46,0x69,0x72,0x73,0x74,0x20,0x7C,0x20,0x54,0x20,0x48,0x69,0x73,0x74,0x6F,0x72,0x79,0x20,0x7C,0x20,0x4F,0x20,0x4F,0x72,0x64,0x65,0x72,0x0A,0x00
cepl_resourceselect_str_161: .byte 0x49,0x20,0x49,0x6E,0x66,0x6F,0x20,0x7C,0x20,0x51,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x20,0x7C,0x20,0x5A,0x20,0x45,0x6D,0x70,0x74,0x79,0x0A,0x00
cepl_resourceselect_str_162: .byte 0x49,0x44,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x28,0x73,0x68,0x6F,0x77,0x6E,0x20,0x49,0x44,0x20,0x6F,0x72,0x20,0x63,0x6F,0x6D,0x6D,0x61,0x6E,0x64,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_163: .byte 0x4C,0x61,0x73,0x74,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_164: .byte 0x49,0x6E,0x66,0x6F,0x20,0x49,0x44,0x20,0x28,0x73,0x68,0x6F,0x77,0x6E,0x20,0x49,0x44,0x29,0x3A,0x0A,0x00
cepl_resourceselect_str_165: .byte 0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x6E,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x65,0x72,0x20,0x65,0x6C,0x69,0x67,0x69,0x62,0x6C,0x65,0x3B,0x20,0x73,0x74,0x61,0x72,0x74,0x20,0x61,0x20,0x6E,0x65,0x77,0x20,0x73,0x65,0x61,0x72,0x63,0x68,0x2E,0x0A,0x00
cepl_resourceselect_str_166: .byte 0x49,0x44,0x20,0x6E,0x6F,0x74,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x2E,0x0A,0x00
cepl_resourceselect_str_167: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x6E,0x20,0x49,0x44,0x20,0x73,0x68,0x6F,0x77,0x6E,0x20,0x6F,0x6E,0x20,0x74,0x68,0x69,0x73,0x20,0x70,0x61,0x67,0x65,0x20,0x6F,0x72,0x20,0x61,0x20,0x6D,0x65,0x6E,0x75,0x20,0x63,0x6F,0x6D,0x6D,0x61,0x6E,0x64,0x2E,0x0A,0x00
cepl_resourceselect_str_168: .byte 0x55,0x73,0x65,0x20,0x52,0x20,0x2B,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x74,0x6F,0x20,0x65,0x6E,0x74,0x65,0x72,0x20,0x61,0x20,0x6E,0x65,0x77,0x20,0x71,0x75,0x65,0x72,0x79,0x2E,0x0A,0x00
cepl_resourceselect_str_169: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x20,0x76,0x61,0x6C,0x69,0x64,0x20,0x6E,0x6F,0x6E,0x7A,0x65,0x72,0x6F,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x2E,0x0A,0x00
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
