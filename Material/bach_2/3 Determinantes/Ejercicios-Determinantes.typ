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
    number: [Determinantes],
    // content: [($X->infinity$)],
    model: [v1],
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
    #question()[Calcula el valor de los siguientes determinantes:]
    #questions-columns(
      [
        #subquestion()[$display(mat(delim: "|", &1, 5; -&2, 0))$]
        #solution()[$display(mat(delim: "|", &1, 5; -&2, 0) = &1 dot 0 - 5 dot (-&2) = #result(10))$]
      ],
      [
        #subquestion()[$display(mat(delim: "|", 2, -&1; 3, &4))$]
        #solution()[$display(mat(delim: "|", 2, -&1; 3, &4) = 2 dot &4 - (-&1) dot 3 = #result(11))$]
      ],
      [
        #subquestion()[$display(mat(delim: "|", &2, -&1, &3; &5, &4, -&2; &3, &4, &3))$]
        #solution()[
          $display(
            mat(delim: "|", &2, -&1, &3; &5, &4, -&2; &3, &4, &3)
            = 2 dot 4 dot 3 + (-1) dot (-2) dot 3 + 3 dot 5 dot 4 - 3 dot 4 dot 3 - (-1) dot 5 dot 3 - 2 dot (-2) dot 4 = #result(85)
          )$]
      ],
      [
        #subquestion()[$display(mat(delim: "|", &1, &2, &3; &0, -&1, &4; &5, &2, &1))$]
        #solution()[
          *Operando:*

          $display(
            mat(delim: "|", &1, &2, &3; &0, -&1, &4; &5, &2, &1)
            = 1 dot (-1) dot 1 + 2 dot 4 dot 5 + 3 dot 0 dot 2 - 3 dot (-1) dot 5 - 2 dot 0 dot 1 - 1 dot 4 dot 2 = #result(46)
          )$

          *Por adjuntos:*

          $display(
            mat(delim: "|", &1, &2, &3; &0, -&1, &4; &5, &2, &1)
            = 1 mat(delim: "|", -&1, &4; &2, &1) - 0 mat(delim: "|", 2, 3; 2, 1) + 5 mat(delim: "|", &2, &3; -&1, &4) =
            1 mat(delim: "|", 2, 3; 2, 1) + 5 mat(delim: "|", &2, &3; -&1, &4) =
            1[-1 dot 1 - 4 dot 2] + 5[&2 dot &4 - (-&1) dot &3] = \ =
            1 dot (-1 - 8) + 5 dot (8 + 3) =
            1 dot (-9) + 5 dot 11 =
            -9 + 55 =
            #result(46)
          )$
        ]
      ],
      [
        #subquestion()[$display(mat(delim: "|", &2, &3, &5, &4; &0, -&1, &4, &3; &5, -&2, &1, &9; &0, &2, &3, &4))$]
        #solution()[
          *Haciendo ceros:*

          $display(
            mat(delim: "|", &2, &3, &5, &4; &0, -&1, &4, &3; &4, -&2, &1, &9; &0, &2, &3, &4)
            stretch(=)^(f_3 <- f_3 - 2 f_1)
            mat(delim: "|", &2, &3, &5, &4; &0, -&1, &4, &3; &0, -&8, -&9, &1; &0, &2, &3, &4)
            stretch(=)^(f_3 <- f_3 - 8f_2 \ f_4 <- f_4 + 2f_2)
            mat(delim: "|", &2, &3, &5, &4; &0, -&1, &4, &3; &0, &0, -&41, -&23; &0, &0, &11, &10)
            stretch(=)^(f_4 <- f_4 - 11/41 f_3)
            mat(delim: "|", &2, &3, &5, &4; &0, -&1, &4, &3; &0, &0, -&41, -2&3; &0, &0, &0, 157/41) =
            (-2) dot 1 dot (-41) dot 157/41 = #result(314)
          )$

          *Por adjuntos:*

          $display(
            mat(delim: "|", &2, &3, &5, &4; &0, -&1, &4, &3; &4, -&2, &1, &9; &0, &2, &3, &4) =
            2 mat(delim: "|", -&1, &4, &3; -&2, &1, &9; &2, &3, &4) + 0 mat(delim: "|", &3, &5, &4; -&2, &1, &9; &2, &3, &4) +4 mat(delim: "|", &3, &5, &4; -&1, &4, &3; &2, &3, &4) + 0 mat(delim: "|", &3, &5, &4; -&1, &4, &3; -&2, &1, &9) = \ =
            2 mat(delim: "|", -&1, &4, &3; -&2, &1, &9; &2, &3, &4) + 4 mat(delim: "|", &3, &5, &4; -&1, &4, &3; &2, &3, &4) = \
            2[(-1) dot 1 dot 4 + 4 dot 9 dot 2 + 3 dot (-2) dot 3 - 3 dot 1 dot 2 - 4 dot (-2) dot 4 - (-1) dot 3 dot 9 ] + \ +
            4 [3 dot 4 dot 4 + 5 dot 3 dot 2 + 4 dot (-1) dot 3 - 4 dot 4 dot 2 - 5 dot (-1) dot 4 - 3 dot 3 dot 3] = \ =
            2 dot 103 + 4 dot 27 = #result()[314]
          )$
        ]
      ],
      [
        #subquestion()[$display(mat(delim: "|", &2, &1, &0, &3; &1, &0, &4, &2; &4, &2, &0, &6; &2, &0, &8, &4))$]
        #solution()[La primera y tercera fila son linealmente dependientes, ya que la $f_2 = 2f_1$, luego el determinante vale $0$.

          $display(mat(delim: "|", &2, &1, &0, &3; &1, &0, &4, &2; &4, &2, &0, &6; &2, &0, &8, &4) = 0)$
        ]
      ],
      [
        #subquestion()[$display(mat(delim: "|", &3, &5, -&2, &3, &3, &7; -&1, &0, &4, &2, -&1, -&9; &0, &3, -&2, &1, &0, &4; &2, &0, &8, &4, &2, &1; -&2, &7, &3, &1, -&2, &0; -&5, &4, &2, &5, -&5, &8))$]
        #solution()[La primera y la quinta columna son iguales,
          luego el determinante vale $0$.

          $display(mat(delim: "|", &3, &5, -&2, &3, &3, &7; -&1, &0, &4, &2, -&1, -&9; &0, &3, -&2, &1, &0, &4; &2, &0, &8, &4, &2, &1; -&2, &7, &3, &1, -&2, &0; -&5, &4, &2, &5, -&5, &8) = 0)$
        ]
      ],
    )
  ],
  [
    #question()[Calcula la inversa de las siguientes matrices, si existe:]
    #questions-columns(
      [
        #subquestion()[$display(mat(&1, &2; &3, &4))$]
        #solution()[
          Calculamos el determinante:

          $display(mat(delim: "|", &1, &2; &3, &4) = 1 dot 4 - 2 dot 3 = 4 - 6 = -2)$

          Calculamos la transpuesta:
          $display(mat(&1, &2; &3, &4)^t = mat(&1, &3; &2, &4))$

          Calculamos la adjunta de la transpuesta:
          $display("adj" mat(&1, &3; &2, &4) = mat(&4, -&2; -&3, &1))$

          Calculamos la inversa:

          $display(
            mat(&1, &2; &3, &4)^(-1) = 1/(-2) mat(&4, -&2; -&3, &1) = mat(1/(-2) dot 4, 1/(-2) dot -2; 1/(-2) dot -3, 1/(-2) dot 1) =
            mat(-&2, &1; &3/2, -&1/2)
          )$
        ]
      ],
      [
        #subquestion()[$display(mat(&2, &1; &4, &2))$]
        #solution()[
          $display(mat(delim: "|", &2, &1; &4, &2) = 2 dot 2 - 1 dot 4 = 4 - 4 = 0)$

          *El determinante es cero, luego la matriz no es invertible.*

          $display(mat(&2, &1; &4, &2)^(-1))$ no existe
        ]
      ],
    )
  ],
  [
    #question()[Estudio el rango de las siguientes matrices según el valor de sus parámetros $k$:]
    #questions-columns(
      [
        #subquestion()[$display(mat(&1, &2, &3; &4, &5, &6; &k, &k, &k))$]
        #solution()[
          Calculamos el determinante:

          $display(
            mat(delim: "|", &1, &2, &3; &4, &5, &6; &k, &k, &k) =
            stretch(=)^(f_2 <- f_2 - f_1)
            mat(delim: "|", &1, &2, &3; &3, &3, &3; &k, &k, &k)
            stretch(=)^(f_3 <- f_3 - k f_1)
            mat(delim: "|", &1, &2, &3; &3, &3, &3; &0, &0, &0)
            = 0
          )$

          *El determinante es cero para todo valor de $k$, luego el rango es menor que $3$.*

          Calculamos los menores de orden $2$:

          $display(mat(delim: "|", &1, &2; &4, &5) = 1 dot 5 - 2 dot 4 = 5 - 8 = -3 != 0)$

          *El menor de orden $2$ no es nulo para ningún valor de $k$, luego el rango es $2$ para todo valor de $k$.*
        ]
      ],
      [
        #subquestion()[$display(mat(&1, -&1, -&1; &1, -&1, &2; &2, &1, &k))$]
        #solution()[
          Calculamos el determinante:

          $display(mat(delim: "|", &1, -&1, -&1; &1, -&1, &2; &2, &1, &k) = -k-4-1-2+k-2 = -9 !=0 #h(3mm) forall k)$

          El determinante es distinto de cero para todo valor de $k$, luego el rango es $3$ para todo valor de $k$.
        ]
      ],
      [
        #subquestion()[$display(mat(&1, -&k, &3, -&2; -&3, &6, -&9, &6; &k, -&4, &6, -&4))$]
        #solution()[
          Calculamos el rango haciendo operaciones por filas:

          $display(
            mat(&1, -&k, &3, -&2; -&3, &6, -&9, &6; &k, -&4, &6, -&4)
            stretch(=)^(f_2 <- f_2 + 3 dot f_1 \ f_3 <- f_3 - k dot f_1)
            mat(&1, -&k, &3, -&2; &0, &6-3k, &0, &0; &0, k^2-4, &6-3k, &-4+2k)
          )$.

          Factorizamos las entradas:
          $display(6-3k = 3(2-k))$,
          $display(k^2-4 = (k-2)(k+2))$,
          $display(-4+2k = 2(k-2))$.

          *Caso $k=2$:*

          $display(mat(&1, -&2, &3, -&2; -&3, &6, -&9, &6; &2, -&4, &6, -&4))$

          Observamos que
          $display(f_2 = -3f_1)$ y $display(f_3 = 2f_1)$.
          Por tanto, las tres filas son proporcionales y el rango es $1$:
          $display("rango" = 1)$.

          *Caso $k != 2$:*

          Como $6-3k=3(2-k)!=0$, la segunda fila tiene un pivote.
          Además, la tercera fila tiene un elemento distinto de cero en la tercera columna:
          $display(6-3k=3(2-k)!=0)$.

          Por tanto, la primera, segunda y tercera filas aportan tres pivotes independientes:
          $display("rango" = 3)$.

          En resumen:
          $display(
            cases(
              reverse: #false,
              "si " k=2 & "rango"(A) = 1,
              "si " k!=2 & "rango"(A) = 3
            )
          )$

          Como $A$ tiene tres filas, no puede tener rango mayor que $3$; además, nunca vale $2$.
        ]
      ],
      [
        #subquestion()[$display(mat(&1, -&1, &0, &5; &0, &1, &1, &k; &1, &0, -&2, &3; &2, &0, -&3, &k))$]
        #solution()[
          Primero buscamos ceros mediante operaciones por filas:
          $display(
            mat(&1, -&1, &0, &5; &0, &1, &1, &k; &1, &0, -&2, &3; &2, &0, -&3, &k)
            stretch(=)^(f_3 <- f_3-f_1 \ f_4 <- f_4-2f_1)
            mat(&1, -&1, &0, &5; &0, &1, &1, &k; &0, &1, -&2, -&2; &0, &2, -&3, k-10)
            stretch(=)^(f_3 <- f_3-f_2 \ f_4 <- f_4-2f_2)
            mat(&1, -&1, &0, &5; &0, &1, &1, k; &0, &0, -&3, -&2-k; &0, &0, -&5, -&k-10)
          )$.

          Tenemos una columna pivote en las tres primeras posiciones.
          Las columnas $1$ y $2$ contienen pivotes, y quedan por estudiar las columnas $3$ y $4$:
          $display(mat(-&3, -&2-k; -&5, -&k-10))$.

          Esta submatriz será un pivote de orden $2$ cuando su determinante sea distinto de cero:
          $display(
            mat(delim: "|", -&3, -&2-k; -&5, -&k-10)
            = (-3)(-k-10)-(-2-k)(-5)
          )$.

          Operamos:
          $display((-3)(-k-10) = 3k+30)$,
          $display((-2-k)(-5) = 10+5k)$.

          Por tanto:
          $display(
            mat(delim: "|", -&3, -&2-k; -&5, -&k-10)
            = (3k+30)-(10+5k)
            = -2k+20
            = -2(k-10)
          )$.

          *Caso $k != 10$:*

          El menor $2 times 2$ es distinto de cero:
          $display(-2(k-10)!=0)$.

          Como ya hay cuatro columnas con pivote hasta el rango máximo, obtenemos:
          $display("rango"(A)=4)$.

          *Caso $k=10$:*

          Sustituimos $k=10$ en la forma escalonada:
          $display(mat(&1, -&1, &0, &5; &0, &1, &1, 10; &0, &0, -&3, -&12; &0, &0, -&5, -&20))$.

          Observamos que la cuarta fila es $5/3$ veces la tercera:
          $display(f_4 = 5/3 f_3)$,
          porque
          $display((-5,-20)=5/3(-3,-12))$.

          Por tanto, queda una fila nula al eliminar la dependiente:
          $display("rango"(A)=3)$.

          En resumen:
          $display(
            cases(
              reverse: #false,
              "si " k=10 & "rango"(A)=3,
              "si " k!=10 & "rango"(A)=4
            )
          )$.
        ]
      ],
    )
  ],
  [
    #question()[Dadas las matrices $display(A = mat(&1, &0, -&1; &0, &m, &3; &4, &1, -&m))$, $display(B = mat(&1, &0; &3, &2; -&1, &1))$ y $display(c= mat(&5, -&3, 4; -&3, -&2, &2))$]

    #subquestion()[Indica los valores de m para los que la matriz $A$ es invertible.]
    #solution()[
      Para que la matriz $A$ sea invertible, su determinante debe ser distinto de cero:

      $display(mat(delim: "|", &1, &0, -&1; &0, &m, &3; &4, &1, -&m) = -m^2 + 4m -3 != 0 => m!=1 " o " m!=3)$

      Para $m!=1 " y " m!=3$ la matriz tiene inversa.
    ]
    #subquestion()[Resuelve la siguiente ecuación matricial: $X A - B^t = C$ para $m = 0$.]
    #solution()[
      Despejamos $X$:

      $display(X A - B^t = C => X A = C + B^t => X A A^(-1) = (C + B^t) A^(-1) => X = (C + B^t) A^(-1))$

      Calculamos $B^t$:

      $display(B^t = mat(&1, &3, -&1; &0, &2, &1))$

      Calculamos $C + B^t$:

      $display(C + B^t = mat(&5, -&3, &4; -&3, -&2, &2) + mat(&1, &3, -&1; &0, &2, &1) = mat(&6, 0, 3; -&3, 0, 3))$

      Calculamos $|A|$ para $m=0$:

      $display(mat(delim: "|", &1, &0, -&1; &0, &0, &3; &4, &1, &0) = -m^2 + 4m - 3 = -3 != 0)$

      Calculamos $A^(-1)$ para $m=0$:

      $display(A^(-1) = 1/abs(A) (A d)^t)$

      $display(
        (A d) = mat(
          &mat(delim: "|", &0, &3; &1, &0), -&mat(delim: "|", &0, &3; &4, &0), &mat(delim: "|", 0, 0; 4, 1);
          -&mat(delim: "|", 0, -&1; 1, &0), &mat(delim: "|", &1, -&1; &4, &0), -&mat(delim: "|", 1, 0; 4, 1);
          &mat(delim: "|", 0, -&1; 0, &3), - &mat(delim: "|", 1, -&1; 0, &3), &mat(delim: "|", 1, 0; 0, 0)
        )
      ) =
      mat(-&3, 1&2, &0; -&1, &4, -&1; 0, -&3, &0)$

      $display((A d)^t = mat(-&3, -&1, &0; 1&2, &4, -&3; &0, -&1, &0))$

      $display(A^(-1) = 1/(-3) mat(-&3, -&1, &0; 1&2, &4, -&3; &0, -&1, &0) = mat(1, 1/3, 0; -4, -4/3, 1; 0, 1/3, 0))$

      $display(X = (C + B^t) A^(-1) = mat(&6, 0, 3; -&3, 0, 3) mat(1, 1/3, 0; -4, -4/3, 1; 0, 1/3, 0) = mat(&6, &3, &0; -&3, &0, &0))$
    ]
  ],
  [
    #question()[Estudia el rango de las siguientes matrices según los valores del parámetro $a$:]
    #questions-columns(
      [
        #subquestion()[$A = mat(
          1, 2, a, 0;
          a, 3a - 1, 1 + a^2, 2;
          1, 2, a^2 - a, a - 2
        )$]
        #solution[]
      ],
      [
        #subquestion()[
          $B = mat(
            a + 1, 1, 1, -1;
            -a - 1, 0, -2, 2;
            0, 1, a^2 - a - 1, -a + 2
          )$
        ]
        #solution[]
      ],
      [
        #subquestion()[
          $C = mat(
            1, a, a - 2, 1;
            1, 2a, a - 4, 3;
            a, a^2, 2a^2 - 2a - 4, 2a + 2
          )$
        ]
        #solution[]
      ],
    )
  ],
)
