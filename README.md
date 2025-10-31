# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

###  Why can we not just use structural Verilog to implement latches?
Structural verilog does not allow for sequential logic where you plug in the output of one gate into the input and take that output and input it into the original gate (as seen in the latches).

### What is the meaning of always @(*) in a sensitivity block?
The * means it selects all inputs automatically. If we have 3 inputs (A, B, C), using always @(*) would be the same as always @(A, B, C).

### What importance is memory to digital circuits?
Memory allows you to store memory which is a crucial part of computing and implementation of logic. The memory we used was RAM which is very fast (but also volatile) since it uses circuits.
