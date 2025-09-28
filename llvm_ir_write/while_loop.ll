; 文件名: while_loop.ll
; 功能: 使用 while 循环计算 1 到 5 的累加和。

target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [12 x i8] c"Sum is: %d\0A\00", align 1

declare i32 @printf(i8*, ...)

define i32 @main() {
entry:
    ; 定义变量
    %sum = alloca i32, align 4
    %i = alloca i32, align 4

    ; 初始化 sum = 0, i = 1
    store i32 0, i32* %sum, align 4
    store i32 1, i32* %i, align 4

    ; 跳转到循环条件判断
    br label %loop_cond

loop_cond:
    ; 加载 i 的值
    %i_val = load i32, i32* %i, align 4
    %cmp = icmp sle i32 %i_val, 5  ; while (i <= 5)

    ; 根据条件跳转
    br i1 %cmp, label %loop_body, label %loop_end

loop_body:
    ; 加载 sum 和 i 的值
    %sum_val = load i32, i32* %sum, align 4
    %i_val_body = load i32, i32* %i, align 4

    ; sum = sum + i
    %new_sum = add i32 %sum_val, %i_val_body
    store i32 %new_sum, i32* %sum, align 4

    ; i = i + 1
    %new_i = add i32 %i_val_body, 1
    store i32 %new_i, i32* %i, align 4

    ; 返回循环条件判断
    br label %loop_cond

loop_end:
    ; 加载最终的 sum 值
    %final_sum = load i32, i32* %sum, align 4

    ; 获取格式化字符串地址
    %format_str = getelementptr inbounds [12 x i8], [12 x i8]* @.str, i32 0, i32 0

    ; 调用 printf 打印结果
    call i32 (i8*, ...) @printf(i8* %format_str, i32 %final_sum)

    ret i32 0
}
