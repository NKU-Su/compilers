; 文件名: assign_var.ll
; 功能: 将变量 a 的值赋给变量 b，并打印 b 的值。

target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [8 x i8] c"b = %d\0A\00", align 1

declare i32 @printf(i8*, ...)

define i32 @main() {
entry:
    ; 定义变量 a 和 b
    %a = alloca i32, align 4
    %b = alloca i32, align 4

    ; 初始化 a = 100
    store i32 100, i32* %a, align 4

    ; 加载 a 的值
    %a_val = load i32, i32* %a, align 4

    ; 将 a 的值赋给 b
    store i32 %a_val, i32* %b, align 4

    ; 加载 b 的值用于打印
    %b_val = load i32, i32* %b, align 4

    ; 获取格式化字符串地址
    %format_str = getelementptr inbounds [8 x i8], [8 x i8]* @.str, i32 0, i32 0

    ; 调用 printf 打印 b 的值
    call i32 (i8*, ...) @printf(i8* %format_str, i32 %b_val)

    ret i32 0
}
