########################################
# FilteredNegative
########################################
FilteredNegative := function(l)
    local result, i;
    result := [];

    for i in [1..Length(l)] do
        if l[i] < 0 then
            Add(result, l[i]);
        fi;
    od;

    return result;
end;

########################################
# MyAverage
########################################
MyAverage := function(l)
    local sum, i;

    if Length(l) = 0 then
        Error("Lista nie może być pusta");
    fi;

    sum := 0;
    for i in [1..Length(l)] do
        sum := sum + l[i];
    od;

    return sum / Length(l);
end;

########################################
# MinMax
########################################
MinMax := function(l)
    local min, max, i;

    if Length(l) = 0 then
        Error("Lista nie może być pusta");
    fi;

    min := l[1];
    max := l[1];

    for i in [2..Length(l)] do
        if l[i] < min then
            min := l[i];
        fi;
        if l[i] > max then
            max := l[i];
        fi;
    od;

    return [min, max];
end;

########################################
# MatData (2x2)
########################################
MatData := function(m)
    local det, tr, r;

    if Length(m) <> 2 or Length(m[1]) <> 2 then
        Error("Macierz musi być 2x2");
    fi;

    # wyznacznik (dla 2x2)
    det := m[1][1]*m[2][2] - m[1][2]*m[2][1];

    tr := Trace(m);

    r := RankMat(m);

    return rec(wyznacznik := det, slad := tr, rzad := r);
end;

########################################
# InnerProduct
########################################
InnerProduct := function(u, v)
    local i, sum;

    if Length(u) <> Length(v) then
        Error("Wektory muszą mieć tę samą długość");
    fi;

    sum := 0;
    for i in [1..Length(u)] do
        sum := sum + u[i]*v[i];
    od;

    return sum;
end;

########################################
# MaxByCoordinate
########################################
MaxByCoordinate := function(u, v)
    local i, result;

    if Length(u) <> Length(v) then
        Error("Wektory muszą mieć tę samą długość");
    fi;

    result := [];

    for i in [1..Length(u)] do
        if u[i] > v[i] then
            Add(result, u[i]);
        else
            Add(result, v[i]);
        fi;
    od;

    return result;
end;

########################################
# MySign
########################################
MySign := function(x)
    if x > 0 then
        return 1;
    elif x < 0 then
        return -1;
    else
        return 0;
    fi;
end;

########################################
# MyAbs
########################################
MyAbs := function(x)
    if x < 0 then
        return -x;
    else
        return x;
    fi;
end;

########################################
# MyAbsMat
########################################
MyAbsMat := function(m)
    local i, j, result, row;

    result := [];

    for i in [1..Length(m)] do
        row := [];
        for j in [1..Length(m[i])] do
            Add(row, MyAbs(m[i][j]));
        od;
        Add(result, row);
    od;

    return result;
end;

########################################
# MySignMat
########################################
MySignMat := function(m)
    local i, j, sum;

    sum := 0;

    for i in [1..Length(m)] do
        for j in [1..Length(m[i])] do
            sum := sum + MySign(m[i][j]);
        od;
    od;

    return sum;
end;

########################################
# RandomSublist
########################################
RandomSublist := function(l, n)
    local result, i;

    result := [];

    for i in [1..n] do
        Add(result, l[Random([1..Length(l)])]);
    od;

    return result;
end;

########################################
# RandomSublists
########################################
RandomSublists := function(l, n, k)
    local result, i;

    result := [];

    for i in [1..k] do
        Add(result, RandomSublist(l, n));
    od;

    return result;
end;

########################################
# RandomSublistUnique
########################################
RandomSublistUnique := function(l, n)
    local temp, result, index, i;

    if n > Length(l) then
        Error("n za duże");
    fi;

    temp := ShallowCopy(l);
    result := [];

    for i in [1..n] do
        index := Random([1..Length(temp)]);
        Add(result, temp[index]);
        Remove(temp, index);
    od;

    return result;
end;

########################################
# RemoveZeroes
########################################
RemoveZeroes := function(l)
    local result, i;

    result := [];

    for i in [1..Length(l)] do
        if l[i] <> 0 then
            Add(result, l[i]);
        fi;
    od;

    return result;
end;

########################################
# MyCollected
########################################
MyCollected := function(l)
    local result, i, j, found;

    result := [];

    for i in [1..Length(l)] do
        found := false;

        for j in [1..Length(result)] do
            if result[j][1] = l[i] then
                result[j][2] := result[j][2] + 1;
                found := true;
                break;
            fi;
        od;

        if not found then
            Add(result, [l[i], 1]);
        fi;
    od;

    return result;
end;