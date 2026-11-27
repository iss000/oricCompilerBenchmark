              .importzp _sp0, _sp1, _fp0, _fp1
              .importzp _r0, _r1, _r2, _r3, _r4, _r5, _r6, _r7
              .importzp _s0, _s1, _s2, _s3, _s4, _s5, _s6, _s7
              .importzp _e0, _e1, _e2, _e3, _e4, _e5, _e6, _e7
              .importzp _e8, _e9, _e10, _e11, _e12, _e13, _e14, _e15
              .importzp _tmp0, _tmp1
              .importzp _m65x_fpe0_mant, _m65x_fpe0_exp, _m65x_fpe0_sign
              .importzp _m65x_fpe1_mant, _m65x_fpe1_exp, _m65x_fpe1_sign
              .export __ashrdi3
__ashrdi3:
              ldy   #0
              lda   (_sp0),y
              tax
              beq   done
              lda   _r7
loop:
              cmp   #$80
              ror   a
              ror   _r6
              ror   _r5
              ror   _r4
              ror   _r3
              ror   _r2
              ror   _r1
              ror   _r0
              dex
              bne   loop
              sta   _r7
done:
              rts
