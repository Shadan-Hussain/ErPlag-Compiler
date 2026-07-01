segment .text
global main
extern printf
extern scanf
extern exit


main:
push rbp
mov rbp, rsp
sub rsp, 48
mov rax, 5
push rax
pop rbx
mov rax, rbp
sub rax, 8
sub rax, 24
mov [rax], rbx
mov rax, 9
push rax
pop rbx
mov rax, rbp
sub rax, 8
sub rax, 32
mov [rax], rbx

push rax
push rbx
push rcx
push rdx

mov rdi, ip_int

push rax
push rbx
push rcx
push rdx

call printf

pop rdx
pop rcx
pop rbx
pop rax

mov rax, rbp
sub rax, 0
sub rax, 8
lea rsi, [rax]
mov rdi, f_ip_int
call scanf

pop rdx
pop rcx
pop rbx
pop rax


push rax
push rbx
push rcx
push rdx

mov rdi, ip_int

push rax
push rbx
push rcx
push rdx

call printf

pop rdx
pop rcx
pop rbx
pop rax

mov rax, rbp
sub rax, 8
sub rax, 8
lea rsi, [rax]
mov rdi, f_ip_int
call scanf

pop rdx
pop rcx
pop rbx
pop rax

mov rax, rbp
sub rax, 0
sub rax, 8
mov rax, [rax]
push rax
mov rax, rbp
sub rax, 8
sub rax, 8
mov rax, [rax]
push rax
mov rax, rbp
sub rax, 32
sub rax, 8
mov rax, [rax]
push rax
pop rbx
pop rax
imul rax, rbx
push rax
mov rax, rbp
sub rax, 24
sub rax, 8
mov rax, [rax]
push rax
mov rax, rbp
sub rax, 32
sub rax, 8
mov rax, [rax]
push rax
pop rbx
pop rax
sub rax, rbx
push rax
mov rax, rbp
sub rax, 8
sub rax, 8
mov rax, [rax]
push rax
pop rbx
pop rax
imul rax, rbx
push rax
mov rax, rbp
sub rax, 24
sub rax, 8
mov rax, [rax]
push rax
mov rax, 2
push rax
pop rbx
pop rax
imul rax, rbx
push rax
mov rax, rbp
sub rax, 32
sub rax, 8
mov rax, [rax]
push rax
mov rax, rbp
sub rax, 0
sub rax, 8
mov rax, [rax]
push rax
pop rbx
pop rax
imul rax, rbx
push rax
pop rbx
pop rax
sub rax, rbx
push rax
pop rbx
pop rax
add rax, rbx
push rax
pop rbx
pop rax
add rax, rbx
push rax
pop rbx
pop rax
add rax, rbx
push rax
pop rbx
mov rax, rbp
sub rax, 8
sub rax, 16
mov [rax], rbx
mov rdi, op_int
mov rax, rbp
sub rax, 16
sub rax, 8
mov rsi, [rax]

push rax
push rbx
push rcx
push rdx

call printf

pop rdx
pop rcx
pop rbx
pop rax

mov rax, 0
mov rbx, 0
mov rcx, 0
mov rdx, 0
mov rsp, rbp
pop rbp
ret
err_index_out_of_bounds:
mov rdi, err_index_out_of_bounds_msg

push rax
push rbx
push rcx
push rdx

call printf

pop rdx
pop rcx
pop rbx
pop rax

mov rdi, 1
call exit


segment .data
op_int: db "OUTPUT: %d", 10, 0
op_int_arr: db "OUTPUT: ", 0
oup_int: db "%d ", 0
op_false: db "OUTPUT: FALSE", 10, 0
op_true: db "OUTPUT: TRUE", 10, 0
f_in_arr_bool: db "%d", 0
f_in_arr_real: db "%lld", 0
f_in_arr_int: db "%d", 0
ip_arrint1: db "Input: Enter %d array elements",0
ip_arrint2: db "of integer type for range %d",0
ip_arrint3: db "to %d",0
ip_arrbool1: db "Input: Enter %d array elements",0
ip_arrbool2: db "of boolean type for range %d",0
ip_arrbool3: db "to %d",0
ip_arrreal1: db "Input: Enter %d array elements",0
ip_arrreal2: db "of real type for range %d",0
ip_arrreal3: db "to %d",0
f_ip_int: db "%d",0
f_ip_real: db "%lld",0
f_ip_bool: db "%d",0
ip_int: db "INPUT: Enter an integer value ",0
ip_real: db "INPUT: Enter an real value ",0
ip_bool: db "INPUT: Enter an boolean value ",0
err_index_out_of_bounds_msg: db "Array Index Out of Bound Error!",10,0
