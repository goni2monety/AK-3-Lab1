.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global reset_handler

/* Таблиця векторів: SP та reset */
.type vtable, %object
vtable:
  .word __stack_start // Початок стека
  .word __hard_reset__+1 // Reset-обробник у Thumb
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // Завантажити адресу стека
  mov sp, r0 // Ініціалізувати SP
  b __hard_reset__ // Нескінченний цикл
