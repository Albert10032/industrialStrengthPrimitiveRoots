This is implementation of algorithm 1 from the paper *"Efficient polynomial time algorithms computing industrial-strength primitive roots" Jacques Dubrois and Jean-Guillaume Dumas, 17 Oct 2018, (https://arxiv.org/pdf/cs/0409029)"*.

### Usage

Run 
```
load "industrialStrengthPrimitiveRoots.m";
```
in an active magma session to attach this program.

Running the `compareMagmaAndThis` function will itterate through 5 to 45 bit primes and check the average running time. Note that this is a bit slow.

### Comments
The discussion of Dubrois and Dumas' paper concedes that their results for magma (among others) are not as representative since in their implementation they did not perform a partial factorisation. This then is my own implementation of the described algorithm in magma.

In the version on my machine (V2.19-8 STUDENT) there is no recordable running time in magma in the 5 to 45 bit prime range that the comparison function checks in, and I am unable to go higher than this given the fact that I'm on the STUDENT version. 
Nonetheless, this shows the levels of optimisation taken in the magma implementation that this algorithm doesn't have, for example the checks for if $p \equiv 5\mod 8 \Longrightarrow 2$ is a primitive root $\mod p$. 