; 文件名: if_else.ll
; 功能: 比较两个变量 a 和 b 的大小，根据结果给 result 赋不同的值，并打印。

target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [13 x i8] c"result = %d\0A\00", align 1

declare i32 @printf(i8*, ...)

define i32 @main() {
entry:
    ; 定义变量
    %a = alloca i32, align 4
    %b = alloca i32, align 4
    %result = alloca i32, align 4

    ; 初始化 a = 10, b = 20
    store i32 10, i32* %a, align 4
    store i32 20, i32* %b, align 4

    ; 加载 a 和 b 的值进行比较
    %a_val = load i32, i32* %a, align 4
    %b_val = load i32, i32* %b, align 4
    %cmp = icmp slt i32 %a_val, %b_val  ; if (a < b)

    ; 根据比较结果进行分支跳转
    br i1 %cmp, label %if_true, label %if_false

if_true:
    ; a < b 为真，result = 1
    store i32 1, i32* %result, align 4
    br label %if_end

if_false:
    ; a < b 为假，result = 0
    store i32 0, i32* %result, align 4
    br label %if_end

if_end:
    ; 加载 result 的值用于打印
    %result_val = load i32, i32* %result, align 4

    ; 获取格式化字符串的地址
    %format_str = getelementptr inbounds [13 x i8], [13 x i8]* @.str, i32 0, i32 0

    ; 调用 printf 打印结果
    call i32 (i8*, ...) @printf(i8* %format_str, i32 %result_val)

    ret i32 0
}
