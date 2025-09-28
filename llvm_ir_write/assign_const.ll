; 文件名: assign_const.ll
; 功能: 将常量 100 赋值给变量 a，并打印 a 的值。

target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [8 x i8] c"a = %d\0A\00", align 1

declare i32 @printf(i8*, ...)

define i32 @main() {
entry:
    ; 为变量 a 分配内存
    %a = alloca i32, align 4

    ; 将常量 100 存储到 a
    store i32 100, i32* %a, align 4

    ; 加载 a 的值用于打印
    %a_val = load i32, i32* %a, align 4

    ; 获取格式化字符串的地址
    %format_str = getelementptr inbounds [8 x i8], [8 x i8]* @.str, i32 0, i32 0

    ; 调用 printf 打印结果
    call i32 (i8*, ...) @printf(i8* %format_str, i32 %a_val)

    ret i32 0
}
