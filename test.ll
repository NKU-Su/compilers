; 文件名：example.ll
; 目标架构：RISC-V 或 ARM
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [12 x i8] c"Sum is: %d\0A\00", align 1

; 声明外部函数 printf
declare i32 @printf(i8*, ...)

; 主函数
define i32 @main() {
entry:
    ; 定义局部变量 n 和 result
    %n = alloca i32, align 4
    %result = alloca i32, align 4

    ; 初始化 n = 10
    store i32 10, i32* %n, align 4

    ; 调用 sum 函数，计算 1 + 2 + ... + n
    %n_val = load i32, i32* %n, align 4
    %sum_result = call i32 @sum(i32 %n_val)
    store i32 %sum_result, i32* %result, align 4

    ; 打印结果
    %result_val = load i32, i32* %result, align 4
    %printf_str = getelementptr inbounds [12 x i8], [12 x i8]* @.str, i32 0, i32 0
    call i32 (i8*, ...) @printf(i8* %printf_str, i32 %result_val)

    ; 返回 0
    ret i32 0
}

; 定义 sum 函数：计算 1 + 2 + ... + n
define i32 @sum(i32 %n) {
entry:
    ; 定义局部变量 sum 和 i
    %sum = alloca i32, align 4
    %i = alloca i32, align 4

    ; 初始化 sum = 0 和 i = 1
    store i32 0, i32* %sum, align 4
    store i32 1, i32* %i, align 4

    ; 循环开始
    br label %loop

loop:                                             ; 循环头
    %i_val = load i32, i32* %i, align 4
    %n_cmp = icmp sle i32 %i_val, %n             ; 判断 i <= n
    br i1 %n_cmp, label %body, label %end        ; 如果条件成立，跳转到循环体，否则跳转到结束

body:                                             ; 循环体
    %sum_val = load i32, i32* %sum, align 4
    %new_sum = add i32 %sum_val, %i_val          ; sum = sum + i
    store i32 %new_sum, i32* %sum, align 4

    %new_i = add i32 %i_val, 1                   ; i = i + 1
    store i32 %new_i, i32* %i, align 4
    br label %loop                               ; 跳转回循环头

end:                                              ; 循环结束
    %final_sum = load i32, i32* %sum, align 4    ; 加载最终结果
    ret i32 %final_sum                           ; 返回 sum
}