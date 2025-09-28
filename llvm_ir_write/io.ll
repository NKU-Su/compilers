; 文件名: io.ll
; 功能: 从标准输入读取一个整数，并将其打印到标准输出。

target triple = "x86_64-unknown-linux-gnu"

; 声明 SysY 运行库中的输入输出函数
declare i32 @getint()
declare void @putint(i32)

define i32 @main() {
entry:
    ; 调用 getint 读取一个整数
    %input_val = call i32 @getint()

    ; 调用 putint 打印读取到的整数
    call void @putint(i32 %input_val)

    ret i32 0
}
