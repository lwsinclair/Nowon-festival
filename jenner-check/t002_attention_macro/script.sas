/* 노원구.sas 의 %attention 매크로 호출 예시
   공릉1동(r53=1) 참석자 데이터로 매크로 테스트 */

/* 샘플 참석자 데이터 생성 */
data lib.attgong1;
    input r6 r7 r8 r9 r10 r11 r12 r13 r14 r15 r16 r17 r18 r19
          r23 r24 r25 r26 r27 r28 r29 r30 r31 r32 r33 r34 r35 r36 r53;
    datalines;
3 4 3 2 4 2 3 5 6 4 3 7 1 2 4 3 2 1 3 4 2 3 5 6 4 3 7 2 1
4 3 2 3 5 3 2 4 5 3 4 6 2 1 3 4 3 2 4 5 3 4 6 2 1 2 4 3 1
2 5 4 3 2 1 4 3 4 5 2 5 3 2 2 5 4 3 3 5 2 3 2 5 3 2 3 5 1
5 4 5 4 3 2 1 6 3 2 3 4 4 3 5 6 5 4 4 6 3 4 3 6 4 3 4 6 1
3 2 3 5 4 1 3 2 5 4 1 3 5 4 6 5 4 3 5 5 4 5 4 5 5 4 5 5 1
4 3 4 2 5 3 2 3 4 5 2 4 6 1 4 4 3 2 6 4 3 6 5 4 6 5 6 4 1
2 4 2 4 3 2 4 1 6 3 4 2 4 2 3 3 2 1 7 3 2 7 6 3 7 6 7 3 1
3 5 3 3 4 1 5 2 3 4 5 1 5 3 2 2 1 4 8 2 1 8 7 2 8 7 8 2 1
4 2 4 4 5 2 1 3 4 5 1 2 6 4 1 1 4 5 9 1 4 9 8 1 9 8 9 1 1
5 3 5 5 2 3 2 4 5 1 2 3 3 5 4 4 3 6 10 4 3 10 9 4 10 9 10 4 1
;
run;

/* %attention 매크로 정의 (노원구.sas 에서 인용) */
%macro attention(lib, name);
proc freq data=&lib..att&name;
tables r53;
run;

proc means data=&lib..att&name n mean std min max;
var r6-r10;
run;

proc means data=&lib..att&name n mean std;
var r13;
where r13>0;
run;

proc means data=&lib..att&name n mean std;
var r30;
where r30>0;
run;
%mend attention;

/* 공릉1동 데이터에 매크로 호출 */
%attention(lib, gong1)
