#import "@preview/g-exam:0.4.5": *
#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4"

#let config = yaml("../../config.yaml")

#show: exam.with(
  author: (
    name: config.at("author").at("name"),
    email: config.at("author").at("email"),
    watermark: config.at("author").at("watermark"),
  ),
  school: (
    name: config.at("school").at("name"),
    logo: image("../../" + config.at("school").at("logo")),
  ),
  exam-info: (
    academic-period: config.at("exam-info").at("academic-period"),
    academic-level: "2º Bachillerato",
    academic-subject: "Matemáticas II",
    number: [Álgebra de matrices],
    // content: [($X->infinity$)],
    model: [v2],
  ),

  language: "es",
  decimal-separator: ",",
  show-student-data: false,
  show-grade-table: false,
  show-solutions: sys.inputs.at("show-solutions", default: config.at("show-solutions")),
  // show-solutions: false,
  question-points-position: none,
)
#set math.cases(reverse: true)

#questions-pages(
  [
    #question()[Sean
      $ A = mat(2, -&1; 3, &4) #h(3cm) B = mat(&1, 5; -&2, 0) $

      Calcula:
    ]
    #questions-columns(
      [#subquestion()[$display(A + B =)$]
        #solution()[

          $display(
            A + B
            = mat(2, -&1; 3, &4) + mat(&1, 5; -&2, 0)
            = mat(2 + 1, -1 + 5; 3 + (-2), 4 + 0)
            = mat(3, 4; 1, 4)
          )$
        ]
      ],
      [#subquestion()[$display(2A - 3B =)$]
        #solution()[
          $display(
            2A - 3B =
            2 mat(2, -&1; 3, &4) - 3 mat(&1, 5; -&2, 0) =
            mat(4, -&2; 6, &8) - mat(&3, 15; -&6, 0) =
            = mat(4 - 3, -2 - 15; 6 - (-6), 8 - 0)
            = mat(1, -17; 12, 8)
          )$
        ]
      ],
      [#subquestion()[$display(A dot B =)$]
        #solution()[
          $display(
            A dot B =
            mat(2, -&1; 3, &4) dot mat(&1, 5; -&2, 0)
            = mat(
              2 dot 1 + (-1) dot (-2),
              2 dot 5 + (-1) dot 0;
              3 dot 1 + 4 dot (-2),
              3 dot 5 + 4 dot 0
            )
            = mat(4, 10; -5, 15)
          )$.
        ]
      ],
      [#subquestion()[$display(B dot A =)$]
        #solution()[
          $display(
            B dot A
            mat(&1, 5; -&2, 0) dot mat(2, -&1; 3, &4)
            = mat(
              1 dot 2 + 5 dot 3,
              1 dot (-1) + 5 dot 4;
              (-2) dot 2 + 0 dot 3,
              (-2) dot (-1) + 0 dot 4
            )
            = mat(17, 19; -4, 2)
          )$.
        ]
      ],
      [#subquestion()[$display(A^t + B^t =)$]
        #solution()[
          $display(
            A^t + B^t
            = mat(2, 3; -1, 4) + mat(1, -2; 5, 0)
            = mat(2 + 1, 3 + (-2); -1 + 5, 4 + 0)
            = mat(3, 1; 4, 4)
          )$
        ]
      ],
      [#subquestion()[$display((A + B)^t =)$]
        #solution()[
          $display(
            (A + B)^t =
            (mat(2, -&1; 3, &4) + mat(&1, 5; -&2, 0))^t =
            (mat(2, -&1; 3, &4) + mat(&1, 5; -&2, 0))^t =
            mat(3, 4; 1, 4)^t =
            mat(3, 1; 4, 4)
          )$.
        ]
      ],
    )
  ],
  [
    #question()[Dadas las matrices
      $ A = mat(&1, 0, &2; -&1, 3, &1) #h(3cm)B = mat(2, &1; 0, -&1; 1, &4) $

      Calcula:
    ]
    #questions-columns(
      [#subquestion()[$display(A dot B =)$]
        #solution()[
          Como $A$ es $2 times 3$ y $B$ es $3 times 2$, el producto existe y es $2 times 2$.

          $display(
            A dot B
            = mat(&1, 0, &2; -&1, 3, &1) dot mat(2, &1; 0, -&1; 1, &4)
            = mat(
              1 dot 2 + 0 dot 0 + 2 dot 1,
              1 dot 1 + 0 dot (-1) + 2 dot 4;
              (-1) dot 2 + 3 dot 0 + 1 dot 1,
              (-1) dot 1 + 3 dot (-1) + 1 dot 4
            )
            = mat(4, 9; -1, 0)
          )$
        ]
      ],
      [#subquestion()[¿Existe $display(B dot A)$?]
        #solution()[
          Sí existe. $B$ es $3 times 2$ y $A$ es $2 times 3$, por lo que el número de columnas de $B$ coincide con el número de filas de $A$.
          El resultado tiene dimensión $3 times 3$:

          $display(
            B dot A =
            mat(2, &1; 0, -&1; 1, &4) dot mat(&1, 0, &2; -&1, 3, &1)
            = mat(
              2 dot 1 + 1 dot (-1),
              2 dot 0 + 1 dot 3,
              2 dot 2 + 1 dot 1;
              0 dot 1 + (-1) dot (-1),
              0 dot 0 + (-1) dot 3,
              0 dot 2 + (-1) dot 1;
              1 dot 1 + 4 dot (-1),
              1 dot 0 + 4 dot 3,
              1 dot 2 + 4 dot 1
            )
            = mat(1, 3, 5; 1, -3, -1; -3, 12, 6)
          )$
        ]
      ],
      [#subquestion()[¿Existe $display(A dot B^t)$?]
        #solution()[
          Primero calculamos la traspuesta de $B$, que tiene dimensión $2 times 3$:

          $display(B^t = mat(2, 0, 1; 1, -1, 4))$.

          Ahora las dimensiones interiores son:
          $display((2 times 3) dot (2 times 3))$.
          Como $A$ tiene $3$ columnas y $B^t$ tiene $2$ filas, el número de columnas de $A$ no coincide con el número de filas de $B^t$.

          Por tanto, $A dot B^t$ no existe.
        ]
      ],
    )
  ],
  [
    #question()[Hallar la matriz $X$ que verifica:

      $ 2X + A = B $

      donde
      $
        A = mat(3, -&2; 1, &4) #h(3cm)
        B = mat(7, &0; 5, 1&0)
      $]
    #solution()[
      Queremos despejar la matriz $X$:
      $display(2X + A = B)$.

      Restamos $A$ en los dos miembros:
      $display(2X = B - A)$.

      Calculamos $B-A$, restando las entradas situadas en la misma posición:

      $display(
        B - A
        = mat(7 - 3, 0 - (-2); 5 - 1, 10 - 4)
        = mat(4, 2; 4, 6)
      )$.

      Multiplicamos por $1/2$ los dos miembros:

      $display(X = 1/2(B - A))$.

      Por tanto:

      $display(
        X
        = 1/2 mat(4, 2; 4, 6)
        = mat(1/2 dot 4, 1/2 dot 2; 1/2 dot 4, 1/2 dot 6)
        = mat(2, 1; 2, 3)
      )$.

      Comprobamos que la solución verifica la ecuación:

      $display(
        2X + A
        = 2 mat(2, 1; 2, 3) + mat(3, -2; 1, 4)
      )$.

      Multiplicamos $X$ por $2$:

      $display(2X = mat(4, 2; 4, 6))$.

      Sumamos $A$:

      $display(
        2X + A
        = mat(4, 2; 4, 6) + mat(3, -2; 1, 4)
        = mat(7, 0; 5, 10)
        = B
      )$.

      Así, la matriz buscada es
      $display(X = mat(2, 1; 2, 3))$.
    ]
  ],
  [
    #question()[Calcula $A dot B$, siendo:

      $
        A= mat(3, -&2, 5; 1, &4, 5; 2, -&1, 3) #h(3cm)
        B= mat(5, &2, -&5; 3, &2, &8; 1, -&3, &5)
      $

    ]
    #solution()[
      $display(
        A dot B =
        mat(3, -&2, 5; 1, &4, 5; 2, -&1, 3) dot
        mat(5, &2, -&5; 3, &2, &8; 1, -&3, &5)
        = mat(
          14, -13, -6;
          22, -5, 52;
          10, -7, -3
        )
      )$
    ]
  ],

  [
    #question()[Calcula el rango de las siguientes matrices]
    #questions-columns(
      [#subquestion()[$display(mat(1, 2, 3; 2, 4, 6; 1, 1, 1))$]
        #solution()[
          *Forma 1:*

          La segunda fila es el doble de la primera, por lo que las filas no son linealmente independientes. Además, la tercera fila no puede obtenerse como combinación lineal de las dos primeras. Por lo tanto, el rango de la matriz es 2.

          *Forma 2:*

          $display(
            "rango"mat(1, 2, 3; 2, 4, 6; 1, 1, 1)
            stretch(=)^(f_2 <- f_2 - 2 f_1)
            "rango"mat(1, 2, 3; 0, 0, 0; 1, 1, 1)
          )$

          Al tener una fila de ceros, el rango no puede ser 3.

          Como no podemos obtener la tercera fila como combinación lineal de las dos primeras, el rango es 2.
        ]
      ],
      [#subquestion()[$display(mat(&1, -&2, " "&0, -&3; -&1, &3, &1, &4; &2, &1, &5, -&1))$]
        #solution()[
          $display(
            "rango"mat(&1, -&2, " "&0, -&3; -&1, &3, &1, &4; &2, &1, &5, -&1) =
            stretch(=)^(f_2 <- f_2 + f_1 \ f_3 <- f_3 - 2 f_1)
            "rango"mat(&1, -&2, " "&0, -&3; &0, &1, &1, &1; &0, &5, &5, &5)
            stretch(=)^(f_3 <- f_3 - 5 f_2)
            "rango"mat(&1, -&2, " "&0, -&3; &0, &1, &1, &1; &0, &0, &0, &0)
          )$

          Tenemos dos filas linealmente independientes, luego el rango es 2.
        ]
      ],
      [#subquestion()[$display(mat(&1, " "&0, &2, " "&1, -&1; &0, &2, -&1, &1, &2; -&1, &1, &3, &2, &0; &0, &8, &7, &9, &4))$]
        #solution()[
          (\*) Como el rango por filas y por columnas es el mismo, podemos hace combinaciones lineales por filas o por columnas.

          $display(
            "rango"mat(&1, " "&0, &2, " "&1, -&1; &0, &2, -&1, &1, &2; -&1, &1, &3, &2, &0; &0, &8, &7, &9, &4)
            stretch(=)^(f_3 <- f_3 + f_1 \ f_4 <- f_4 - 4 f_2)
            "rango"mat(&1, " "&0, &2, " "&1, -&1; &0, &2, -&1, &1, &2; &0, &1, &5, &3, -&1; &0, &0, 1&1, &5, -&4)
            stretch(=)^(f_3 <- 2f_3)
            "rango"mat(&1, " "&0, &2, " "&1, -&1; &0, &2, -&1, &1, &2; &0, &2, 1&0, 6, -&2; &0, &0, 1&1, &5, -&4)
            stretch(=)^(f_3 <- f_3 - f_2)
            "rango"mat(&1, " "&0, &2, " "&1, -&1; &0, &2, -&1, &1, &2; &0, &0, 1&2, &5, -&4; &0, &0, 1&1, &5, -&4)
            stretch(=)^(f_4 <- 12 f_4 - 11 f_3)
            "rango"mat(&1, " "&0, &2, " "&1, -&1; &0, &2, -&1, &1, &2; &0, &0, 1&2, &5, -&4; &0, &0, &0, &5, -&4)
          )$

          Como tenemos una diagonal de cuatro elementos distintos de cero, tenemos cuatro filas linealmente independientes, luego el rango es 4.
        ]
      ],
    )
  ],
  [
    #question()[Hallar la matriz $X$ que verifica:

      $ A X + B = I $

      donde
      $ A = mat(3, 0; 1, 3) "y" B = mat(1, 2; 5, 4) $]
    #solution()[
      Para despejar la $X$, hay que tener cuidado porque el producto de matrices

      $display(A X + B = I => A X = I - B => A^(-1) A X = A^(-1)(I - B) => X = A^(-1)(I - B))$

      Necesitamos calcular $A^(-1)$ y $I - B$:

      $display(
        mat(augment: #2, &3, 0, 1, 0; &1, 3, 0, 1)
        stretch(=)^(f_2 <- f_1 - 3f_2)
        mat(augment: #2, &3, &0, &1, &0; &0, -&9, &1, -&3)
        stretch(=)^(f_1 &<- &1/3f_1 \ f_2 &<- -&1/9f_2)
        mat(augment: #2, &1, &0, &1/3, &0; &0, &1, -&1/9, &1/3)
      )$

      $display(A^(-1) = mat(&1/3, 0; -&1/9, 1/3))$

      $display(I - B = mat(1, 0; 0, 1) - mat(&1, &2; &5, &4) = mat(&0, -&2; -&5, -&3))$

      $display(X = A^(-1)(I - B) = mat(&1/3, 0; -&1/9, 1/3) dot mat(&0, -&2; -&5, -&3) = mat(&0, -&2/3; -&5/9, -&7/9))$
    ]
  ],
  [
    #question()[Hallar la matriz $X$ que verifica:

      $ X A + A^t = 2 I $

      donde
      $ A = mat(&1, &0; -&1, -&1) $]
    #solution()[
      Para despejar la $X$, hay que tener cuidado porque el producto de matrices no es conmutativo.

      $display(X A + A^t = 2 I => X A = 2 I - A^t => X A A^(-1) = (2 I - A^t) A^(-1) => X = (2 I - A^t) A^(-1))$

      Necesitamos calcular $A^t$, $A^(-1)$ y $2 I - A^t$:

      $display(A^t = mat(&1, -&1; &0, -&1))$

      (\*) Para calcular la inversa, hacemos combinaciones lineales por fila.

      $display(
        mat(augment: #2, &1, &0, &1, &0; -&1, -&1, &0, &1)
        stretch(=)^(f_2 <- f_2 + f_1)
        mat(augment: #2, &1, &0, &1, &0; &0, -&1, &1, &1)
        stretch(=)^(f_2 &<- -f_2)
        mat(augment: #2, &1, &0, &1, &0; &0, &1, -&1, -&1)
      )$

      $display(A^(-1) = mat(&1, &0; -&1, -&1))$

      $display(
        2 I - A^t =
        2 mat(&1, &0; &0, &1) - mat(&1, -&1; &0, -&1) =
        mat(&2, &0; &0, &2) - mat(&1, -&1; &0, -&1) =
        mat(&1, &1; &0, &3)
      )$

      $display(X = (2 I - A^t) A^(-1) = mat(&1, &1; &0, &3) dot mat(&1, &0; -&1, -&1) = mat(&0, -&1; -&3, -&3))$
    ]
  ],
  // [
  //   #question()[Estudia el rango de la matriz según el parámetro $k$:
  //      $ A = mat(1, &k, 2; 2, 2&k, 4; 1, &1, k) $]
  //   #solution()[
  //     Calculamos el rango de la matriz:

  //     $display("rango"mat(1, &k, 2; 2, 2&k, 4; 1, &1, k)
  //     stretch(=)^(f_2 <- f_2 - 2 f_1 \ f_3 <- f_3 - f_1)
  //       "rango"mat(1, &k, 2; 0, &0, 0; 0, 1 - &k, k - 2)
  //       stretch(=)^(f_3 <- f_3 - 2 f_1 \ f_3 <- f_3 - f_1)
  //     )$

  //     - Como la segunda fila es nula, el rango no puede ser 3.
  //     -
  //     // - Si $k = 1$, la tercera fila es nula, luego el rango es 1.
  //     // - Si $k = 2$, la tercera fila es nula, luego el rango es 2.
  //     // - Si $k != 1$ y $k != 2$, la tercera fila no es nula, luego el rango es 3.
  //   ]
  // ],
  // [
  //   #question()[Dada la matriz:
  //      $ A = mat(1, 0, 1; 0,1,0;1, 0, 1) $

  //      Calcula la potencia enésima de $A$.]
  // ],
  [
    #question()[Resolver el sistema mediante matrices:
      $
        cases(
          & x & + & 2y & - & z & = & 1,
          2 & x & + & 5y & + & z & = & 4,
          & x & + & 3y & + 6 & z & = & 5
        )
      $]
    // #solution(color: red)[
    //   El sistema lo podemos poner en forma matricial como:

    //    $display(mat(&1, &2, -&1; &2, &5, &1; &1, &3, &6) mat(x; y; z) = mat(&1; &4; &5))$

    //    Y lo resolvemos como $display(A dot X = B => A^(-1)A X = A^(-1)B => X = A^(-1) B) $

    //   Ahora calculamos $A^(-1)$

    //   (\*) Hacemos combinaciones lineales por filas.

    //   $display(mat(augment: #3, &1, &2, -&1, &1, &0, &0; &2, &5, &1, &0, &1, &0 ; &1, &3, &6, &0, &0, &1)
    //   stretch(=)^(f_2 <- f_2 - 2 f_1 \ f_3 <- f_3 - f_1)
    //   mat(augment: #3, &1, &2, -&1, &1, &0, &0; &0, &1, &3, -&2, &1, &0 ; &0, &1, &7, -&1, &0, &1)
    //   stretch(=)^(f_3 <- f_3 - f_2)
    //   mat(augment: #3, &1, &2, -&1, &1, &0, &0; &0, &1, &3, -&2, &1, &0 ; &0, &0, &4, &1, -&1, &1)
    //   stretch(=)^(f_1 <- f_1 - 2f_2)
    //   mat(augment: #3, &1, &0, -&5, &5, -&2, &0; &0, &1, &3, -&2, &1, &0; &0, &0, &4, &1, -&1, &1)
    //   stretch(=)^(f_1 <- f_1 - 2f_2)

    //   )$

    // ]
  ],
  [
    #question()[Sea la matriz $ A = mat(&1, &1; &0, &1) $. Calcula $A^n$ para $forall n in NN$.]
    // #questions-columns(max-columns: 1,
    #subquestion()[Calcula $A^2$, $A^3$ y $A^4$.]
    #solution()[Calculamos:

      $display(A^2 = mat(&1, &1; &0, &1) dot mat(&1, &1; &0, &1) = mat(&1, &2; &0, &1))$

      $display(A^3 =mat(&1, &2; &0, &1) dot mat(&1, &1; &0, &1) = mat(&1, &3; &0, &1))$

      $display(A^4 =mat(&1, &3; &0, &1) dot mat(&1, &1; &0, &1) = mat(&1, &4; &0, &1))$
    ]
    #subquestion()[Conjetura una expresión para $A^n$.]
    #solution()[Observamos que:
      $display(A^n = mat(&1, &n; &0, &1))$
    ]
    #subquestion()[Demuestra por inducción tu conjetura.]
    #solution()[Procedemos por inducción sobre $n$.

      Probamos que la conjetura se cumple para  $n = 1$

      $display(A^1 = A = mat(&1, &1; &0, &1))$.

      Paso inductivo: Supongamos que para algún $n in NN$ se cumple que $display(A^n = mat(&1, &n; &0, &1))$

      Ahora tenemos que demostrar que es verdad para $n+1$

      $display(A^(n+1) = A^n dot A = mat(&1, &n; &0, &1) dot mat(&1, &1; &0, &1) = mat(&1, n &+ 1; &0, &1))$

      Por lo tanto, por el principio de inducción, la conjetura es cierta $forall n in NN$.
    ]
    // )
  ],
  [
    #question()[(EVaU 2013 - Model) De las matrices cuadradas $A$ y $B$ se sabe que:

      $ A + B = mat(2, 1, 0; 2, 0, 0; -1, 0, 2)",  " A^2-A B + B A - B^2 = mat(-&2, &0, &0; &0, &2, &0; &2, -&1, &0) $
    ]
    #subquestion()[Calcula $A - B$.]
    #solution()[
      $ A^2 - A B + B A - B^2 = (A+B)(A-B) = mat(-&2, &0, &0; &0, &2, &0; &2, -&1, &0) => $

      $ A - B = (A + B)^(-1) mat(-&2, &0, &0; &0, &2, &0; &2, -&1, &0) => $

      $
        A -B = mat(0, 1/2, 0; 1, -1, 0; 0, 1/4, 1/2) mat(-&2, &0, &0; &0, &2, &0; &2, -&1, &0) = mat(&0, &1, &0; -&2, -&2, &0; &1, &0, &0)
      $
    ]
    #subquestion()[Calcula las matrices $A$ y $B$.]
    #solution()[
      #set math.cases(reverse: false)
      $
        cases(
          A + B = mat(&2, &1, &0; &2, &0, &0; -&1, &0, &2),
          A - B = mat(&0, &1, &0; -&2, -&2, &0; &1, &0, &0)
        ) =>
        cases(
          A = mat(&1, &1, &0; &0, -&1, &0; &0, &0, &1),
          B = mat(&1, &0, &0; &2, &1, &0; -&1, &0, &1)
        )
      $
    ]
  ],
)
