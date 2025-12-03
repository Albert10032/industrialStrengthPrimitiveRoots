
// The goal here is to factorise p-1, given p is prime into the form
// 2^e_1 p_2^e_2 ... p_h^e_h Q, given that p_i < B and Q has no factors d s.t. d<B


///////////////////////////////////////////////
// CALCULATE A BOUND B
///////////////////////////////////////////////

// need B st (1+2/(p-1))(1-1/B)^(log_B ((p-1)/2)) = 1-epsilon
// We calculate this by Newtons Method
BRelFunc := function(B, p, epsilon)
    return (1-1/B)^(Log(B,(p-1)/2)) - (1-epsilon)*((p-1)/(p+1));
end function;

BRelDeriv := function(B,p)
    LP2 := Log((p-1)/2);
    l1 := LP2 * (Log(B) - (B-1)*Log((B-1)/B));
    r1 := ((B-1)/B);
    r1pow := (LP2 / Log(B)) - 1;
    return l1*(r1^r1pow);
end function;

BRel := function(B_0,p,epsilon)
    if IsPrime(p) eq false or p le 3 or epsilon lt 0 or epsilon gt 1 or B_0 le 1 then
        error "Improper inputs!", B_0, p, epsilon;
    end if;

    B := B_0;

    for i in [0..10000] do
        B := B_0 - BRelFunc(B_0, p,epsilon)/BRelDeriv(B_0,p);
        B_0 := B;
    end for;

    return B;
end function;



///////////////////////////////////////////////
// PARTIALLY FACTORISE
///////////////////////////////////////////////

// Partial factorisation occurs here
PartiallyFactorise := function(n, B)
    if Type(n) ne RngIntElt or Type(B) ne RngIntElt then
        error "Error in types of objects passed to function! ", Type(n), " , ", Type(B);
    elif n le 0 then
        error "Inappropriate values passed for n! ", n;
    elif B le 0 then
        error "Inappropriate values passed for B! ", B;
    end if;

    if B ge n then
        return Factorisation(n), [];
    elif B lt 10000 then
        return TrialDivision(n);
    elif B lt Sqrt(n) then
        FactoredSet, CompositeLeftovers := TrialDivision(n);
        PRFact, PRLeftovers := PollardRho(CompositeLeftovers[1]);
        return FactoredSet cat PRFact, PRLeftovers;
    else
        return Factorisation(n), [];
    end if;
end function;


// We compute B, the partial factorisaiton of P-1, and return the factors, Q and B
setupFunction := function(P, epsilon)
    if IsPrime(P) eq false then
        error "Have not passed a prime to this function! ", P;
    elif epsilon gt 1 or epsilon lt 0 then
        error "Have not passed an appropriate epsilon! ", epsilon;
    end if;

    B := BRel(2, P, epsilon);
    upperBound := Ceiling(B);
    PMinusOne := P - 1;

    F, Q := PartiallyFactorise(PMinusOne, upperBound);

    return F, Q, B;

end function;


updateEpsilon := function(Q,B)
    LHS := ( 1 + 1/(Q-1) );
    RHS := ( 1 - 1/B )^(Log(B,Q));
    return LHS * RHS;
end function;