; 文件名: fib_recursive.ll
; 功能: 使用递归函数计算斐波那契数列。

target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [14 x i8] c"fib(10) = %d\0A\00", align 1

declare i32 @printf(i8*, ...)

; 斐波那契递归函数
define i32 @fib(i32 %n) {
entry:
    ; if (n <= 1) return n;
    %cmp = icmp sle i32 %n, 1
    br i1 %cmp, label %base_case, label %recursive_case

base_case:
    ret i32 %n

recursive_case:
    ; 计算 fib(n-1)
    %n_minus_1 = sub i32 %n, 1
    %fib1 = call i32 @fib(i32 %n_minus_1)

    ; 计算 fib(n-2)
    %n_minus_2 = sub i32 %n, 2
    %fib2 = call i32 @fib(i32 %n_minus_2)

    ; 返回 fib(n-1) + fib(n-2)
    %result = add i32 %fib1, %fib2
    ret i32 %result
}

; 主函数
define i32 @main() {
entry:
    ; 调用 fib(10)
    %result = call i32 @fib(i32 10)

    ; 获取格式化字符串地址
    %format_str = getelementptr inbounds [14 x i8], [14 x i8]* @.str, i32 0, i32 0

    ; 调用 printf 打印结果
    call i32 (i8*, ...) @printf(i8* %format_str, i32 %result)

    ret i32 0
}
