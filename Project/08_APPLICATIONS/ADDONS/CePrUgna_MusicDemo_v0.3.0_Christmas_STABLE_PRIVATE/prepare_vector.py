import json,pathlib
R=pathlib.Path(__file__).parent
# Original mathematical line construction: complementary distances on perpendicular rays.
# No imported graphical assets or historic animation code.
scene={'width':640,'height':480,'background':[4,12,25],'period_ms':240,'divisions':16,'center':[32768,32768],'step_x':936,'step_y':1560,'pulse_step_x':6,'pulse_step_y':10,'pulse_half_frames':12,'build_lines':15,'build_rule':'centered_scale_and_symmetric_pairs','light_wave_frames':32,'light_wave_half_speed':2,'light_wave_width':3}
(R/'vector_scene.json').write_text(json.dumps(scene,indent=2)+'\n')
src=(R/'module/MUSICDEMO_RC14_BASE.cepr').read_text()
src=src.replace('VAR PROGRESS_X U16 0','\n'.join('VAR '+v+' U16 0' for v in ['GLOW','WPH','DIST','W','WTMP','GR','GG','GB','VX','VY','VOP','STEPX','STEPY','IX','NLINE','AX','AY','LEFTX','RIGHTX','UPY','DOWNY','IEND']))
src=src.replace('TIMER ARM ST 2 1 133 133','TIMER ARM ST 2 1 240 240')
src=src.replace('MUSICDEMO 0.3.0 BACH RC12 - SOLEMN 62 BPM','MUSICDEMO 0.3.0 CHRISTMAS VECTOR RC8 - STAR OF BETHLEHEM - 62 BPM')
start=src.index('DEFINE VECTOR_INIT'); end=src.index('DEFINE HANDLE_TIMER',start)
code='''DEFINE VECTOR_INIT
    STORE VTX 0 4
    STORE VTX 1 12
    STORE VTX 2 25
    EVENT PUBLISH 5 3 VTX 3 ST
    CALL CHECK_ST
    RETURN
END

DEFINE VECTOR_POINT
    IF EQ ACTIVE 0
        RETURN
    END
    SET P VTX
    STORE P 0 VX
    STORE P 2 VY
    EVENT PUBLISH 5 VOP VTX 4 ST
    CALL CHECK_ST
    RETURN
END

DEFINE VECTOR_COLOR
    STORE VTX 0 GR TRUNCATE
    STORE VTX 1 GG TRUNCATE
    STORE VTX 2 GB TRUNCATE
    EVENT PUBLISH 5 4 VTX 3 ST
    CALL CHECK_ST
    RETURN
END

DEFINE DRAW_FRAME
    IF EQ ACTIVE 0
        RETURN
    END
    ; 24-frame triangle, active until the module exits.
    SET GLOW GRAPH_FRAMES
    MOD GLOW 24
    IF LT 12 GLOW
        SET GR 24
        SUB GR GLOW
        SET GLOW GR
    END
    SET STEPX GLOW
    MUL STEPX 6
    ADD STEPX 936
    SET STEPY GLOW
    MUL STEPY 10
    ADD STEPY 1560
    SET NLINE GRAPH_FRAMES
    ADD NLINE 1
    IF LT 15 NLINE
        SET NLINE 15
    END
    EVENT PUBLISH 5 11 VTX 0 ST
    CALL CHECK_ST
    ; Complementary distances x=i*step_x, y=(16-i)*step_y.
    SET WPH GRAPH_FRAMES
    MOD WPH 32
    DIV WPH 2
    ; Common scale for the axes and all strands during the initial build.
    MUL STEPX NLINE
    DIV STEPX 15
    MUL STEPY NLINE
    DIV STEPY 15
    SET IX NLINE
    SUB IX 1
    DIV IX 2
    SET IEND 8
    ADD IEND IX
    SET WTMP 8
    SUB WTMP IX
    SET IX WTMP
    WHILE LE IX IEND
        ; Light front travels from middle strands towards both tips.
        SET DIST IX
        IF LT IX 8
            SET DIST 8
            SUB DIST IX
        ELSE
            SUB DIST 8
        END
        SET W DIST
        IF LT DIST WPH
            SET W WPH
            SUB W DIST
        ELSE
            SUB W WPH
        END
        IF LT W 3
            SET WTMP 3
            SUB WTMP W
            SET W WTMP
        ELSE
            SET W 0
        END
        SET GR GLOW
        MUL GR 4
        ADD GR 145
        SET GG GLOW
        MUL GG 3
        ADD GG 112
        SET GB GLOW
        MUL GB 2
        ADD GB 72
        IF LT 5 IX
            IF LT IX 11
                ADD GR 20
                ADD GG 20
                ADD GB 20
            END
        END
        SET WTMP W
        MUL WTMP 10
        ADD GR WTMP
        SET WTMP W
        MUL WTMP 16
        ADD GG WTMP
        SET WTMP W
        MUL WTMP 22
        ADD GB WTMP
        CALL VECTOR_COLOR
        SET AX IX
        MUL AX STEPX
        SET AY 16
        SUB AY IX
        MUL AY STEPY
        SET LEFTX 32768
        SUB LEFTX AX
        SET RIGHTX 32768
        ADD RIGHTX AX
        SET UPY 32768
        SUB UPY AY
        SET DOWNY 32768
        ADD DOWNY AY
'''
for x,y in [('RIGHTX','UPY'),('LEFTX','UPY'),('LEFTX','DOWNY'),('RIGHTX','DOWNY')]:
 code+=f'''        SET VX {x}
        SET VY 32768
        SET VOP 5
        CALL VECTOR_POINT
        SET VX 32768
        SET VY {y}
        SET VOP 6
        CALL VECTOR_POINT
'''
code+='''        ADD IX 1
    END
    ; Four centre-out rays during growth; exact RC7 axes after growth.
    SET GR 120
    SET GG 117
    SET GB 100
    CALL VECTOR_COLOR
    SET AX STEPX
    MUL AX 16
    SET AY STEPY
    MUL AY 16
    IF LT NLINE 15
        SET VX 32768
        SET VY 32768
        SET VOP 5
        CALL VECTOR_POINT
        SUB VX AX
        SET VOP 6
        CALL VECTOR_POINT
        SET VX 32768
        SET VY 32768
        SET VOP 5
        CALL VECTOR_POINT
        ADD VX AX
        SET VOP 6
        CALL VECTOR_POINT
        SET VX 32768
        SET VY 32768
        SET VOP 5
        CALL VECTOR_POINT
        SUB VY AY
        SET VOP 6
        CALL VECTOR_POINT
        SET VX 32768
        SET VY 32768
        SET VOP 5
        CALL VECTOR_POINT
        ADD VY AY
        SET VOP 6
        CALL VECTOR_POINT
    ELSE
        SET VX 32768
        SUB VX AX
        SET VY 32768
        SET VOP 5
        CALL VECTOR_POINT
        SET VX 32768
        ADD VX AX
        SET VOP 6
        CALL VECTOR_POINT
        SET VX 32768
        SET VY 32768
        SUB VY AY
        SET VOP 5
        CALL VECTOR_POINT
        SET VY 32768
        ADD VY AY
        SET VOP 6
        CALL VECTOR_POINT
    END
    EVENT PUBLISH 5 12 VTX 0 ST
    CALL CHECK_ST
    ADD GRAPH_FRAMES 1
    RETURN
END

'''
src=src[:start]+code+src[end:]
(R/'module/MUSICDEMO.cepr').write_text(src)

# RC9: aspect correction, applied after reproducible RC8 generation.
from pathlib import Path
p=R/'module/MUSICDEMO.cepr'; s=p.read_text()
s=s.replace('VAR STEPX U16 0','''VAR ASPECT_X U16 0
VAR ASPECT_Y U16 0
VAR CAP_ITEMS U16 0
VAR CAP_FLAGS U16 0
VAR ASPECT_W U32 0
VAR ASPECT_H U32 0
VAR SCALE_NUM U32 0
VAR SCALE_DEN U32 0
VAR SCALE_REM U32 0
VAR SCALE_IN U16 0
VAR SCALE_OUT U16 0
VAR SCALE_BIT U16 0
VAR STEPX U16 0''')
s=s.replace('        CALL SEND_SYNC\n        RETURN\n    END\n    IF EQ PHASE 9','''        CALL SEND_VECTOR_CAP
        RETURN
    END
    IF EQ PHASE 9''')
assert s.count('CALL SEND_VECTOR_CAP')==1
s=s.replace('DEFINE HANDLE_DISPLAY','''DEFINE SEND_VECTOR_CAP
    ; Query before the audio clock is anchored: no note deadline affected.
    SET PHASE 11
    EVENT PUBLISH 5 9 VTX 0 ST
    CALL CHECK_ST
    IF EQ ACTIVE 1
        CALL ARM_WATCHDOG
    END
    RETURN
END

DEFINE HANDLE_VECTOR_CAP
    IF NE PHASE 11
        RETURN
    END
    IF NE LENGTH 8
        SET ERROR 378
        SET ACTIVE 0
        RETURN
    END
    SET P RX
    LOAD CAP_ITEMS P 0
    LOAD ASPECT_X P 2
    LOAD ASPECT_Y P 4
    LOAD CAP_FLAGS P 6
    IF EQ ASPECT_X 0
        SET ERROR 378
        SET ACTIVE 0
        RETURN
    END
    IF EQ ASPECT_Y 0
        SET ERROR 378
        SET ACTIVE 0
        RETURN
    END
    IF LT CAP_ITEMS 140
        SET ERROR 378
        SET ACTIVE 0
        RETURN
    END
    CALL CANCEL_WATCHDOG
    IF EQ ACTIVE 0
        RETURN
    END
    ; Compare physical aspect to the original 4:3 viewport.
    ; U32 avoids overflow even for maximum u16 aspect components.
    SET ASPECT_W 0
    ADD ASPECT_W ASPECT_X
    ADD ASPECT_W ASPECT_X
    ADD ASPECT_W ASPECT_X
    SET ASPECT_H 0
    ADD ASPECT_H ASPECT_Y
    ADD ASPECT_H ASPECT_Y
    ADD ASPECT_H ASPECT_Y
    ADD ASPECT_H ASPECT_Y
    CONSOLE WRITE "VECTOR ASPECT "
    CONSOLE PRINT ASPECT_X 10
    CONSOLE WRITE ":"
    CONSOLE PRINT ASPECT_Y 10
    CONSOLE NL
    CALL SEND_SYNC
    RETURN
END

DEFINE SCALE_STEP
    ; floor(SCALE_IN * SCALE_NUM / SCALE_DEN), 0 < NUM <= DEN.
    ; Binary long multiplication/division, no truncated u16 products.
    ; Input <= 1680: process 11 bits; remainder < DEN at each iteration.
    SET SCALE_REM 0
    SET SCALE_OUT 0
    SET SCALE_BIT 1024
    WHILE NE SCALE_BIT 0
        ADD SCALE_OUT SCALE_OUT
        ADD SCALE_REM SCALE_REM
        IF LE SCALE_BIT SCALE_IN
            SUB SCALE_IN SCALE_BIT
            ADD SCALE_REM SCALE_NUM
        END
        WHILE LE SCALE_DEN SCALE_REM
            SUB SCALE_REM SCALE_DEN
            ADD SCALE_OUT 1
        END
        DIV SCALE_BIT 2
    END
    RETURN
END

DEFINE HANDLE_DISPLAY''')
s=s.replace('    ADD STEPY 1560\n    SET NLINE','''    ADD STEPY 1560
    ; Fit a 4:3 design into the reported aspect, preserving physical shape.
    ; Wider displays shrink X; narrower displays shrink Y. 4:3 unchanged.
    IF LT ASPECT_H ASPECT_W
        SET SCALE_NUM ASPECT_H
        SET SCALE_DEN ASPECT_W
        SET SCALE_IN STEPX
        CALL SCALE_STEP
        SET STEPX SCALE_OUT
    END
    IF LT ASPECT_W ASPECT_H
        SET SCALE_NUM ASPECT_W
        SET SCALE_DEN ASPECT_H
        SET SCALE_IN STEPY
        CALL SCALE_STEP
        SET STEPY SCALE_OUT
    END
    SET NLINE''')
s=s.replace('            IF EQ EP 9\n','''            IF EQ EP 5
                IF EQ OP 10
                    CALL HANDLE_VECTOR_CAP
                END
            END
            IF EQ EP 9
''')
s=s.replace('CHRISTMAS VECTOR RC8','CHRISTMAS VECTOR RC9').replace('0.3.0 RC8 - Bach','0.3.0 RC9 - Bach')
p.write_text(s)

scene["aspect_policy"]="fit_reference_4_3_using_capabilities"
(R/"vector_scene.json").write_text(json.dumps(scene,indent=2)+"\n")
