/*
    See "Efficient polynomial time algorithms computing industrial-strength primitive roots" Jacques Dubrois and Jean-Guillaume Dumas, 17 Oct 2018, (https://arxiv.org/pdf/cs/0409029)" for the original source
    My (probably terrible) implementations of Algorithm 1 and 2 from the above paper.
*/

load "partialFactorisation.m";

algorithm1 := function(P, epsilon)
    F, Q, B := setupFunction(P,epsilon);
    
    // print F, Q, B;

    a:=1;

    for i in [1..#F] do
        contVal := true;
        while contVal ne false do
            testA := Random(0, P - 1);
            checkPower := Floor((P - 1) / F[i][1]);
            if Modexp(testA, checkPower, P) ne 1 then 
                contPower := Floor((P - 1) / (F[i][1] ^ F[i][2]));
                a := a * Modexp(testA, contPower, P);
                // print a;
                contVal := false;
            else
                //print i;
                continue;
            end if;
        end while;
    end for;

    if Q eq [] then
        PR := a mod P;
        return PR, 1;
    else
        QVal := Q[1];
        updatedEpsilon := updateEpsilon(QVal, B);
        contVal := true;
        i := 0;
        while contVal ne false do

            testB := Random(0,P-1);
            if Modexp(testB, (P-1)/QVal, P) ne 1 then
                g := (a * Modexp(testB,(P-1)/QVal, P)) mod P;
                return g, updatedEpsilon;
                contVal := false;
            else
                print i;
                continue;
            end if;

            i := i + 1;
        end while;
    end if;
end function;


demoAlg1 := procedure()
    failProb := 10.0^(-32);
    P := RandomPrime(32);
    print P, failProb;

    PR := algorithm1(P,failProb);

    print PR, "is primitive mod ", P, "? : ", IsPrimitive(PR,P);
end procedure;

compareMagmaAndThis := function()
    failProb := 10.0^(-32);

    numIterations := 10;
    magmaTimes := [];
    algTimes := [];
    timeDiffs := [];

    for i in [5..45] do
        magmaTime := 0;
        algTime := 0;
        print i;
        for j in [1..numIterations] do
            P := RandomPrime(i);
            if P eq 2 or P eq 3 then
                P := 5;
            end if;
            //print "P :=", P;
            tMagma := Cputime();
            PRMagma := PrimitiveRoot(P);
            magmaTime := magmaTime + Cputime(tMagma);

            tAlg := Cputime();
            PRAlg , epsilon := algorithm1(P,failProb);
            algTime := algTime + Cputime(tAlg);
        end for;
        avgTimeMagma := magmaTime / numIterations;
        avgTimeAlg := algTime / numIterations;
        Append(~magmaTimes, avgTimeMagma);
        Append(~algTimes, avgTimeAlg);
        Append(~timeDiffs, avgTimeAlg - avgTimeMagma);
    end for;
    return magmaTimes, algTimes, timeDiffs;
end function;