# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Summary 
In this lab we created two separate circuits, a ripple counter and a modulo n divider. The ripple
counter took the clock and halved it's frequency, since the clock was bound to a button and not a
time clock, the frequency halving appeared to be counting. The modulo n divider takes an input 
of clock and reset to count from zero to 5 to then reset to zero on six. When this does reset 
it toggles an input into another d latch which outputs into led 6. The board displays an led count
to 5 and then resets, as said before this toggles an led to signal a reset. The ripple counter
displayed the outputs of each T flip flop as a ring-counter.

## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
The modulo counter divides clocks by 2 * Count because it has to do with our definition of 
a hertz, which states that a single Hz is a transition from high to low and back up to high.
This means we need to cycle through our count twice in order to reach one hertz, or one full
period. This means that when we want to implement our counter, we need to divide by 2 * count
to figure out when we should loop back to 0.

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
This is because the initial state of the flip flop is unknown, starting it with all 1s 
allows for a reset to trigger to provide a proper start on the bit rotations. After the 
reset is triggered, it becomes 0001. This bit then rotates through as a ring counter does
(ie. 0010, 0100, 1000, 0001...).

### 3 - What width of ring counter would you use to get to an output of ~1KHz?
Ring counter width = N, 100 MHz = 100,000,000 cycles

2N = clk/output = 100,000,000/1,000 = 100,000/2 = 50,000 bits
