# -*- coding: utf-8 -*-
# Kod generatorów wyodrębniony z notebooka PracaDomowaSage.ipynb.
# Funkcje zachowują oryginalny model: zapisują treść do globalnego f, a odpowiedzi do globalnego g.

from sage.all import *
import sage.logic.propcalc as propcalc
import warnings
import fractions


# ---- oryginalna komórka notebooka 3 ----

#lista znanych tautologii 
Tautology = ['p|~p', '~(p&~p)','(p&p)<->p', '(p|p)<->p', '~(~p)<->p', 'p->p', '(p->~p)->~p', '(~p->p)->p', '~p->(p->q)', 'p->(q->p)', '(p&q)->p', 'p->(p|q)', '(p&q)<->(q&p)', '(p|q)<->(q|p)', '(p|(q|r))<->((p|q)|r)', '(p&(q&r))<->((p&q)&r)', '(p&(q|r))<->((p&q)|(p&r))', '(p|(q&r))<->((p|q)&(p|r))', '~(p&q)<->~p|~q', '~(p|q)<->~p&~q', '(p->q)<->(q|~p)', '(p->q)<->~(p&~q)', '(p->q)<->(~q->~p)', '((p->q)->p)<->p', '(p->(q&~q))->~p', '((p->q)&(p->~q))<->~p', '(p<->q)<->((p->q)&(q->p))', '((p->q)&(q->r))->(p->r)', '(p->(q->r))->(q->(p->r))', '(p->(q->r))->((p&q)->r)', '((p&q)->r)->(p->(q->r))', '((p->r)&(q->r))->((p|q)->r)', '((p->q)&(p->r))->(p->(q&r))', '((p->r)&(q->s))->((p|q)->(r|s))', '((p->r)&(q->s))->((p&q)->(r&s))', '((p|q)->r)->((p->r)&(q->r))', '(p->(q&r))->((p->q)&(p->r))', '(p->~q)->(q->~p)', '(p<->q)->((p&r)<->(q&r))', '(p<->q)->((p|r)<->(q|r))' ]

DoUproszczenia = ['~((~q)&(~p))&~((~(~p))|(~q))', '~((p->q)&~p)', '(~p|~q)->~(~q&r)', '~((p->~q)|~(r&~r))', '~((~p&q)|~(r|~s))', '~((~p->~q)&(~q->r))', '~(~(p|q)&~q)', '~(p&(q|r)&((p&q)->r))', '(p&q)|(p&~q&r)' ]

def lformulafun(formula):#zmienia formule wygodną dla sage do wygodnej dla latex
    return str(formula).replace('&', ' \\land ').replace('|', ' \\lor ').replace('~', ' \\sim ').replace('<->', ' \\iff ').replace('->', ' \\implies ')
    

def z1zad0(n):
    p = str(randrange(20))
    q = str(randrange(20))
    r = str(randrange(20))
    s = str(randrange(20))
    t = str(randrange(20))
    u = str(randrange(20))
    f.write(str('\n\\question[%s]{Jaka jest wartość logiczna zdania:}\n' %(n)))
    formula = '('+'('+p+ sample(['\\leq', '\\geq', '<', '>'],1)[0]+q+')'+ sample(['\\land', '\\lor'],1)[0] +'('+r+ sample(['\\leq', '\\geq', '<', '>'],1)[0]+s+')'+')'+ sample(['\\land', '\\lor'],1)[0] +'('+t+ sample(['\\leq', '\\geq', '<', '>'],1)[0]+u+')'
    f.write('$'+formula+'$')
    

def z1zad1(n):
    p = randrange(2)
    q = randrange(2)
    r = randrange(2)
    f.write(str('\n\\question[%s]{Wyznacz wartość logicznej formuły przy podstawieniu p=%d, q=%d, r=%d:}\n' %(n,p,q,r)))
    formula = sample(['~', ''],1)[0]+'p'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'(q'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'r)'
    lformula = lformulafun(formula)
    f.write('$'+lformula+'$')
    g.write('\n'+str(n)+ str(propcalc.formula(formula).evaluate({'p':bool(p), 'q':bool(q), 'r':bool(r)})))

    
def z1zad2(n): 
    p = randrange(2)
    q = randrange(2)
    r = randrange(2)
    f.write(str('\n\\question[%s]{Wyznacz wartość logicznej formuły przy podstawieniu p=%d, q=%d, r=%d:}\n' %(n,p,q,r)))
    formula = sample(['~', ''],1)[0]+'(p'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'q)'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'(p'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'r)'
    lformula = lformulafun(formula)
    f.write('$'+lformula+'$')
    g.write('\n'+str(n)+ str(propcalc.formula(formula).evaluate({'p':bool(p), 'q':bool(q), 'r':bool(r)})))

def z1zad3(n): 
    formula = sample(Tautology,1)[0]
    truthtable = propcalc.formula(formula).truthtable()
    f.write(str('\n\\question[%s]{Sprawdź czy dana formuła to tautologia:}\n' %(n)))
    lformula = lformulafun(formula)
    f.write('$'+lformula+'$')
    g.write('\n'+'\\newline '+str(n)+latex((propcalc.formula(formula).truthtable())))

def z1zad4(n): 
    formula1 = sample(Tautology,1)[0]
    f.write(str('\n\\question[%s]{Sprawdź czy dana formuła to tautologia:}\n' %(n)))
    formula2 = sample(['~', ''],1)[0]+'(p'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'q)'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'(p'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'r)'
    formula3 = sample(['~', ''],1)[0]+'p'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'(q'+sample(['&', '|', '->', '<->'],1)[0]+sample(['~', ''],1)[0]+'r)'
    formula = sample([formula1, formula2, formula3], 1)[0]
    lformula = lformulafun(formula)
    f.write('$'+lformula+'$')
    g.write('\n'+'\\newline '+str(n)+ latex((propcalc.formula(formula).truthtable())))

def z1zad5(n):
    a = randrange(20)
    b = randrange(20)
    f.write(str('\n\\question[%s]{Sprawdź czy dane wypowiedzi sa zdaniami lub funkcjami zdaniowymi, a jeżeli tak to określ jaka jest ich wartość logiczna:}\n' %(n)))
    d = ('Liczba %s jest mniejsza od %s.' %(a,b))
    e = ('Czy liczba %s jest mniejsza od %s?' %(a,b))
    j = ('Sprawdź, czy liczba %s jest mniejsza od %s.' %(a,b))
    g = ('Liczba %s jest mniejsza od liczby naturalnej x.' %(a))
    h = ('Liczba %s jest mniejsza od pewnej liczby naturalnej.' %(a))
    i = ('Liczba %s jest większa od pewnej liczby naturalnej.' %(a))
    los = [d, e, j, g, h, i]
    f.write(str(sample(los,1)[0]))

def z1zad6(n):
    a = randrange(20)
    b = randrange(20)
    f.write(str('\n\\question[%s]{Jaka jest wartość logiczna zdania}\n' %(n)))
    c = ['\\forall', '\\exists']
    d = ['x \\in \\RR', 'x \\in \\ZZ', 'x \\in \\NN']
    e = ['2x>x', 'x^2>x', '2x \\in \\ZZ', 'x = 100x', 'x^2 \\geq x', '\\frac{x}{2} \\in \\ZZ', '\\frac{x}{2} \\notin \\ZZ', '\\sqrt{x} \\in \\N', 'x^2 \\in \\NN', 'x<3']
    los = sample(c,1)[0]+' '+ sample(d,1)[0]+': '+sample(e,1)[0]
    f.write('$'+los+'$')
    
def z1zad7(n):
    a = randrange(20)
    b = randrange(20)
    f.write(str('\n\\question[%s]{Podać zbiory $X ,Y$  oraz formułę $p(x ,y)$ tak aby zdanie było ' %(n) + sample(['prawdziwe', 'fałszywe'], 1)[0] +' }\n' ))
    c = [' \\forall ', ' \\exists ']
    los = sample(c,1)[0]+' '+' x \\in X '+sample(c,1)[0]+ ' y \\in Y : p(x,y) '
    f.write('$'+los+'$')
    
def z1zad8(n):
    f.write(str('\n\\question[%s]{Uprość formułę}\n' %(n) ))
    formula = sample(DoUproszczenia , 1)[0]
    lformula = lformulafun(formula)
    f.write('$'+lformula+'$')

# ---- oryginalna komórka notebooka 4 ----


TautologyZb = ['(A \\cup (B \\cup C))=((A \\cup B) \\cup C)', '(A \\cap (B \\cap C)) = ((A \\cap B) \\cap C)', '(A \\cap (B \\cup C))=((A \\cap B) \\cup (A \\cap C))', '(A \\cup (B \\cap C))=((A \\cup B) \\cap (A \\cup C))', '\\text{Jeżeli }  (A=B) \\text{ to } (A \\cap C = B \\cap C)', '\\text{Jeżeli } (A=B) \\text{ to } (A \\cup C = B \\cup C)', 'A \\cup (A \\cap B) = A', 'A\\backslash (B \\cup C) = (A\\backslash B) \\cap (A\\backslash C)', '(A \\cup B)\\backslash C = (A \\backslash C) \\cup (B \\backslash C) ', 'A\\backslash (B \\backslash C) = (A \\backslash B)\\cup (A \\cap C)', '\\text{Jeżeli }  A = A \\cap B, \\text{ to } A \\subset B', '\\text{Jeżeli }  A = A \\cup B, \\text{ to } B \\subset A', '\\text{Jeżeli }  A \\subset B, \\text{ to } C\\backslash B \\subset C\\backslash A', '\\text{Jeżeli }  A \\backslash B = B \\backslash A, \\text{ to } A = B', '\\text{Jeżeli }  A \\subset B, \\text{ to } B = A\\cup (B\\backslash A)', '\\text{Jeżeli }  B = A \\cup (B\\backslash A), \\text{ to } A \\subset B', 'A \\cup (A \\cap B) = A', 'A\\backslash (B \\cup C) = (A\\backslash B) \\cap (A\\backslash C)', ' (A \\cup B) \\backslash C = (A \\backslash C) \\cup (B \\backslash C)', '(A \\backslash B) \\backslash C = A \\backslash(B \\cup C)', 'A \\backslash ( B \\backslash C) = (A \\backslash B ) \\cup (A \\cap C)'   ]

def zbior(le, lim):
    return sample(range(1, lim + 1), le)

def lzbior(zbior):
    return latex((zbior)).replace('\\left[', '\\{').replace('\\right]', '\\}')

def letset(le):
    x = sample(list(build_alphabet(name="lower")),le)
    y = '\\{'
    for i in range (len(x)):
        y = y+str(x[i])
        if(i!=len(x) -1):
            y = y+', '
    return y+'\\}'


def z2zad0(n):
    p = str(randrange(20))
    f.write(str('\n\\question[%s]{Z ilu elementów składa sie zbiór:}\n' %(n)))
    formula = '\\{ x \\in '+sample(['\\NN', '\\ZZ', '\\RR', '\\QQ'],1)[0]+' \\land'+ sample([' x', ' x^2' ],1)[0]+sample([' = ', ' < ', ' > ', ' \\leq ', ' \\geq ' ],1)[0] +p+'\\}'
    f.write('$'+formula+'$')
    
def z2zad1(n):
    f.write(str('\n\\question[%s]{Wypisać wszystkie podzbiory zbioru:}\n' %(n)))
    z = zbior(randrange(3,6), randrange(10,100))
    formula = lzbior(z)
    f.write('$'+formula+'$')

def z2zad2(n):
    f.write(str('\n\\question[%s]{W układzie współrzędnych $Oxy$ wyznaczyć zbiór $A$ na osi $Ox$, zbiór $B$ na osi $Oy$, a następnie na płaszczyźnie $Oxy$ wyznaczyć zbiór $A \\times B$:}\n' %(n)))
    f.write('$ A = <'+str(randrange(5))+';'+ str(randrange(5,10))+'>, B = <'+ str(randrange(5))+';'+ str(randrange(5,10))+'>$')   

def z2zad3(n):
    f.write(str('\n\\question[%s]{Dane są zbiory:}\n' %(n)))
    f.write('$ A = '+letset(randrange(1,4)) +'$')
    f.write('\n \\newline $ B = '+letset(randrange(1,4)) +'$')
    f.write('\n \\newline $ C = '+letset(randrange(1,4)) +'$')
    f.write('\n \\newline Wyznaczyć zbiory:')
    A = '\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\times '+ sample(['A', 'B', 'C'], 1)[0] +'$'
    B = '\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\times '+ sample(['A', 'B', 'C'], 1)[0] +'$'
    while(A == B):
        B = '\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\times '+ sample(['A', 'B', 'C'], 1)[0] +'$'
    C = '\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\times '+ sample(['A', 'B', 'C'], 1)[0] +'$'
    while(C == B):
        B = '\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\times '+ sample(['A', 'B', 'C'], 1)[0] +'$'
    f.write(A)
    f.write(B)
    f.write(C)

def z2zad4(n):
    f.write(str('\n\\question[%s]{Dane są zbiory:}\n' %(n)))
    f.write('$ A = '+letset(6) +'$')
    f.write('\n \\newline $ B = '+letset(6) +'$')
    f.write('\n \\newline $ C = '+letset(6) +'$')
    f.write('\n \\newline Wyznaczyć zbiory:')
    f.write('\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\cup '+ sample(['A', 'B', 'C'], 1)[0] +'$')
    f.write('\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\cap '+ sample(['A', 'B', 'C'], 1)[0] +'$')
    f.write('\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\backslash  '+ sample(['A', 'B', 'C'], 1)[0] +'$')    

def z2zad5(n):
    f.write(str('\n\\question[%s]{Dane są przedziały:}\n' %(n)))
    f.write('$ A = '+sample(['<', '('], 1)[0]+str(randrange(1,10))+ ';'+ str(randrange(11,20))+sample(['>', ')'], 1)[0] +'$, ')
    f.write(' $ B = '+sample(['<', '('], 1)[0]+str(randrange(1,10))+ ';'+ str(randrange(11,20))+sample(['>', ')'], 1)[0] +'$, ')
    f.write(' $ C = '+sample(['<', '('], 1)[0]+str(randrange(1,10))+ ';'+ str(randrange(11,20))+sample(['>', ')'], 1)[0] +'$, ')
    f.write('\n \\newline Wyznaczyć przedziały:')
    f.write('\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\cup '+ sample(['A', 'B', 'C'], 1)[0] +'$')
    f.write('\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\cap '+ sample(['A', 'B', 'C'], 1)[0] +'$')
    f.write('\n \\newline $ '+sample(['A', 'B', 'C'], 1)[0]+ ' \\backslash  '+ sample(['A', 'B', 'C'], 1)[0] +'$')
    f.write('\n \\newline ($ '+sample(['A', 'B', 'C'], 1)[0]+ sample([' \\cup ', ' \\cap ', ' \\backslash '], 1)[0] + sample(['A', 'B', 'C'], 1)[0]+ ')'+ sample([' \\cup ', ' \\cap ', ' \\backslash '], 1)[0]+ sample(['A', 'B', 'C'], 1)[0] +'$')

def z2zad6(n): 
    f.write(str('\n\\question[%s]{Sprawdź, że dla dowolnych zbiorów A, B, C, D prawdziwa jest równość:}\n' %(n)))
    f.write('$'+ sample(TautologyZb, 1)[0]+'$')
    
def z2zad7(n): 
    a = randrange(1,20)
    b = randrange(1,20)
    AT = ['$A_t = %s t- %d;t+%d %s$'%(sample(['<', '('],1)[0],a,b, sample([')', '>'],1)[0]), '$A_t = \\{-%dt,0, %dt  \\}$'%(a,b), '$A_t =\\RR\\backslash \\{-%dt,0, %dt  \\}$'%(a,b), '$A_t =\\RR\\backslash %s t- %d;t+%d %s$'%(sample(['<', '('],1)[0],a,b, sample([')', '>'],1)[0]) ]
    f.write(str('\n\\question[%s]{Znaleźć $\\bigcap\\limits_{t \\in T}A_t$ i $\\bigcup\\limits_{t \\in T} A_t$ gdy:}\n' %(n)))
    z = zbior(randrange(3,6), randrange(10,100))
    formula = lzbior(z)
    f.write('T = $'+ formula +'$ \\newline')
    f.write('\\newline '+sample(AT, 1)[0])
    
def z2zad8(n): 
    a = randrange(1,20)
    b = randrange(1,20)
    if(a>b):
        c = a
        a = b 
        b = c
    a = str(a)
    b = str(b)
    AT = ['%s \\frac{-1}{%s t}; \\frac{1}{%s t} %s' %(sample(['<', '('],1)[0],a,b, sample([')', '>'],1)[0]), '%s 0;\\frac{1}{%s t} %s' %(sample(['<', '('],1)[0],b, sample([')', '>'],1)[0]), '%s \\frac{-1}{%s t}; 0 %s' %(sample(['<', '('],1)[0],b, sample([')', '>'],1)[0]), '%s t; \\infty )' %sample(['<', '('],1)[0], '%s 0; 1+\\frac{1}{%s t}%s' %(sample(['<', '('],1)[0],b, sample([')', '>'],1)[0]),'%s 0; 1+\\frac{-1}{%s t}%s' %(sample(['<', '('],1)[0],b, sample([')', '>'],1)[0]) ]
    f.write(str('\n\\question[%s]{Znaleźć $\\bigcap\\limits_{t = 1}^{\\infty}A_t$ i $\\bigcup\\limits_{t = 1}^{\\infty} A_t$ gdy:}\n' %(n)))
    f.write('$A_t =' + sample(AT, 1)[0]+ '$')

# ---- oryginalna komórka notebooka 5 ----

Indukcje = ['1^2+2^2+3^2+ \\cdots + n^2 = \\frac{n(n+1)(2n+1)}{6}', '(1+2+3+ \\cdots +n)^2 = \\frac{n^2(n+1)^2}{4}', '1^2 - 2^2 +3^2-4^2 +\\cdots + (-1)^{n-1}n^2= (-1)^{n-1}\\frac{n(n+1)}{2}', '1 \\cdot 2 + 2 \\cdot 3 + 3 \\cdot 4 + \\cdots + n \\cdot (n+1) = \\frac{n(n+1)(n+2)}{3}', '2 \\cdot 1^2 + 3 \\cdot 2^2 +4 \\cdot 3^2 + \\cdots + n(n-1)^2 + (n+1)n^2 = \\frac{n(n+1)(n+2)(3n+1)}{12}', '\\sum_{k = 1}^{n} \\frac{1}{k(k+1)} = \\frac{n}{n+1}', '\\sum_{k = 1}^{n} \\frac{1}{(2k-1)(2k+1)} = \\frac{n}{2n+1}', '3|(n^3 +2n)', '7|(8^n+6)', '\\sum_{k = 1}^{n} \\frac{1}{(3k-2)(3k+1)} = \\frac{n}{3n+1}', '\\sum_{k = 1}^{n} (2k-1) = n^2', '\\sum_{k = 1}^{n} (2k-1)^3 = n^2(2n^2-1)', '\\sum_{k = 1}^{n} (4k-3) = n(2n -1)', '2|(n^2+n)', '19|(5 \\cdot 2^{3n-2}+3^{3n-1})', '6|(n^3-n)', '6|(n^3+5n)', 'a^n+b^n \\leq (a+b)^n, a,b \\geq 0', 'n\\geq 3: (n+1)^n <n^{n+1} ', '\\sum_{k = 1}^{n}ln(k) = ln(n!)']

def zbior(le, lim):
    return sample(range(1, lim + 1), le)

def lzbior(zbior):
    return latex((zbior)).replace('\\left[', '\\{').replace('\\right]', '\\}')

def z3zad00(n): 
    funkcje = ['%s x+ %s' %(str(randrange(1,20)),str(randrange(1,20))), '%s (x- %s)x^2' %(str(randrange(1,20)),str(randrange(1,20))), '%s ^x' %str(randrange(2,5)), '%s \\sin(%s x)' %(str(randrange(1,20)), str(randrange(1,20))), '\\sin^2(%s x)+%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\log_2^2(%s x)+ \\log_2(x^2)' %(str(randrange(1,20)),str(randrange(1,20))), '%s x^3+ %s x^2+%s' %(str(randrange(1,20)),str(randrange(1,20)),str(randrange(1,20))), '\\log(%s x) +%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\cos(%s x)' %(str(randrange(1,20)),str(randrange(1,20))), '\\frac{%s}{%s x + %s}' %(str(randrange(1,20)),str(randrange(1,20)), str(randrange(1,20))), '\\sqrt{%s x^2 + %s}' %(str(randrange(1,20)), str(randrange(1,20)))]
    X = sample([ '\\NN', '\\ZZ', '\\RR'], 1)[0]
    f.write(str('\n\\question[%s]{Ile wynosi g(f(%s))?}\n' %(n, str(randrange(10)))))
    fun = sample(funkcje, 1)[0]
    f.write('$ f(x)='+fun+'$ \\newline')
    fung = sample(funkcje, 1)[0]
    while(fun == fung):
        fung = sample(funkcje, 1)[0]
    f.write('$g(x)='+fung+'$')     

def z3zad0(n):
    f.write(str('\n\\question[%s]{Udowodnij za pomocą metody indukcji matematycznej, czy prawdziwe są poniższe zależności dla każdego n $\\in \\NN$:}\n' %(n)))
    formula = sample(Indukcje, 1)[0]
    f.write('\n$'+formula+'$')
#     formula2 = sample(Indukcje, 1)[0]
#     while(formula == formula2):
#         formula2 = sample(Indukcje, 1)[0]   
#     f.write('\n \\newline  \\item  $'+formula2+'$')
#     formula3 = sample(Indukcje, 1)[0]
#     while((formula == formula3) or (formula2 == formula3)):
#         formula3 = sample(Indukcje, 1)[0]   
#     f.write('\n \\newline \\item $'+formula3+'$ \n \\end{enumerate}')
    
    
def z3zad1(n):
    Relacje = ['\\text{Liczba } x \\text{ ma z liczbą } y \\text{ tylko jeden wspólny dzielnik}', 'x^2+y^2 '+sample(['\\geq ', '\\leq ', '> ', '< '],1)[0]+str(randrange(10,100)), 'xy \\text{ jest liczbą parzystą}','xy \\text{ jest liczbą nieparzystą}', 'x-y '+sample(['\\geq ', '\\leq ', '> ', '< '],1)[0]+str(randrange(10,100)), 'x|y', 'y|x', 'x '+sample(['\\geq ', '\\leq ', '> ', '< '],1)[0]+' y', 'x '+sample(['\\geq', '\\leq', '>', '<'],1)[0]+' y^2',  'x^2 '+sample(['\\geq', '\\leq', '>', '<'],1)[0]+' y', 'xy \\mod{3} = 0' ]
    f.write(str('\n\\question[%s]{W zbiorze $X \\times Y$ dana jest relacja $R$. Wyznacz wszystkie pary należące do tej relacji:}\n' %(n)))
    z = zbior(randrange(3,10), 40)
    formula = lzbior(z)
    f.write('X = $'+ formula +'$ \\newline ')
    z = zbior(randrange(3,10), 40)
    formula = lzbior(z)
    f.write('Y = $'+ formula +'$ \\newline ')
    f.write('\n $R = \\{(x,y): '+ sample(Relacje, 1)[0]+'\\}$' )

    
def z3zad2(n):
    Relacje = ['\\text{Liczba } x \\text{ ma z liczbą} y \\text{ tylko jeden wspólny dzielnik}', 'x^2+y^2 '+sample(['\\geq ', '\\leq ', '> ', '< '],1)[0]+str(randrange(10,100)), 'xy \\text{ jest liczbą parzystą}','xy \\text{ jest liczbą nieparzystą}', 'x-y '+sample(['\\geq ', '\\leq ', '> ', '< '],1)[0]+str(randrange(10,100)), 'x|y', 'y|x', 'x '+sample(['\\geq ', '\\leq ', '> ', '< '],1)[0]+' y', 'x '+sample(['\\geq', '\\leq', '>', '<'],1)[0]+' y^2',  'x^2 '+sample(['\\geq', '\\leq', '>', '<'],1)[0]+' y', 'xy \\mod{3} = 0' ]
    f.write(str('\n\\question[%s]{Sprawdź czy relacja w zbiorze $X \\times X$ jest zwrotna, symetryczna, przechodnia, antysymetryczna, a następnie sprawdź czy jest relacją równoważności oraz porządku:}\n' %(n)))
    z = zbior(randrange(3,10), 40)
    formula = lzbior(z)
    f.write('X = $'+ sample([formula, '\\NN', '\\ZZ', '\\RR'], 1)[0] +'$ \\newline ')
    f.write('\n $ R = \\{(x,y): '+ sample(Relacje, 1)[0]+'\\}$' )

    
def z3zad3(n):
    funkcje = ['%s x+ %s' %(str(randrange(1,20)),str(randrange(1,20))), '%s (x- %s)x^2' %(str(randrange(1,20)),str(randrange(1,20))), '%s ^x' %str(randrange(2,5)), '%s \\sin(%s x)' %(str(randrange(1,20)), str(randrange(1,20))), '\\sin^2(%s x)+%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\log_2^2(%s x)+ \\log_2(x^2)' %(str(randrange(1,20)),str(randrange(1,20))), '%s x^3+ %s x^2+%s' %(str(randrange(1,20)),str(randrange(1,20)),str(randrange(1,20))), '\\log(%s x) +%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\cos(%s x)' %(str(randrange(1,20)),str(randrange(1,20))), '\\frac{%s}{%s x + %s}' %(str(randrange(1,20)),str(randrange(1,20)), str(randrange(1,20))), '\\sqrt{%s x^2 + %s}' %(str(randrange(1,20)), str(randrange(1,20))) ]
    f.write(str('\n\\question[%s]{Podaj (o ile to możliwe) przykłady dziedzin oraz zbiorów wartości aby poniższa funkcja: \\newline 1. '%(n) + sample([' była ', ' nie była '], 1)[0] + 'iniekcją;'+ sample(['\\newline 2. była ', '\\newline 2. nie była '], 1)[0] + ' surjekcją;  \\newline 3. '+ sample([' była ', ' nie była '], 1)[0] + 'bijekcją.}\n' ))
    fun = sample(funkcje, 1)[0]
    f.write('$f(x)='+fun+'$')

def z3zad4(n):
    funkcje = ['%s x+ %s' %(str(randrange(1,20)),str(randrange(1,20))), '%s (x- %s)x^2' %(str(randrange(1,20)),str(randrange(1,20))), '%s ^x' %str(randrange(2,5)), '%s \\sin(%s x)' %(str(randrange(1,20)), str(randrange(1,20))), '\\sin^2(%s x)+%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\log_2^2(%s x)+ \\log_2(x^2)' %(str(randrange(1,20)),str(randrange(1,20))), '%s x^3+ %s x^2+%s' %(str(randrange(1,20)),str(randrange(1,20)),str(randrange(1,20))), '\\log(%s x) +%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\cos(%s x)' %(str(randrange(1,20)),str(randrange(1,20))), '\\frac{%s}{%s x + %s}' %(str(randrange(1,20)),str(randrange(1,20)), str(randrange(1,20))), '\\sqrt{%s x^2 + %s}' %(str(randrange(1,20)), str(randrange(1,20)))]
    X = sample([ '\\NN', '\\ZZ', '\\RR'], 1)[0]
    f.write(str('\n\\question[%s]{Zakładając, że funkcje określone są w maksymalnym podzbiorze $%s$, wyznacz (o ile to możliwe) funkcję złożoną $f \\circ g$ i $g \\circ f$}\n' %(n, X)))
    fun = sample(funkcje, 1)[0]
    f.write('$ f(x)='+fun+'$ \\newline')
    fung = sample(funkcje, 1)[0]
    while(fun == fung):
        fung = sample(funkcje, 1)[0]
    f.write('$g(x)='+fung+'$')                                                                                    
                                                                                        
def z3zad5(n):
    funkcje = ['%s x+ %s' %(str(randrange(1,20)),str(randrange(1,20))), '%s (x- %s)x^2' %(str(randrange(1,20)),str(randrange(1,20))), '%s ^x' %str(randrange(2,5)), '%s \\sin(%s x)' %(str(randrange(1,20)), str(randrange(1,20))), '\\sin^2(%s x)+%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\log_2^2(%s x)+ \\log_2(x^2)' %(str(randrange(1,20)),str(randrange(1,20))), '%s x^3+ %s x^2+%s' %(str(randrange(1,20)),str(randrange(1,20)),str(randrange(1,20))), '\\log(%s x) +%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\cos(%s x)' %(str(randrange(1,20)),str(randrange(1,20))), '\\frac{%s}{%s x + %s}' %(str(randrange(1,20)),str(randrange(1,20)), str(randrange(1,20))), '\\sqrt{%s x^2 + %s}' %(str(randrange(1,20)), str(randrange(1,20)))]
    f.write(str('\n\\question[%s]{Zakładając, że funkcja określona jest w maksymalnym podzbiorze $\\RR$, wyznacz (o ile to możliwe) funkcję odwrotną do $f$}\n' %(n)))
    X = sample([ '\\NN', '\\ZZ', '\\RR'], 1)[0]
    fun = sample(funkcje, 1)[0]
    f.write('$f(x)='+fun+'$ \\newline')                                                                                         

def z3zad6(n):    
    funkcje = ['%s \\sin(%s x)' %(str(randrange(1,20)), str(randrange(1,20))), '\\sin^2(%s x)+%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\log_2^2(%s x)+ \\log_2(x^2)' %(str(randrange(1,20)),str(randrange(1,20))), 'ctg(x)', '\\log(%s x) +%s' %(str(randrange(1,20)),str(randrange(1,20))), '%s \\cos(%s x)' %(str(randrange(1,20)),str(randrange(1,20))), '\\frac{%s}{%s x + %s}' %(str(randrange(1,20)),str(randrange(1,20)), str(randrange(1,20))), '\\sqrt{%s x^2 + %s}' %(str(randrange(1,20)), str(randrange(1,20))), 'ln(1-x)', '\\sqrt{\\frac{%s +x}{%sx+%s}}' %(str(randrange(1,20)), str(randrange(1,20)),  str(randrange(1,20))),'2arcsin(x)', 'arcsin(%s-x)'  %str(randrange(1,20)), 'arctg(x-%s)'  %str(randrange(1,20)), '3^x']
    f.write(str('\n\\question[%s]{Wyznaczyć dziedzinę i zbiór wartości następujących funkcji.}\n' %(n)))
    a = sample(funkcje, 1)[0]
    b = sample(funkcje, 1)[0]
    while(b ==a):
        b = sample(funkcje, 1)[0]
    c = sample(funkcje, 1)[0]
    while(c ==a or c ==b):
        c = sample(funkcje, 1)[0]
    f.write('a)$'+str(a)+'$')
    f.write('\n \\newline b)$'+str(b)+'$')
    f.write('\n \\newline c)$'+str(c)+'$')

# ---- oryginalna komórka notebooka 6 ----

rownaniaTryg = ['\\frac{1 - \\sin(2x)}{2} = 1', '\\sqrt{2}\\cos(\\frac{x}{2}) = 1', '\\sin(2x - \\frac{\\pi}{3})= -1', '2\\cos(3x-\\frac{\\pi}{2}) = -1', '|1 - \\sqrt{2}\\sin(x)| = 2', '|2\\sin(3x) - 3| = 4', '(2\\cos(x)-1)(2\\cos(x) +1) = 3', '3\\sin^2(x) - \\cos^2(x) = 0', 'tg^2(x)=\\sqrt{3} tg(x)', '2\\cos^3(x)+\\cos^2(x)-2\\cos(x) = 1', '\\sin(2x) +\\cos(x) = 0', '4\\cos^2(x)-\\cos(2x) = 2', '\\cos(x)\\sin(2x) = 2\\sin(x)', '2\\sin(x) - \\sin(2x) = \\sqrt{3}(\\cos(x)-1)', '2 \\sin^2(x)\\cos(x)= \\sin(x)', '\\sin(2x)\\cos(x) - \\sin(x)\\cos(2x) = \\frac{-\\sqrt{2}}{2}', '\\cos(3x)\\cos(x)=1-\\sin(3x)\\sin(x)', '4tg(x)\\cos^2(x) =1', '2\\sin^2(x)-7\\sin(x) -4 = 0', '\\cos^2(x)+2\\cos(x) -3 = 0', '\\sqrt{2}\\sin(x) -2\\cos^2(x) = 0', '\\cos^2(x)-sin(x) - 1 = 0', '3\\cos(x)= 3\\cos^2(x)-2\\sin^2(x)\\cos(x)', '\\sqrt{3}\\cos(2x)+9\\cos(x)+4 \\sqrt{3}=0' ]
rownaniaTrygTr = ['tg^2(x) \\cdot \\frac{\\cos(x)}{1-\\cos(x)}= \\frac{1+\\cos(x)}{\\cos(x)} ', '\\frac{\\cos(2x)}{1+\\sin(2x)} = \\frac{\\cos(x) - \\sin(x)}{\\cos(x) + \\sin(x)}', '\\cos(2x)(1+tg(x)tg(2x))=1', '\\frac{1}{1 - \\cos(2x)} - \\frac{1}{1 + \\cos(2x)} = \\frac{2\\cos(2x)}{\\sin^2(2x)}', '\\frac{\\sin(x+y)- \\sin(x-y)}{\\cos(x+y) - \\cos(x-y)} = \\frac{-1}{tg(x)}', '\\cos^2(x+y)-\\cos^2(x-y) = -\\sin(2x)\\sin(2y)','\\cos^4(x)+\\sin^4(x) = 1- \\sin^2(2x)', '\\sin^4(x)+\\cos^4(x) = \\frac{1+\\cos^2(2x)}{2}', '\\cos(x) - \\cos^3(x) = \\cos(x)\\sin^2(x)', '(\\sin(x)+\\cos(x))^2 = 1+ \\sin(2x)', 'tg(x+ \\frac{\\pi}{4}) = \\frac{tg(x)+1}{1 - tg(x)}', '\\cos^2(x) - \\sin^2(x) = 1-2\\sin^2(y)', 'tg^2(x)\\sin^2(x) = tg^2(x) - \\sin^2(x)', '\\sin(x)\\cos(x)(tg(x)+ctg(x)) = 1', '\\sin(x)\\cos(x)(tg(x)-ctg(x)) = 2\\sin^2(x)-1', '\\frac{1}{\\cos(x)} = \\frac{tg(x)}{\\sin(x)}', '\\sin(x)tg(x) + \\cos(x)= \\frac{1}{\\cos(x)}', '\\sin^3(x) - \\cos^3(x) = (1+\\sin(x)\\cos(x))(\\sin(x)-\\cos(x))', '\\cos(2x)=2\\cos^2(x)-1', '\\sin(2x) = 2\\sin(x)\\cos(x)', '\\cos(3x) = 4\\cos^3(x)-3\\cos(x)', '\\sin(3x)=3\\sin(x)-4\\sin^3(x)', '\\cos(4x)=8\\cos^4(x)-8\\cos^2(x)+1', '\\sin(4x)=4\\sin(x)\\cos(x)-8\\sin^3(x)\\cos(x)', '\\cos^2(x)=\\frac{1+\\cos(2x)}{2}','\\sin^2(x)=\\frac{1-\\cos(2x)}{2}', '\\cos^3(x)=\\frac{\\cos(3x)+3\\cos(x)}{4}', '\\sin^3(x)=\\frac{3\\sin(x)-\\sin(3x)}{4}'  ]


def z4zad0(n):
    funkcjeTryg = ['\\sin(%s x)+ (%s)'%(str(randrange(-10,10)), str(randrange(-10,10))) , '%s \\sin(%s x) +(%s)' %(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ),'%s \\cos(%s x) +(%s)' %(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ), '%s tg(%s x) +(%s)' %(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ), '%s ctg(%s x) + \\frac{\\pi}{%s}' %(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ), ' ctg(%s x +  \\frac{\\pi}{%s}) +(%s)'%(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ), ' tg(%s x + \\frac{\\pi}{%s}) +(%s)' %(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ), ' \\cos(%s x + \\frac{\\pi}{%s}) +(%s)'%(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ), ' \\sin(%s x + \\frac{\\pi}{%s}) +(%s)' %(str(randrange(-10,10)), str(randrange(-10,10)), str(randrange(-10,10)) ) ]
    f.write(str('\n\\question[%s]{Narysuj wykres poniższej funkcji oraz odczytaj z niego rozwiązania nierówności $f(x)' %(n) + sample(['\\geq', '\\leq', '<', '>'],1)[0]+' 0$. Następnie podaj jej dziedzinę i zbiór wartości:}\n'))
    formula = sample(funkcjeTryg, 1)[0]
    f.write('\n$ f(x) = '+formula+'$')

def z4zad1(n):
    f.write(str('\n\\question[%s]{Rozwiąż równanie :}\n' %(n)))
    formula = sample(rownaniaTryg, 1)[0]
    f.write('\n$ '+formula+'$')
                                                                                       

def z4zad2(n):
    f.write(str('\n\\question[%s]{Sprawdź czy poniższe równanie jest zawsze prawdziwe:}\n' %(n)))
    formula = sample(rownaniaTrygTr, 1)[0]
    f.write('\n$ '+formula+'$') 
    
def z4zad3(n):
    f.write(str('\n\\question[%s]{Oblicz wykorzystując (o ile to możliwe) wzory na funkcje trygonometryczne sumy/różnicy kątów:}\n' %(n)))
    a = randrange(180)
    b = randrange(180)
#     f.write('\n$ '+sample(tryg, 1)[0]+'('+ sample([str(a), str(180-a), str(90-a)], 1)[0]+')'+sample(tryg, 1)[0]+'('+sample([str(b), str(180-b),  str(90-b)], 1)[0]+')'+sample(['+', '-'], 1)[0]+sample(tryg, 1)[0]+'('+sample([str(a), str(180-a),  str(90-a)], 1)[0]+')'+sample(tryg, 1)[0]+'('+sample([str(b), str(180-b), str(90-b)], 1)[0]+')' +'$') 
    z1 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\cos('+str(b)+'^\\circ)'+'+\\cos('+str(a)+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z2 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'+\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z3 = '\\cos('+ str(90-a)+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'+\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\cos('+str(90-b)+'^\\circ)'
    z4 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\cos('+str(b)+'^\\circ)'+'-\\cos('+str(a)+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z5 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'-\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z6 = '\\cos('+ str(90-a)+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'-\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\cos('+str(90-b)+'^\\circ)'
    z7 = '\\cos('+str(a)+'^\\circ)\\cos('+str(b)+'^\\circ)'+'+\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z8 = '\\cos('+sample([str(180+a), str(180-a)],1)[0]+'^\\circ)\\cos('+sample([str(180+b), str(180-b)],1)[0]+'^\\circ)'+'+\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z9 ='\\cos('+str(a)+'^\\circ)\\cos('+str(b)+'^\\circ)'+'+\\cos('+ str(90-a)+'^\\circ)\\cos('+str(90-b)+'^\\circ)'
    z10 = '\\cos('+str(a)+'^\\circ)\\cos('+str(b)+'^\\circ)'+'-\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z11 = '\\cos('+sample([str(180+a), str(180-a)],1)[0]+'^\\circ)\\cos('+sample([str(180+b), str(180-b)],1)[0]+'^\\circ)'+'-\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z12 ='\\cos('+str(a)+'^\\circ)\\cos('+str(b)+'^\\circ)'+'-\\cos('+ str(90-a)+'^\\circ)\\cos('+str(90-b)+'^\\circ)'
    z13 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\cos('+str(b)+'^\\circ)'+'+\\cos('+str(a)+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z14 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'+\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z15 = '\\cos('+ str(90-a)+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'+\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\cos('+str(90-b)+'^\\circ)'
    z16 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\cos('+str(b)+'^\\circ)'+'-\\cos('+str(a)+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z17 = '\\sin('+sample([str(a), str(180-a)],1)[0]+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'-\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\sin('+sample([str(b), str(180-b)],1)[0]+'^\\circ)'
    z18 = '\\cos('+ str(90-a)+'^\\circ)\\sin('+sample([str(90-b), str(90+b)],1)[0]+'^\\circ)'+'-\\sin('+sample([str(90+a), str(90-a)],1)[0]+'^\\circ)\\cos('+str(90-b)+'^\\circ)'
    a = randrange(1,12)
    b = randrange(1,12)
    z19 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\cos('+latex(pi/b)+')'+'+\\cos('+latex(pi/a)+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z20 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'+\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z21 = '\\cos('+ latex(pi/2-pi/a)+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'+\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\cos('+latex(pi/2-pi/b)+')'
    z22 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\cos('+latex(pi/b)+')'+'-\\cos('+latex(pi/a)+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z23 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'-\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z24 = '\\cos('+ latex(pi/2-pi/a)+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'-\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\cos('+latex(pi/2-pi/b)+')'
    z25 = '\\cos('+latex(pi/a)+')\\cos('+latex(pi/b)+')'+'+\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z26 = '\\cos('+sample([latex(pi+pi/a), latex(pi-pi/a)],1)[0]+')\\cos('+sample([latex(pi+pi/b), latex(pi-pi/b)],1)[0]+')'+'+\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z27 ='\\cos('+latex(pi/a)+')\\cos('+latex(pi/b)+')'+'+\\cos('+ latex(pi/2-pi/a)+')\\cos('+latex(pi/2-pi/b)+')'
    z28 = '\\cos('+latex(pi/a)+')\\cos('+latex(pi/b)+')'+'-\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z29 = '\\cos('+sample([latex(pi+pi/a), latex(pi-pi/a)],1)[0]+')\\cos('+sample([latex(pi+pi/b), latex(pi-pi/b)],1)[0]+')'+'-\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z30 ='\\cos('+latex(pi/a)+')\\cos('+latex(pi/b)+')'+'-\\cos('+ latex(pi/2-pi/a)+')\\cos('+latex(pi/2-pi/b)+')'
    z31 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\cos('+latex(pi/b)+')'+'+\\cos('+latex(pi/a)+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z32 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'+\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z33 = '\\cos('+ latex(pi/2-pi/a)+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'+\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\cos('+latex(pi/2-pi/b)+')'
    z34 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\cos('+latex(pi/b)+')'+'-\\cos('+latex(pi/a)+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z35 = '\\sin('+sample([latex(pi/a), latex(pi-pi/a)],1)[0]+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'-\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\sin('+sample([latex(pi/b), latex(pi-pi/b)],1)[0]+')'
    z36 = '\\cos('+ latex(pi/2-pi/a)+')\\sin('+sample([latex(pi/2-pi/b), latex(pi/2+pi/b)],1)[0]+')'+'-\\sin('+sample([latex(pi/2+pi/a), latex(pi/2-pi/a)],1)[0]+')\\cos('+latex(pi/2-pi/b)+')'
    f.write('\n$ '+sample([z1,z2,z3, z4,z5,z6, z7, z8, z9, z10, z11, z12, z13, z14, z15,z16, z17,z18, z19, z20,z21, z22, z23, z24, z25,z26, z27, z28, z29, z30, z31, z32, z33, z34, z35, z36],1)[0]+'$')

# ---- oryginalna komórka notebooka 7 ----


group = ['a+b+ %s'%str(randrange(10)), 'ab - a - b + %s' %str(randrange(10)), '\\frac{a+b}{%s}' %str(randrange(10)), 'a +b +ab', 'a-b-%s'%str(randrange(10)), '%s-a-b-ab'%str(randrange(10)),  'a+b+ab',  'ab - a - b + %s' %str(randrange(10)), '\\log_3(3^a +3^b)', 'a^2 - b^2', '|a|-b','|a|+b', 'a-|b|', 'a+|b|', '|a-b|', '|a+b|' ]    

group2 = ['(a_1+a_2; b_1+b_2)', '(a_1a_2-b_1b_2; a_1b_2-a_2b_1)', '(a_1b_1;a_1b_2+b_1)', '(a_1b_1; a_1b_2+a_2)', '(a_1b_1-a_2b_2; a_2b_1+a_1b_2)', '(a_1+b_2; a_2+b_1)', '(a_2b_1;a_1b_2)']

def z5zad0(n):
    f.write(str('\n\\question[%s]{Sprawdź czy zbiór $X$ z działaniem $\\odot$ jest grupą, a następnie czy jest to grupa abelowa. Podaj element neutralny i odwrotny/przeciwny tego działania.}\n' %(n)))
    f.write('$ X ='+sample(['\\ZZ', '\\NN', '\\RR', '\\QQ'],1)[0]+ '$, \\newline $a \\odot b = '+ sample(group, 1)[0]+'$')

def z5zad1(n):
    f.write(str('\n\\question[%s]{Sprawdź czy struktura ($X, \\oplus, \\odot$) jest ciałem.}\n' %(n)))
    odot = sample(group, 1)[0]
    oplus = sample(group, 1)[0]
    while(odot == oplus): 
        oplus = sample(group, 1)[0]
    f.write('$ X ='+sample(['\\ZZ', '\\NN', '\\RR', '\\QQ'],1)[0]+ '$, $\\newline a \\odot b = '+ odot+'$, $\\newline a \\oplus b = '+ oplus+'.$')
    
def z5zad2(n):
    f.write(str('\n\\question[%s]{Sprawdź czy struktura ($X, \\oplus, \\odot$) jest ciałem.}\n' %(n)))
    odot = sample(group2, 1)[0]
    oplus = sample(group2, 1)[0]
    while(odot == oplus): 
        oplus = sample(group2, 1)[0]
    f.write('$ X ='+sample(['\\ZZ^2', '\\NN^2', '\\RR^2', '\\QQ^2'],1)[0]+ '$, $\\newline  (a_1,b_1) \\odot (a_2,b_2) = '+ odot+'$, $\\newline (a_1,b_1) \\oplus (a_2,b_2) = '+ oplus+'.$')

def z5zad3(n): 
    f.write(str('\n\\question[%s]{Sprawdź czy struktura ($\\{a,b\\}, \\oplus, \\odot$) jest ciałem. Podaj (o ile istnieją) elementy neutralne i przeciwne działań.}\n' %(n)))
    f.write('\\begin{table}[h] \n \\begin{tabular}{llll} \n \\cline{1-3} \\multicolumn{1}{|l|}{$\\oplus$} & \\multicolumn{1}{l|}{a} & \\multicolumn{1}{l|}{b} & \\\  \\cline{1-3} \n \\multicolumn{1}{|l|}{a} & \\multicolumn{1}{l|}{%s} & \\multicolumn{1}{l|}{%s} &   \\\  \\cline{1-3} \\multicolumn{1}{|l|}{b} & \\multicolumn{1}{l|}{%s} & \\multicolumn{1}{l|}{%s} &   \\\  \\cline{1-3}   \n \\end{tabular} \n \\begin{tabular}{llll} \n \\cline{1-3} \\multicolumn{1}{|l|}{$\\odot$} & \\multicolumn{1}{l|}{a} & \\multicolumn{1}{l|}{b} & \\\  \\cline{1-3} \n \\multicolumn{1}{|l|}{a} & \\multicolumn{1}{l|}{%s} & \\multicolumn{1}{l|}{%s} &   \\\  \\cline{1-3} \n \\multicolumn{1}{|l|}{b} & \\multicolumn{1}{l|}{%s} & \\multicolumn{1}{l|}{%s} &   \\\  \\cline{1-3} \n \\end{tabular} \n \\end{table}' %(sample(['a', 'b'], 1)[0], sample(['a', 'b'], 1)[0], sample(['a', 'b'], 1)[0],sample(['a', 'b'], 1)[0],sample(['a', 'b'], 1)[0],sample(['a', 'b'], 1)[0],sample(['a', 'b'], 1)[0],sample(['a', 'b'], 1)[0]))
    warnings.filterwarnings("ignore", category=DeprecationWarning)

# ---- oryginalna komórka notebooka 8 ----
lZesp = ['1-i', '%s' %str(randrange(-10,10)), '-3+i\\sqrt{3}', '10i', '-2\\sqrt{3} - 6i', '%s i' %str(randrange(-10,10)), '1+i', '-3-3i', '\\sqrt{2}-\\sqrt{2}i', '\\sqrt{3} +i', '\\frac{1}{2} - \\frac{\\sqrt{3}}{2} i','\\frac{1}{2} + \\frac{\\sqrt{3}}{2} i', '4+7i', '7 - 11i', '1+\\sqrt{3}i', '3+3\\sqrt{3}i', '-4\\sqrt{3}-4i', '3-4i', '\\frac{1+i}{i}', '2\\sqrt{6}-2\\sqrt{3}i', '-6 +12i', '\\frac{5}{4+3i}', '-12+5i' ]
ListZadZesp = ['Ile wynosi $\\frac{1}{x^2 - x}$, jesli $x = \\frac{1-i\\sqrt{3}}{2}$?', 'Niech $a = \\frac{(2+i)^2}{3+i}$. Znajdz $1+ \\frac{1}{a}$.']
def zZesp(n): 
    x = ListZadZesp[randrange(len(ListZadZesp))]
    f.write(str('\n\\question[%s]{%s}\n' %(n, x)))



    
def z6zad0(n):
    f.write(str('\n\\question[%s]{Zapisz podane liczby zespolone w postaci trygonometrycznej i wykładniczej.}\n' %(n)))
    # a = randrange(-10, 10)+ randrange(-10, 10)*I
    # b = randrange(-10, 10)+ randrange(-10, 10)*I
    # c = randrange(-10, 10)+ randrange(-10, 10)*I
    # f.write('1.$('+str(a).replace('I', 'i').replace('*', '')+')$')
    # f.write('\n \\newline 2.$('+str(b).replace('I', 'i').replace('*', '')+')$')
    # f.write('\n \\newline 3.$('+str(c).replace('I', 'i').replace('*', '')+')$')
    f.write('1.$'+str(lZesp[randrange(len(lZesp))])+'$')
    f.write('\n \\newline 2.$'+str(lZesp[randrange(len(lZesp))])+'$')
    f.write('\n \\newline 3.$'+str(lZesp[randrange(len(lZesp))])+'$')

def z6zad1(n):
    f.write(str('\n\\question[%s]{Zapisz sprzężenia liczb zespolonych.}\n' %(n)))
    # a = randrange(-10, 10)+ randrange(-10, 10)*I
    # b = randrange(-10, 10)+ randrange(-10, 10)*I
    # c = randrange(-10, 10)+ randrange(-10, 10)*I
    # f.write('1.$('+str(a).replace('I', 'i').replace('*', '')+')$')
    # f.write('\n \\newline 2.$('+str(b).replace('I', 'i').replace('*', '')+')$')
    # f.write('\n \\newline 3.$('+str(c).replace('I', 'i').replace('*', '')+')$')
    f.write('1.$'+str(lZesp[randrange(len(lZesp))])+'$')
    f.write('\n \\newline 2.$'+str(lZesp[randrange(len(lZesp))])+'$')
    f.write('\n \\newline 3.$'+str(lZesp[randrange(len(lZesp))])+'$')
    
    
def z6zad2(n):
    f.write(str('\n\\question[%s]{Wykonaj następujące działania na liczbach zespolonych w postaci algebraicznej. Wynik zapisz w postaci algebraicznej:}\n' %(n)))
    a = randrange(-10, 10)+ randrange(-10, 10)*I
    b = randrange(-10, 10)+ randrange(-10, 10)*I
    f.write('1.$('+str(a).replace('I', 'i').replace('*', '')+')+('+str(b).replace('I', 'i').replace('*', '')+')$')
    f.write('\n \\newline 2.$('+str(a).replace('I', 'i').replace('*', '')+')-('+str(b).replace('I', 'i').replace('*', '')+')$')
    f.write('\n \\newline 3.$('+str(a).replace('I', 'i').replace('*', '')+'):('+str(b).replace('I', 'i').replace('*', '')+')$')
    f.write('\n \\newline 4.$('+str(a).replace('I', 'i').replace('*', '')+')\\cdot('+str(b).replace('I', 'i').replace('*', '')+')$')

def z6zad3(n):
    f.write(str('\n\\question[%s]{Wykonaj następujące działania na liczbach zespolonych w postaci wykładniczej. Wynik zapisz w postaci wykładniczej:}\n' %(n)))
    a = str(lZesp[randrange(len(lZesp))])
    b = str(lZesp[randrange(len(lZesp))])
    f.write('1.$('+str(a).replace('I', 'i').replace('*', '')+')+('+str(b).replace('I', 'i').replace('*', '')+')$')
    f.write('\n \\newline 2.$('+str(a).replace('I', 'i').replace('*', '')+')-('+str(b).replace('I', 'i').replace('*', '')+')$')
    f.write('\n \\newline 3.$('+str(a).replace('I', 'i').replace('*', '')+'):('+str(b).replace('I', 'i').replace('*', '')+')$')
    f.write('\n \\newline 4.$('+str(a).replace('I', 'i').replace('*', '')+')\\cdot('+str(b).replace('I', 'i').replace('*', '')+')$')

def z6zad4(n):
    f.write(str('\n\\question[%s]{Wykonaj następujące działania:}\n' %(n)))
    a = str(lZesp[randrange(len(lZesp))])
    b = str(lZesp[randrange(len(lZesp))])
    f.write('1.$('+str(a).replace('I', 'i').replace('*', '')+')^{'+str(randrange(-10, 10))+'}$')
    f.write('\n \\newline 2.$\sqrt['+str(randrange(1,10))+']{'+str(b).replace('I', 'i').replace('*', '')+'}$')
    
def z6zad5(n):
    f.write(str('\n\\question[%s]{Dane są liczby zespolone:}\n' %(n)))
    a = randrange(-10, 10)+ randrange(-10, 10)*I
    b = randrange(-10, 10)+ randrange(-10, 10)*I
    c = randrange(-10, 10)+ randrange(-10, 10)*I
    f.write('$z_1 ='+str(a).replace('I', 'i').replace('*', '')+'$')
    f.write('\n \\newline $z_2 ='+str(b).replace('I', 'i').replace('*', '')+'$')
    f.write('\n \\newline $z_3 ='+str(c).replace('I', 'i').replace('*', '')+'$.')
    f.write('\n \\newline Oblicz:')
    f.write('\n \\newline a)  $Re(%s z_1+i \\overline{z_2})$' %str(randrange(-5,5)))
    f.write('\n \\newline b)  $Im(z_2z_3)$')
    f.write('\n \\newline c)  $|z_2z_1\\overline{z_3}|$')

# ---- oryginalna komórka notebooka 9 ----

RownaniaZesp = ['z^{%s} = %s'%(str(randrange(-10,10)),str(randrange(-10,10))), 'z^{%s} = i ' %(str(randrange(-10,10))), '%s z^2 +( %s z)+ (%s) = 0'%(str(randrange(-10,10)),str(randrange(-10,10)), str(randrange(-10,10))), 'x^2 + (%s+i)x +(%s +(%s i)) = 0 '%(str(randrange(-10,10)),str(randrange(-10,10)),str(randrange(-10,10))), 'z^2 = \\overline{z}', 'z^2 +3\\overline{z} = 0', '%s z+(1+i)\\overline{z} = 1-(%s) i' %(str(randrange(-10,10)),str(randrange(-10,10))), '\\frac{z+ 1}{\\overline{z} -1} = -1', '(i- (%s))z = %s + i -z' %(str(randrange(-10,10)),str(randrange(-10,10))), '\\frac{1-3i}{3z+2i}  = \\frac{2i-3}{5-2iz}', 'z^2 + (%s iz) +(%s) = 0' %(str(randrange(-10,10)), str(randrange(-10,10))),  'z^2i+ (%s z) +(%s) = 0' %(str(randrange(-10,10)),str(randrange(-10,10))), '(3-2i)\\overline{z}+5iz +3-4i = 0', 'z^4 +(4-i)z^2-4i = 0', 'z^4 - (i-\\sqrt{3})z = 0', 'z^4 = -2 +2i', '3 \\overline{z} - 2z = %s + (%si)' %(str(randrange(-10,10)), str(randrange(-10,10))), 'z^2 = 2Re(iz)', 'z^2 = 4\\overline{z}', '(z+(%s))^2= (\\overline{z}+(%s))^2' %(str(randrange(-10,10)), str(randrange(-10,10))), '\\overline{z-i}= z-1', '\\frac{4}{z}= \\overline{z}', '(\\overline{z})^6 = 4|z^2|', '|z|^2z = -(\\overline{z})^3', 'z \\overline{z}+(z-\\overline{z}) = %s +%si' %( str(randrange(-10,10)),  str(randrange(-10,10))), 'z^7-z^4i+z^3-i = 0', 'z^6-z^4+4z^2-4=0','z^3+z^2+z+1=0', 'z^2+81 = 0', '4z^2+9 = 0', 'z^6=64', 'z^3 = -2+2i', 'z^4=-i', 'z^4 = (1+i)^8', 'z^4=28+96i', 'z^4 = (1+\\sqrt{3}i)^8', 'z^4 = 8+8\\sqrt{3}i', 'z^6=(1+2i)^6', 'z^3= 4\\sqrt{2}(1+i)', '(z+1)^3=(z-1)^3', '(2z+1)^4=(z-2)^4', 'z^5+z^4+z^3+z^2+z+1=0', 'z^2-2z+2=0' ]
RownaniaZesp2 = ['|z +%s +%s i| %s %s'%(str(randrange(1,4)),str(randrange(1,4)),str(sample(['\\leq', '\\geq', '<', '>', '='],1)[0]), str(randrange(-3,3))), '|z -%s +%s i| %s %s'%(str(randrange(1,4)),str(randrange(1,4)),str(sample(['\\leq', '\\geq', '<', '>', '='],1)[0]), str(randrange(-3,3))), '|z +%s -%s i| %s %s'%(str(randrange(1,4)),str(randrange(1,4)),str(sample(['\\leq', '\\geq', '<', '>', '='],1)[0]), str(randrange(-3,3))), '|z -%s -%s i| %s %s'%(str(randrange(1,4)),str(randrange(1,4)),str(sample(['\\leq', '\\geq', '<', '>', '='],1)[0]), str(randrange(-3,3)))]
Wielo= ['w(x) = x^4+2x^3+5x^2+6x+6, x_1 = -1 +i', 'w(x) = x^5-5x^4+18x^3-18x^2+17x-13, x_1 = 2-3i, x_2 = i', 'w(x) = x^3-3\\sqrt{2}x^2+7x-3\\sqrt{2}, x_1 = \sqrt{2}+i', 'w(x)= x^4-2x^3+7x^2+6x-30, x_1 = 1-3i', 'w(x)=x^4-6x^3+18x^2-30x+25, x_1 = 2+i', 'w(x)=x^6-2x^5+5x^4-6x^3+8x^2-4x+4, x_1=i, x_2 = -\\sqrt{2}i', 'w(x)=x^6-6x^5+18x^4-28x^3+31x^2-22x+14, x_1 = 1-i, x_2= 2- \\sqrt{3}i', 'w(x)=x^4+6x^3+18x^2+30x+25, x_1 = -2+i', 'w(x)=x^3-5x^2+16x-30, x_0=1+3i', 'w(x)=x^4+ix^3+2x^2+3ix - 3, x_1 = \\sqrt{3}i', 'w(x)= x^4-2x^3-2x+2, x_1=-i']
WieloBez = ['2x^3-9x^2+14x-5', 'x^2-3x+3+i', 'x^2+3x+3-i', 'x^2+(2i-1)x+1+5i', 'x^2-(5+i)x+8+i', ]
def z7zad0(n):
    f.write(str('\n\\question[%s]{Znaleźć liczby rzeczywiste $x,y$ spełniające podane równanie:}\n' %(n)))
    a = randrange(-10, 10)+ randrange(-10, 10)*I
    b = randrange(-10, 10)+ randrange(-10, 10)*I
    c = randrange(-10, 10)+ randrange(-10, 10)*I
    f.write(' \n $x('+str(a).replace('I', 'i').replace('*', '')+')+y('+str(b).replace('I', 'i').replace('*', '')+ ') ='+ str(c).replace('I', 'i').replace('*', '')+' $')

def z7zad1(n):
    f.write(str('\n\\question[%s]{Znaleźć liczby rzeczywiste $x,y$ spełniające podane równanie:}\n' %(n)))
    a = randrange(-10, 10)+ randrange(-10, 10)*I
    b = randrange(-10, 10)+ randrange(-10, 10)*I
    c = randrange(-10, 10)+ randrange(-10, 10)*I
    f.write(' \n $('+ '%sx -%s i' %(str(randrange(-10, 10)), str(randrange(-10, 10))) +')+('+str(b).replace('I', 'iy').replace('*', '')+ ') ='+ str(c).replace('I', 'i').replace('*', '')+' $')
    
def z7zad2(n):
    f.write(str('\n\\question[%s]{Znaleźć liczby rzeczywiste $x,y$ spełniające podane równanie:}\n' %(n)))
    a = randrange(-10, 10)+ randrange(-10, 10)*I
    b = randrange(-10, 10)+ randrange(-10, 10)*I
    c = randrange(-10, 10)+ randrange(-10, 10)*I
    f.write(' \n $\\frac{x}{('+str(a).replace('I', 'i').replace('*', '')+')}+ \\frac{y}{('+str(b).replace('I', 'i').replace('*', '')+ ')} ='+ str(c).replace('I', 'i').replace('*', '')+' $')

def z7zad3(n):
    f.write(str('\n\\question[%s]{Rozwiąż w dziedzinie zespolonej równanie. Wyznaczone rozwiązanie przedstawić na płaszczyźnie zespolonej.}\n' %(n)))
    f.write('$'+sample(RownaniaZesp, 1)[0]+'$')

def z7zad5(n):
    f.write(str('\n\\question[%s]{Wyznacz i zaznzacz na płaszczyźnie zespolonej zbiór wszystkich liczb zespolonych $z$ spełniających warunek:}\n' %(n)))
    f.write('$'+sample(RownaniaZesp2, 1)[0]+'$')

def z7zad4(n):
    f.write(str('\n\\question[%s]{Wyznacz pozostałe pierwiastki wielomianu $w(z)$ znając niektóre z jego pierwiastków: }\n' %(n)))
    f.write('$'+sample([sample(Wielo, 1)[0]],1)[0]+'$')
#     a = randrange(-10, 10)+ randrange(-10, 10)*I
#     b = randrange(-10, 10)+ randrange(-10, 10)*I
#     c = randrange(-10, 10)+ randrange(-10, 10)*I
#     d = randrange(-10, 10)+ randrange(-10, 10)*I
#     C.<x> = PolynomialRing(CC)
#     wiel = C((x-a)*(x-b)*(x-c)*(x-d))
#     f.write('$'+sample([sample(Wielo, 1)[0], 'w(x)='+str(wiel).replace('I', 'i').replace('*', '').replace('.00000000000', '')+', x_1='+str(a).replace('I', 'i').replace('*', '')],1)[0]+'$')
#     g.write('Wszystkie pierwiastki wielomianu:'+str(a).replace('I', 'i').replace('*', '')+str(b).replace('I', 'i').replace('*', '')+str(c).replace('I', 'i').replace('*', '')+str(d).replace('I', 'i').replace('*', ''))

def z7zad6(n):
    f.write(str('\n\\question[%s]{Wyznacz pierwiastki wielomianu $w(z)$: }\n' %(n)))
    f.write('$ w(x) = '+sample([sample(WieloBez, 1)[0]],1)[0]+'$')

# ---- oryginalna komórka notebooka 12 ----

def matrixLatex(a):
    a = latex(a).replace('\\left(\\begin{array}', '\\left[\\begin{array}').replace('\\end{array}\\right)', '\\end{array}\\right]')
    return a

def z8zad0(n):
    f.write(str('\n\\question[%s]{Oblicz:}\n' %(n)))
    a = matrix(ZZ, 3,4 ,[ randrange(-7,7) for _ in range(3*4) ] )
    b = matrix(ZZ, 4,3 ,[ randrange(-7,7) for _ in range(3*4) ] )
    c = matrix(ZZ, 3,4 ,[ randrange(-7,7) for _ in range(3*4) ] )
    d = matrix(ZZ, 4,3 ,[ randrange(-7,7) for _ in range(3*4) ] )
    f.write('$A ='+matrixLatex(a)+'+'+matrixLatex(c)+'$')
    f.write('\n \\newline $B ='+matrixLatex(b)+'-'+matrixLatex(d)+'$')
    g.write('1.$A = '+ matrixLatex(a+c)+'B = '+matrixLatex(b-d)+'$')
    
def z8zad1(n):
    f.write(str('\n\\question[%s]{Oblicz:}\n' %(n)))
    a = randrange(-10,10)
    b = randrange(1,10)
    c = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(3*3) ] )
    d = matrix(ZZ, 2,3 ,[ randrange(-7,7) for _ in range(2*3) ] )
    f.write('$A ='+str(a)+matrixLatex(c)+'$')
    f.write('\n \\newline $B =\\frac{1}{'+str(b)+'}'+matrixLatex(d)+'$')
    g.write('2.$A = '+ matrixLatex(a*c)+'B = '+matrixLatex((1/b)*d)+'$')
    
def z8zad2(n):
    f.write(str('\n\\question[%s]{Oblicz:}\n' %(n)))
    a = matrix(ZZ, 3,2 ,[ randrange(-7,7) for _ in range(3*2) ] )
    c = matrix(ZZ, 3,2 ,[ randrange(-7,7) for _ in range(3*2) ] )
    f.write('$A ='+matrixLatex(a)+'^T \\cdot'+matrixLatex(c)+'$')
    g.write('3.$A = '+ matrixLatex(a.transpose()*c)+'$')
    a = matrix(ZZ, 3,2 ,[ randrange(-7,7) for _ in range(3*2) ] )
    c = matrix(ZZ, 3,2 ,[ randrange(-7,7) for _ in range(3*2) ] )
    f.write('\n \\newline $B ='+matrixLatex(c)+'\\cdot'+matrixLatex(a)+'^T$')
    g.write('$B = '+matrixLatex(c*a.transpose())+'$')

def z8zad3(n):
    f.write(str('\n\\question[%s]{Oblicz wyznacznik poniższych macierzy:}\n' %(n)))
    a = matrix(ZZ, 2,2 ,[ randrange(-7,7) for _ in range(2*2) ] )
    c = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(3*3) ] )
    f.write(' $A ='+matrixLatex(a)+'^2$')
    f.write('\n \\newline $B ='+matrixLatex(c)+'$')
    g.write('4.$|A| = '+ str(det(a))+'|B| = '+str(det(c))+'$')
    
def z8zad4(n):
    f.write(str('\n\\question[%s]{Rozwiąż równanie:}\n' %(n)))
    a = matrix(ZZ, 2,3 ,[ randrange(-7,7) for _ in range(2*3) ] )
    b = matrix(ZZ, 3,2 ,[ randrange(-7,7) for _ in range(3*2) ] )
    c = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(3*3) ] )
    d = randrange(2,7)
    f.write(' $'+matrixLatex(c)+'='+matrixLatex(b)+'\\cdot'+matrixLatex(a)+'+ %s X$'%str(d))
    g.write('5.$x = '+matrixLatex(1/d*(c-b*a))+'$')

# ---- oryginalna komórka notebooka 13 ----

def random(a, b):
    c = randrange(a,b)
    while(c==0):
        c = randrange(a,b)
    return c

def matrixLatex(a):
    a = latex(a).replace('\\left(\\begin{array}', '\\left[\\begin{array}').replace('\\end{array}\\right)', '\\end{array}\\right]')
    return a

def z9zad0(n):
    f.write(str('\n\\question[%s]{Rozwiąż poniższy układ równań:}\n' %(n)))
    a = matrix(ZZ, 2,2 ,[ randrange(-7,7) for _ in range(4) ] )
    b = matrix(ZZ, 2,2 ,[ randrange(-7,7) for _ in range(4) ] )
    c = random(-5, 5)
    d = random(-5, 5)
    while(c ==d):
        d = random(-5, 5)
    f.write('$\\begin{cases} X +%s Y ='%c+matrixLatex(a)+'\n \\\ X +%s Y =' %d+matrixLatex(b)+ '\\end{cases}$')
    
def z9zad1(n):
    f.write(str('\n\\question[%s]{Oblicz:}\n' %(n)))
    a = matrix(ZZ, 2,2 ,[ randrange(-7,7) for _ in range(4) ] )
    c = random(-7, 7)
    d = random(-7, 7)
    while(c ==d):
        d = random(-7, 7)
    e = random(-7, 7)
    while(e ==d or e ==c):
        e = random(-7, 7)
    f.write('$ %sA +(%sA^2) +(%s A^3) $'%(str(c), str(d), str(e)))
    f.write(' dla $ A ='+ matrixLatex(a)+'$')
    g.write('2.$x = '+matrixLatex(c*a+d*a^2+e*a^3)+'$')
    
def z9zad2(n):
    f.write(str('\n\\question[%s]{Oblicz wyznacznik poniższej macierzy stosując metodę rozwinięcia Laplace’a:}\n' %(n)))
    a = matrix(ZZ, 4,4 ,[ randrange(-7,7) for _ in range(4*4) ] )
    f.write(' $A ='+matrixLatex(a)+'$')
    g.write('3.$x = '+str(det(a))+'$')
    
def z9zad3(n):
    f.write(str('\n\\question[%s]{Oblicz wyznacznik poniższej macierzy stosując przekształcenia elementarne:}\n' %(n)))
    a = matrix(ZZ, 4,4 ,[ randrange(-7,7) for _ in range(4*4) ] )
    f.write(' $A ='+matrixLatex(a)+'$')
    g.write('4.$x = '+str(det(a))+'$')
    
def z9zad4(n):
    f.write(str('\n\\question[%s]{Podaj rząd macierzy A:}\n' %(n)))
    a = matrix(ZZ, 4,4 ,[ randrange(-7,7) for _ in range(4*4) ] )
    f.write(' $A ='+matrixLatex(a)+'$')
    g.write('5.$x = '+str(rank(a))+'$')
    
def z9zad5(n):
    f.write(str('\n\\question[%s]{Oblicz rozwiązanie równania AX = I:}\n' %(n)))
    a = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    f.write(' $A ='+matrixLatex(a)+'$')
#     if (a.is_nonsingular() == true):
#         g.write('6.$x = '+matrixLatex(a^(-1))+'$')
    
def z9zad6(n):
    f.write(str('\n\\question[%s]{Rozwiąż równanie:}\n' %(n)))
    a = matrix(ZZ, 2,2 ,[ randrange(-7,7) for _ in range(2*2) ] )
    b = matrix(ZZ, 2,2 ,[ randrange(-7,7) for _ in range(2*2) ] )
    d = randrange(2,7)
    f.write(' $%s X' %str(d) +'+' +matrixLatex(a)+'='+matrixLatex(b)+'\cdot X$')

def z9zad7(n):
    f.write(str('\n\\question[%s]{Podaj rząd macierzy A:}\n' %(n)))
    a = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    f.write(' $A ='+matrixLatex(a)+'$')
    g.write('5.$x = '+str(rank(a))+'$')

# ---- oryginalna komórka notebooka 14 ----

def random(a, b):
    c = randrange(a,b)
    while(c==0):
        c = randrange(a,b)
    return c

def matrixLatex(a):
    a = latex(a).replace('\\left(\\begin{array}', '\\left[\\begin{array}').replace('\\end{array}\\right)', '\\end{array}\\right]')
    return a

def systemLatex(s):
    x = '\\begin{cases} '
    for i in range(len(s)):
        x = x+latex(s[i])+'\\\ '
    x = x+ '\\end{cases} '
    return x

def z10zad0(n):
    f.write(str('\n\\question[%s]{Rozwiąż metodą macierzową poniższy układ równań:}\n' %(n)))
    A = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([var("x_{}".format(i)) for i in [1..3]])
    system = [A[i]*X==Y[i] for i in range(len(Y))]
    f.write('$'+systemLatex(system)+'$')
    g.write('\n \\newline %s.$' %str(n)+latex(solve(system, *X))+'$')

def z10zad1(n):
    f.write(str('\n\\question[%s]{Rozwiąż metodą wyznacznikową poniższy układ równań:}\n' %(n)))
    A = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([var("x_{}".format(i)) for i in [1..3]])
    system = [A[i]*X==Y[i] for i in range(len(Y))]
    f.write('$'+systemLatex(system)+'$')
    g.write('\n \\newline %s.$' %str(n)+latex(solve(system, *X))+'$')

def z10zad2(n):
    f.write(str('\n\\question[%s]{Rozwiąż metodą Gaussa poniższy układ równań:}\n' %(n)))
    A = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([var("x_{}".format(i)) for i in [1..3]])
    system = [A[i]*X==Y[i] for i in range(len(Y))]
    f.write('$'+systemLatex(system)+'$')
    g.write('\n \\newline %s.$' %str(n)+latex(solve(system, *X))+'$')
    
def z10zad3(n):
    f.write(str('\n\\question[%s]{Korzystając z tw. Kroneckera-Capelliego zbadaj liczbę rozwiązań poniższego układu równań:}\n' %(n)))
    A = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    a = randrange(-7,7)
    B = matrix(ZZ, 3,3 ,[ A[0], a*A[0], A[2] ] )
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([Y[0], a*Y[0], Y[2]])
    X = vector([var("x_{}".format(i)) for i in [1..3]])
    A = sample([A,B], 1)[0]
    Y = sample([Y,Z], 1)[0]
    system = [A[i]*X==Y[i] for i in range(len(Y))]
    f.write('$'+systemLatex(system)+'$')
    g.write('\n \\newline %s.$' %str(n)+latex(solve(system, *X))+'$')


def z10zad4(n):
    f.write(str('\n\\question[%s]{Zbadaj liczbę rozwiązań poniższego układu równań, jeśli układ jest ozanczony to rozwiąż go dowolną metodą:}\n' %(n)))
    A = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    a = randrange(-7,7)
    B = matrix(ZZ, 3,3 ,[ A[0], a*A[0], A[2] ] )
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([Y[0], a*Y[0], Y[2]])
    X = vector([var("x_{}".format(i)) for i in [1..3]])
    A = sample([A,B], 1)[0]
    Y = sample([Y,Z], 1)[0]
    system = [A[i]*X==Y[i] for i in range(len(Y))]
    f.write('$'+systemLatex(system)+'$')
    g.write('\n \\newline %s.$' %str(n)+latex(solve(system, *X))+'$')

# ---- oryginalna komórka notebooka 15 ----

przestLin = ['zbiór wszystkich macierzy z działaniem dodawania macierzy i mnożeniem macierzy przez liczbę nad ciałem liczb rzeczywistych', 'zbiór postaci $\\{\\left[\\begin{array}{rr}1 & a \\\ b & c \\end{array}\\right] :a,b,c \in \\RR\\} $z działaniem dodawania macierzy i mnożeniem macierzy przez liczbę nad ciałem liczb rzeczywistych', 'zbiór postaci $\\{\\left[\\begin{array}{rr}0 & a \\\ b & c \\end{array}\\right] :a,b,c \in \\RR\\} $z działaniem dodawania macierzy i mnożeniem macierzy przez liczbę nad ciałem liczb rzeczywistych', 'zbiór wszystkich wielomianów nad ciałem liczb rzeczywistych stopnia nie wyzszego niz 1 z działaniem dodawania wielomianów i mnozeniem wielomianu przez liczbę nad ciałem liczb rzeczywistych', 'zbiór wszystkich macierzy z działaniem mnożeniem macierzy i mnożeniem macierzy przez liczbę nad ciałem liczb rzeczywistych', 'zbiór postaci $\\{\\left[\\begin{array}{rr}1 & a \\\ b & c \\end{array}\\right] :a,b,c \in \\RR\\} $z działaniem mnożeniem macierzy i mnożeniem macierzy przez liczbę nad ciałem liczb rzeczywistych', 'zbiór postaci $\\{\\left[\\begin{array}{rr}0 & a \\\ b & c \\end{array}\\right] :a,b,c \in \\RR\\} $z działaniem mnożeniem macierzy i mnożeniem macierzy przez liczbę nad ciałem liczb rzeczywistych', 'zbiór \\CC z działaniem dodawania liczb zespolonych oraz mnożenia przez liczbę rzeczywistą', 'zbiór złożony tylko z jednego elementu (wektora zerowego) $\\{0\\}$ z działaniem dodwania wektrów i mnożenia przez liczbę','zbiór wszystkich wielomianów nad ciałem liczb rzeczywistych stopnia nie wyzszego niz $n$ z działaniem dodawania wielomianów i mnozeniem wielomianu przez liczbę nad ciałem liczb rzeczywistych' ]

def random(a, b):
    c = randrange(a,b)
    while(c==0):
        c = randrange(a,b)
    return c

def matrixLatex(a):
    a = latex(a).replace('\\left(\\begin{array}', '\\left[\\begin{array}').replace('\\end{array}\\right)', '\\end{array}\\right]')
    return a

# def systemLatex(s):
#     x = '\\begin{cases} '
#     for i in range(len(s)):
#         x = x+latex(s[i])+'\\\ '
#     x = x+ '\\end{cases} '
#     return x

def z11zad0(n):
    f.write(str('\n\\question[%s]{Sprawdź czy jest przestrzenią liniową:}\n' %(n)))
    f.write(sample(przestLin, 1)[0])

def z11zad1(n):
    a = randrange(-7,7)
    b = randrange(-7,7)
    f.write(str('\n\\question[%s]{Oblicz $%s\\vv{v} +(%s \\vv{z})$ i sprawdź czy wektory $\\vv{v}$ i $\\vv{z}$ są liniowo niezależne:}\n' %(n, a,b )))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = Rational((randrange(-7,7)/randrange(1,7)))*Y
    X = sample([X,Z], 1)[0]
    f.write('$ \\vv{v}= '+matrixLatex(Y)+'$')
    f.write('\n \\newline  $ \\vv{z}= '+matrixLatex(X)+'$')
    g.write('\n \\newline %s.$' %str(n)+str(X!=Z)+matrixLatex(a*Y+b*X)+'$')
    
def z11zad2(n):
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    f.write(str('\n\\question[%s]{Przedstaw wektor $\\vv{v}$ jako liniową kombinacją wektorów $\\vv{v}_1$, $\\vv{v}_2$ i $\\vv{v}_3$. }\n' %(n )))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    V = a*Y+b*X+c*Z
    f.write('$ \\vv{v}_1= '+matrixLatex(Y)+'$')
    f.write('\n \\newline $\\vv{v}_2= '+matrixLatex(X)+'$')
    f.write('\n \\newline $ \\vv{v}_3= '+matrixLatex(Z)+'$')
    f.write('\n \\newline $ \\vv{v}= '+matrixLatex(V)+'$')
    g.write('\n \\newline %s.$' %str(n)+str(a)+'v_1'+str(b)+'v_2'+str(c)+'v_3$')
    
def z11zad3(n):
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    f.write(str('\n\\question[%s]{Sprawdź czy wektory $\\vv{v}_1$, $\\vv{v}_2$ i $\\vv{v}_3$ są niezależne liniowo, jeśli nie to określ ich zależność. }\n' %(n )))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    V = a*Y+b*X
    Z = sample([V,Z],1)[0]
    f.write('$ \\vv{v}_1= '+matrixLatex(Y)+'$')
    f.write('\n \\newline $ \\vv{v}_2= '+matrixLatex(X)+'$')
    f.write('\n \\newline $ \\vv{v}_3= '+matrixLatex(Z)+'$')
    g.write('\n \\newline %s.$' %str(n)+str(Z!=V)+str(a)+'v_1'+str(b)+'v_2$')
    
def z11zad4(n):
    R.<x> = PolynomialRing(QQ)
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    f.write(str('\n\\question[%s]{Sprawdź czy wielomiany $w_1$, $w_2$ i $w_3$ są niezależne liniowo, jeśli nie to określ ich zależność. }\n' %(n )))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    V = a*Y+b*X
    Z = sample([V,Z],1)[0]
    f.write('$ w_1= '+latex(R(list(Y)))+'$')
    f.write('\n \\newline $ w_2= '+latex(R(list(X)))+'$')
    f.write('\n \\newline $ w_3= '+latex(R(list(Z)))+'$')
    g.write('\n \\newline %s.$' %str(n)+str(Z!=V)+str(a)+'w_1'+str(b)+'w_2$')

# ---- oryginalna komórka notebooka 16 ----




def matrixLatex(a):
    a = latex(a).replace('\\left(', '\\left[').replace('\\right)', '\\right]')
    return a

def z12zad0(n):
    f.write(str('\n\\question[%s]{Czy poniższy układ wektorów może być bazą :}\n' %(n)))
    Y = list([ randrange(-7,7) for _ in range(3) ] )
    X = list([ randrange(-7,7) for _ in range(3) ] )
    Z = list([ randrange(-7,7) for _ in range(3) ] )
    baza = ['$[1,0,0], [1,0,1],[0,0,1]$ w $\\RR^3$', '$[%s, %s]$ w $\\RR^2$'%(randrange(-7,7),randrange(-7,7)), '$[0]$ w $\\RR^1$','$'+matrixLatex(X)+','+matrixLatex(Y)+','+matrixLatex(Z)+'$ w $\\RR^3$', '$[1,0,0], [0,1,1],[0,0,1]$ w $\\RR^3$', '$[\\sqrt{2}, 0,0,0], [0,0,0, \\sqrt{2}],[0,0,\\sqrt{2}, 0], [0,\\sqrt{2}, 0, 0]$ w $\\RR^4$'  ]
    f.write(sample(baza, 1)[0])
    
def z12zad1(n):
    f.write(str('\n\\question[%s]{Dla jakiej wartości parametru $m$ wektory $\\vv{v}_1$, $\\vv{v}_2$ i $\\vv{v}_3$ są zależne liniowo:}\n' %(n)))
    x = var('m')
    Y = list([ randrange(-7,7) for _ in range(3) ] )
    X = list([ randrange(-7,7) for _ in range(3) ] )
    Z = list([ randrange(-7,7) for _ in range(3) ] )
    Y[randrange(0,2)] = randrange(-7,7)*x+(randrange(-7,7))
    X[randrange(0,2)] = randrange(-7,7)*x+(randrange(-7,7))
    f.write('$ \\vv{v}_1= '+matrixLatex(Y)+'$')
    f.write('\n \\newline $ \\vv{v}_2= '+matrixLatex(X)+'$')
    f.write('\n \\newline $ \\vv{v}_3= '+matrixLatex(Z)+'$')
    g.write('\n \\newline %s.' %str(n)+str(solve(Y[0]*X[1]*Z[2]+X[0]*Z[1]*Y[2]+Y[1]*X[2]*Z[0]-Z[0]*X[1]*Y[2]-Z[1]*X[2]*Y[0]-Y[1]*X[0]*Z[2], var('m')))+'v2')


def z12zad2(n):
    f.write(str('\n\\question[%s]{Sprawdź czy wektory $\\vv{v}_1$, $\\vv{v}_2$ i $\\vv{v}_3$ tworzą bazę w $B= (\\vv{v}_1, \\vv{v}_2,\\vv{v}_3)$ w przestrzeni $\\RR^3$. Jeżeli tak, to wyznacz współrzędne wektora $\\vv{v}$ w bazie $B$.}\n' %(n)))    
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    V = a*Y+b*X+c*Z
    f.write('$ \\vv{v}_1= '+matrixLatex(Y)+'$')
    f.write('\n \\newline $\\vv{v}_2= '+matrixLatex(X)+'$')
    f.write('\n \\newline $ \\vv{v}_3= '+matrixLatex(Z)+'$')
    f.write('\n \\newline $ \\vv{v}= '+matrixLatex(V)+'$')
    g.write('\n \\newline %s.$' %str(n)+str(a)+'v_1'+str(b)+'v_2'+str(c)+'v_3$')
    
def z12zad3(n):
    f.write(str('\n\\question[%s]{Określ wymiar i podaj przykładową bazę podprzestrzeni  $Lin(\\vv{v}_1,\\vv{v}_2, \\vv{v}_3, \\vv{v}_4, \\vv{v}_5)$.}\n' %(n)))    
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    V = randrange(-7,7)*Y+randrange(-7,7)*X+randrange(-7,7)*Z
    W = randrange(-7,7)*Y+randrange(-7,7)*X+randrange(-7,7)*Z
    f.write('$ \\vv{v}_1= '+matrixLatex(Y)+'$')
    f.write('\n \\newline $\\vv{v}_2= '+matrixLatex(X)+'$')
    f.write('\n \\newline $ \\vv{v}_3= '+matrixLatex(Z)+'$')
    f.write('\n \\newline $ \\vv{v}_4= '+matrixLatex(V)+'$')
    f.write('\n \\newline $ \\vv{v}_5= '+matrixLatex(W)+'$')

    
    
def z12zad4(n):
    f.write(str('\n\\question[%s]{Określ wymiar powłoki liniowej rozpiętej na wektorach $\\vv{v}_1,\\vv{v}_2, \\vv{v}_3, \\vv{v}_4 $.}\n' %(n)))    
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    V = randrange(-7,7)*Y+randrange(-7,7)*X
    W = randrange(-7,7)*Y+randrange(-7,7)*X
    f.write('$ \\vv{v}_1= '+matrixLatex(Y)+'$')
    f.write('\n \\newline $\\vv{v}_2= '+matrixLatex(X)+'$')
    f.write('\n \\newline $ \\vv{v}_4= '+matrixLatex(V)+'$')
    f.write('\n \\newline $ \\vv{v}_5= '+matrixLatex(W)+'$') 
    
def z12zad5(n):
    R.<x> = PolynomialRing(QQ)
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    f.write(str('\n\\question[%s]{Sprawdź czy wielomiany ${w}_1, {w}_2, {w}_3$ tworzą bazę w $\\RR_3[x]$. Jeśli tak, to przedstaw wielomian $\\vv{w}$ jako kombinację liniową wielomianów ${w}_1, {w}_2, {w}_3$ }\n' %(n)))    
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    V = randrange(-7,7)*Y+randrange(-7,7)*X
    K = a*Y+b*X
    Z = sample([V,Z],1)[0]
    f.write('$ w_1= '+latex(R(list(Y)))+'$')
    f.write('\n \\newline $ w_2= '+latex(R(list(X)))+'$')
    f.write('\n \\newline $ w_3= '+latex(R(list(Z)))+'$')
    f.write('\n \\newline $ w= '+latex(R(list(K)))+'$')
    g.write('\n \\newline %s.$' %str(n)+str(Z!=V)+str(a)+'w_1'+str(b)+'w_2$')

# ---- oryginalna komórka notebooka 17 ----




def matrixLatex(a):
    a = latex(a).replace('\\left(', '\\left[').replace('\\right)', '\\right]')
    return a

def z13zad0(n):
    f.write(str('\n\\question[%s]{Sprawdź czy poniższe przekształcenie jest liniowe:}\n' %(n)))
    R.<x1,x2> = PolynomialRing(ZZ)
    a = R.random_element(randrange(1,3), 3,10)
    b = R.random_element(randrange(1,3), 3,10)
    c = R.random_element(randrange(1,3), 3,10)
#     przekszLin = ['$f : \\RR^2 \\to \\RR^3$, $ f([x_1, \\;\\; x_2]) = ['+latex(a)+', \\;\\; '+latex(b)+', \\;\\; '+latex(c)+']$', '$f:\\RR_n[x] \\to \\RR_{n-1}[x]$,  $f(w(x)) = w\'(x)$ ',  ]
#     f.write(sample(przekszLin, 1)[0])
    f.write('$f : \\RR^2 \\to \\RR^3$, $ f([x_1, \\;\\; x_2]) = ['+latex(a)+', \\;\\; '+latex(b)+', \\;\\; '+latex(c)+']$')
    
def z13zad1(n):
    f.write(str('\n\\question[%s]{Wyznacz macierz przekształcenia liniowego: $f : \\RR^2 \\to \\RR^3$ w bazie kanonicznej:}\n' %(n)))
    R.<x1,x2> = PolynomialRing(ZZ)
    a = R.random_element(1, 5,10) 
    a = a - a.constant_coefficient()
    b = R.random_element(1, 5,10)
    b = b - b.constant_coefficient()
    c = R.random_element(1, 5,10)
    c = c - c.constant_coefficient()
    f.write('$ f([x_1, \\;\\; x_2]) = ['+latex(a)+', \\;\\; '+latex(b)+', \\;\\; '+latex(c)+']$')

def z13zad2(n):
    f.write(str('\n\\question[%s]{Wyznacz współrzędne wektora $\\vv{v}$ w bazie kanonicznej $B$:}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$ \\vv{v}= '+matrixLatex(Y)+'$')
    a = matrix(ZZ, 3,3,[ randrange(-7,7) for _ in range(9) ] )
    while(det(a)==0):
        a = matrix(ZZ, 3,3 ,[ randrange(-7,7) for _ in range(9) ] )
    f.write('\n \\newline $B ='+matrixLatex(a)+'$')
    
def z13zad3(n):
    f.write(str('\n\\question[%s]{Wyznacz jądro przekształcenia liniowego $f : \\RR^4 \\to \\RR^3$. Podaj wymiar Ker$f$ i Im$f$ :}\n' %(n)))
    R.<x1,x2, x3, x4> = PolynomialRing(ZZ)
    a = R.random_element(1, 5,10) 
    a = a - a.constant_coefficient()
    b = R.random_element(1, 5,10)
    b = b - b.constant_coefficient()
    c = R.random_element(1, 5,10)
    c = c - c.constant_coefficient()
    f.write('$ f([x_1, \\;\\; x_2, \\;\\; x_3, \\;\\; x_4]) = ['+latex(a)+', \\;\\; '+latex(b)+', \\;\\; '+latex(c)+']$')

    
def z13zad4(n):
    f.write(str('\n\\question[%s]{Wyznaczyć wartości i wektory własne poniższej macierzy w zbiorze liczb zespolonych.}\n' %(n)))
    a = matrix(ZZ, 2,2 ,[ randrange(-7,7) for _ in range(4) ] )
    f.write('\n $B ='+matrixLatex(a)+'$')
    g.write('\n \\newline %s.$' %str(n)+str(a.eigenvalues())+'wektory:'+str(a.eigenvectors_right())+'w_2$')
    
def z13zad5(n):
    f.write(str('\n\\question[%s]{Wyznacz macierz przekształcenia liniowego w bazie kanonicznej będącego złożeniem przekształceń $f \\circ g$, gdzie $f : \\RR^3 \\to \\RR^3$,$g : \\RR^3 \\to \\RR^3$:}\n' %(n)))
    R.<x1,x2, x3> = PolynomialRing(ZZ)
    a = R.random_element(1, 5,10) 
    a = a - a.constant_coefficient()
    b = R.random_element(1, 5,10)
    b = b - b.constant_coefficient()
    c = R.random_element(1, 5,10)
    c = c - c.constant_coefficient()
    f.write('$ f([x_1, \\;\\; x_2, \\;\\; x_3]) = ['+latex(a)+', \\;\\; '+latex(b)+', \\;\\; '+latex(c)+']$')
    a = R.random_element(1, 5,10) 
    a = a - a.constant_coefficient()
    b = R.random_element(1, 5,10)
    b = b - b.constant_coefficient()
    c = R.random_element(1, 5,10)
    c = c - c.constant_coefficient()
    f.write('$\n \\newline g([x_1, \\;\\; x_2, \\;\\; x_3]) = ['+latex(a)+', \\;\\; '+latex(b)+', \\;\\; '+latex(c)+']$')

    
def z13zad6(n):
    f.write(str('\n\\question[%s]{Wyznacz macierz przekształcenia liniowego $f^{-1}$ w bazie kanonicznej. $f: \\RR^2 \\to \\RR^2$}\n' %(n)))
    R.<x1,x2> = PolynomialRing(ZZ)
    a = R.random_element(1, 5,10) 
    a = a - a.constant_coefficient()
    b = R.random_element(1, 5,10)
    b = b - b.constant_coefficient()
    f.write('$ f([x_1, \\;\\; x_2]) = ['+latex(a)+', \\;\\; '+latex(b)+']$')

def z13zad7(n):
    f.write(str('\n\\question[%s]{Wyznacz przekształcenie liniowe w bazie kanonicznej przekształcające wektory:}\n' %(n)))
    R.<e1,e2> = PolynomialRing(ZZ)
    a = R.random_element(1, 5,10) 
    a1 = a - a.constant_coefficient()
    b = R.random_element(1, 5,10)
    b1 = b - b.constant_coefficient()
    f.write('$'+latex(a1)+', \\;\\; '+latex(b1)+'$')
    f.write(' na wektory ')
    R.<e1,e2> = PolynomialRing(ZZ)
    a = R.random_element(1, 5,10) 
    a2 = a - a.constant_coefficient()
    b = R.random_element(1, 5,10)
    b2 = b - b.constant_coefficient()
    f.write('$'+latex(a2)+', \\;\\; '+latex(b2)+'$')

# ---- oryginalna komórka notebooka 18 ----




def matrixLatex(a):
    a = latex(a).replace('\\left(', '\\left[').replace('\\right)', '\\right]')
    return a

def z14zad0(n):
    f.write(str('\n\\question[%s]{Oblicz normę wektora $\\vv{v}$ oraz normę wektora $\\vv{v}+ \\vv{u}+\\vv{w}$,  wiedząc że wektory $\\vv{v}, \\vv{u},\\vv{w}$ są wzajemnie prostopadłe oraz :}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$\\vv{v} ='+matrixLatex(Y)+'$')
    f.write('\n \\newline $|\\vv{u}| ='+str(randrange(1,10))+'$')
    f.write('\n \\newline $|\\vv{w}| ='+str(randrange(1,10))+'$')
    
def z14zad1(n):
    f.write(str('\n\\question[%s]{Oblicz (o ile to możliwe) $\\measuredangle(\\vv{u}, \\vv{v})$, wiedząc że:}\n' %(n)))
    f.write('$|\\vv{v}| ='+str(randrange(1,10))+'$')
    f.write('\n \\newline $|\\vv{u}| ='+str(randrange(1,10))+'$')
    f.write('\n \\newline $(\\vv{u}+\\vv{v}) \\circ (%s\\vv{u} +(%s\\vv{v})) = %s'%(str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(1,10)))+'$')

def z14zad2(n):
    f.write(str('\n\\question[%s]{Oblicz poniższy iloczyn skalarny wiedząc, że:}\n' %(n)))
    f.write('$|\\vv{v}| ='+str(randrange(1,10))+'$, ')
    f.write('$|\\vv{u}| ='+str(randrange(1,10))+'$ oraz wektory $\\vv{u}$ i $\\vv{v}$ są prostopadłe' )
    f.write('\n \\newline $(\\vv{u}+\\vv{v}) \\circ (%s\\vv{u} +(%s\\vv{v}))'%(str(randrange(-7,7)),str(randrange(-7,7)))+'$')

def z14zad3(n):
    f.write(str('\n\\question[%s]{Wyznacz dowolny wektor prostopadły do wektorów $\\vv{u}$ i $\\vv{v}$ oraz oblicz pole równoległoboku rozpiętego na wektorach $\\vv{u}$ i $\\vv{v}$:}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$\\vv{v} ='+matrixLatex(Y)+'$')
    f.write('$\\vv{u} ='+matrixLatex(X)+'$')

def z14zad4(n):
    f.write(str('\n\\question[%s]{Oblicz (o ile to możliwe) $|\\vv{u} \\times \\vv{v}|$, wiedząc że:}\n' %(n)))
    f.write('$|\\vv{v}| ='+str(randrange(1,10))+'$')
    f.write('\n \\newline $|\\vv{u}| ='+str(randrange(1,10))+'$')
    f.write('\n \\newline $\\vv{u} \\circ \\vv{v} = %s'%(str(randrange(-7,7)))+'$')

# ---- oryginalna komórka notebooka 20 ----




def matrixLatex(a):
    a = latex(a).replace('\\left(', '\\left[').replace('\\right)', '\\right]')
    return a

def z15zad0(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie parametryczne i normalne płaszczyzny $H$ w przestrzeni $\\RR^{3}$ przechodzącej przez punkty}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$B ='+latex(X)+'$, ')
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$C ='+latex(Z)+'$.')
    
def z15zad1(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie parametryczne, kierunkowe i krawędziowe prostej $L$  w przestrzeni $\\RR^{3}$ przechodzącej przez punkty}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$B ='+latex(X)+'$. ')
    
def z15zad2(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie parametryczne, kierunkowe i krawędziowe prostej $L$  w przestrzeni $\\RR^{3}$ przechodzącej przez punkt $A$ i %s }\n' %(n, sample(['równoległej do wektora $\\vv{v}_1$', 'prostopadłej do wektorów $\\vv{v}_1,\\vv{v}_2$'], 1)[0])))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('\n \\newline $\\vv{v}_1 ='+matrixLatex(Z)+'$')
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('\n \\newline $\\vv{v}_2 ='+matrixLatex(X)+'$')
    
def z15zad3(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie parametryczne i ogólne płaszczyzny $\\pi_1$  w przestrzeni $\\RR^{3}$ przechodzącej przez punkt $A$ i %s }\n' %(n, sample(['równoległej do wektorów $\\vv{v}_1,\\vv{v}_2$', 'prostopadłej do wektora $\\vv{v}_1$'], 1)[0])))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    Z = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('\n \\newline $\\vv{v}_1 ='+matrixLatex(Z)+'$')
    X = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('\n \\newline $\\vv{v}_2 ='+matrixLatex(X)+'$')
    
def z15zad4(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie parametryczne, kierunkowe i krawędziowe prostej $L$  w przestrzeni $\\RR^{3}$ przechodzącej przez punkt $A$ i prostopadłą do płaszczyzny $\\pi_1$}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    f.write('\n \\newline $\\pi_1 :'+'%s x -%s y+%s z +%s=0 ' %(str(randrange(-7,7)), str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)))+'$')

# ---- oryginalna komórka notebooka 21 ----




def matrixLatex(a):
    a = latex(a).replace('\\left(', '\\left[').replace('\\right)', '\\right]')
    return a

def pointLatex(a):
    a = latex(a).replace('\\left[', '(').replace('\\right]', ')')
    return a

def z16zad5(n):
    f.write(str('\n\\question[%s]{Dla jakiej wartość parametru $m$ punkty $A, B, C, D$ leżą na jednej płaszczyźnie:}\n' %(n)))
    x = var('m')
    Y = list([ randrange(-7,7) for _ in range(3) ] )
    Y[randrange(0,3)] = randrange(1,7)*x+(randrange(-7,7))
    f.write('$A ='+pointLatex(Y)+'$, ')
    X = list([ randrange(-7,7) for _ in range(3) ] )
    f.write('$B ='+pointLatex(X)+'$, ')
    Z = list([ randrange(-7,7) for _ in range(3) ] )
    Z[randrange(0,3)] = randrange(-7,-1)*x+(randrange(-7,7))
    f.write('$C ='+pointLatex(Z)+'$, ')
    K = list([ randrange(-7,7) for _ in range(3) ] )
    f.write('$D ='+pointLatex(K)+'$.')
    
def z16zad4(n):
    f.write(str('\n\\question[%s]{Dla jakiej wartość parametru $m$ i $k$ punkty $A, B, C$ leżą na jednej prostej:}\n' %(n)))
    x = var('m')
    y = var('k')
    Y = list([ randrange(-7,7) for _ in range(3) ] )
    Y[1] = randrange(1,7)*x+(randrange(-7,7))
    Y[2] = randrange(-7,-1)*y+(randrange(-7,7))
    f.write('$A ='+pointLatex(Y)+'$, ')
    X = list([ randrange(-7,7) for _ in range(3) ] )
    f.write('$B ='+pointLatex(X)+'$, ')
    Z = list([ randrange(-7,7) for _ in range(3) ] )
    f.write('$C ='+pointLatex(Z)+'$. ') 
      
def z16zad3(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie parametryczne i ogólne płaszczyzny $\\pi_1$  w przestrzeni $\\RR^{3}$ przechodzącej przez punkt $A$ i prostopadłej do prostej $l$:}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    f.write('\n \\newline $l :  \\begin{cases}  %sx+(%s)y+(%s)z+(%s)=0 \\\%sx+(%s)y+(%s)z+(%s)=0\\\ \\end{cases}.$' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7))))
    
def z16zad2(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie prostej $l_2$  w przestrzeni $\\RR^{3}$ przechodzącej przez punkt $A$ i równoległej do prostej $l$:}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    f.write('\n \\newline $l :  \\begin{cases} x= %s +(%s)t \\\y= %s +(%s)t\\\ z= %s +(%s)t\\\  \\end{cases}$.' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7))))

def z16zad1(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie parametryczne i ogólne płaszczyzny $\\pi_1$  w przestrzeni $\\RR^{3}$ przechodzącej przez punkt $A$ i zawierającej prostą $l$:}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    f.write('\n \\newline $l :'+'\\frac{x+(%s)}{%s}=\\frac{y+(%s)}{%s}=\\frac{z+(%s)}{%s} ' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)))+'$.')
    
def z16zad0(n):
    f.write(str('\n\\question[%s]{Wyznacz równanie normalne płaszczyzny $H$ (o ile istnieje) zawierającej proste $l$ i $l_2$:}\n' %(n)))
    f.write(' $l :'+'\\frac{x+(%s)}{%s}=\\frac{y+(%s)}{%s}=\\frac{z+(%s)}{%s} ' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)))+'$;')
    f.write('\n \\newline $l_2 :  \\begin{cases}  %sx+(%s)y+(%s)z+(%s)=0 \\\%sx+(%s)y+(%s)z+(%s)=0\\\ \\end{cases}$.' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7))))

# ---- oryginalna komórka notebooka 22 ----




def matrixLatex(a):
    a = latex(a).replace('\\left(', '\\left[').replace('\\right)', '\\right]')
    return a

    
def z17zad5(n):
    f.write(str('\n\\question[%s]{Wyznacz wzajemne położenie płaszczyzn, cosinus kąta oraz odległość między nimi: }\n' %(n)))
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    d = randrange(-7,7)
    a2 = sample([-7, -6, -5, -4, -3, -2, -1, 1, 2, 3, 4, 5, 6, 7], 1)[0]
    b2 = randrange(-7,7)
    c2 = randrange(-7,7)
    d2 = randrange(-7,7)
    f.write('$\\pi_1 :'+'%s x -(%s) y+(%s )z +(%s)=0,' %(str(a), str(b), str(c),str(d))+'$')
    f.write('\n \\newline $\\pi_2 :'+'%s x -(%s) y+(%s) z +(%s)=0. ' %sample([(str(a2), str(b2), str(c2),str(d2)), (str(a*a2), str(b*a2), str(c*a2),str(d*a2))], 1)[0]+'$')

def z17zad4(n):
    f.write(str('\n\\question[%s]{Wyznacz wzajemne położenie prostych, cosinus kąta oraz odległość między nimi: }\n' %(n)))
    f.write('$l :  \\begin{cases} x= %s +(%s)t \\\y= %s +(%s)t\\\ z= %s +(%s)t\\\  \\end{cases},$' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7))))
    f.write('\n \\newline $l_2 :'+'\\frac{x+(%s)}{%s}=\\frac{y+(%s)}{%s}=\\frac{z+(%s)}{%s}. ' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)))+'$')
    

def z17zad2(n):
    f.write(str('\n\\question[%s]{Wyznacz odległość płaszczyzny $\\pi_1$ od punktu $A$: }\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    d = randrange(-7,7)
    f.write('\n \\newline $\\pi_1 :'+'%s x -(%s) y+(%s )z +(%s)=0.' %(str(a), str(b), str(c),str(d))+'$')

def z17zad1(n):
    f.write(str('\n\\question[%s]{Napisz równanie prostej będącej rzutem prostopadłym prostej $l$ na płaszczyznę $\\pi$ :}\n' %(n)))
    f.write(' $l :'+'\\frac{x+(%s)}{%s}=\\frac{y+(%s)}{%s}=\\frac{z+(%s)}{%s}, ' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)))+'$')
    a = randrange(-7,7)
    b = randrange(-7,7)
    c = randrange(-7,7)
    d = randrange(-7,7)
    f.write('\n \\newline $\\pi_1 :'+'%s x -(%s) y+(%s )z +(%s)=0.' %(str(a), str(b), str(c),str(d))+'$')
    
def z17zad0(n):
    f.write(str('\n\\question[%s]{Wyznacz rzut prostopadły punktu $A$ na prostą $l$ oraz odległość punktu $A$ od prostej:}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$A ='+latex(Y)+'$, ')
    f.write('\n \\newline  $l :'+'\\frac{x+(%s)}{%s}=\\frac{y+(%s)}{%s}=\\frac{z+(%s)}{%s}.' %(str(randrange(-7,7)), str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)),str(randrange(-7,7)))+'$')
    
def z17zad6(n):
    f.write(str('\n\\question[%s]{Wyznacz rzut prostopadły wektora $\\vv{v}_1$ na wektor $\\vv{v}_2$:}\n' %(n)))
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('$\\vv{v}_1 ='+matrixLatex(Y)+'$, ')
    Y = vector([ randrange(-7,7) for _ in range(3) ] )
    f.write('\n \\newline $\\vv{v}_2 ='+matrixLatex(Y)+'$.')
