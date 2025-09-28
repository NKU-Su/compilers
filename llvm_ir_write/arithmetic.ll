; 文件名: arithmetic.ll
; 功能: 演示各种数值运算

target triple = "x86_64-unknown-linux-gnu"

@.add_str = private unnamed_addr constant [11 x i8] c"a + b = %d\0A\00", align 1
@.sub_str = private unnamed_addr constant [11 x i8] c"a - b = %d\0A\00", align 1
@.mul_str = private unnamed_addr constant [11 x i8] c"a * b = %d\0A\00", align 1
@.div_str = private unnamed_addr constant [11 x i8] c"a / b = %d\0A\00", align 1

declare i32 @printf(i8*, ...)

define i32 @main() {
entry:
    ; 定义变量 a 和 b
    %a = alloca i32, align 4
    %b = alloca i32, align 4

    ; 初始化 a = 20, b = 5
    store i32 20, i32* %a, align 4
    store i32 5, i32* %b, align 4

    ; 加载 a 和 b 的值
    %a_val = load i32, i32* %a, align 4
    %b_val = load i32, i32* %b, align 4

    ; --- 加法 ---
    %add_res = add nsw i32 %a_val, %b_val
    %add_fmt = getelementptr inbounds [11 x i8], [11 x i8]* @.add_str, i32 0, i32 0
    call i32 (i8*, ...) @printf(i8* %add_fmt, i32 %add_res)

    ; --- 减法 ---
    %sub_res = sub nsw i32 %a_val, %b_val
    %sub_fmt = getelementptr inbounds [11 x i8], [11 x i8]* @.sub_str, i32 0, i32 0
    call i32 (i8*, ...) @printf(i8* %sub_fmt, i32 %sub_res)

    ; --- 乘法 ---
    %mul_res = mul nsw i32 %a_val, %b_val
    %mul_fmt = getelementptr inbounds [11 x i8], [11 x i8]* @.mul_str, i32 0, i32 0
    call i32 (i8*, ...) @printf(i8* %mul_fmt, i32 %mul_res)

    ; --- 有符号除法 ---
    %div_res = sdiv i32 %a_val, %b_val
    %div_fmt = getelementptr inbounds [11 x i8], [11 x i8]* @.div_str, i32 0, i32 0
    call i32 (i8*, ...) @printf(i8* %div_fmt, i32 %div_res)

    ret i32 0
}
