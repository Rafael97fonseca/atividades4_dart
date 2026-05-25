# Operadores, Testes de Tipo, Funções e Notação em Cascata em Dart

---

# 1. O que acontece se eu comparar valores de tipos diferentes usando operadores relacionais em Dart?

Os operadores relacionais em Dart são:

```dart
>
<
>=
<=
==
!=
```

## Operadores `==` e `!=`

Esses operadores podem comparar tipos diferentes.

Exemplo:

```dart
void main() {
  print(10 == "10");
}
```

Saída:

```dart
false
```

### Explicação

- `10` → tipo `int`
- `"10"` → tipo `String`

Como os tipos são diferentes, o resultado será `false`.

---

## Operadores `<`, `>`, `<=`, `>=`

Esses operadores exigem tipos compatíveis.

Exemplo:

```dart
void main() {
  print(10 > "5");
}
```

Resultado:

```dart
Erro
```

### Por quê?

Esses operadores só funcionam corretamente com tipos compatíveis.

Permitidos:

- `int` com `int`
- `double` com `double`
- `int` com `double`

Não permitidos:

- `int` com `String`
- `bool` com `String`

Exemplo correto:

```dart
print(10 > 5);
print(10 > 5.5);
```

### Resumo

| Operador | Aceita tipos diferentes |
|-----------|-------------------------|
| == | Sim |
| != | Sim |
| > | Não |
| < | Não |
| >= | Não |
| <= | Não |

---

# 2. Qual a diferença entre os operadores de divisão `/` e `~/`?

Dart possui duas formas de divisão.

---

## Operador `/`

Realiza divisão normal.

Sempre retorna `double`.

Exemplo:

```dart
void main() {
  print(10 / 3);
}
```

Saída:

```dart
3.3333333333333335
```

Mesmo em divisões exatas:

```dart
print(10 / 2);
```

Saída:

```dart
5.0
```

---

## Operador `~/`

Realiza divisão inteira.

Descarta a parte decimal.

Exemplo:

```dart
void main() {
  print(10 ~/ 3);
}
```

Saída:

```dart
3
```

Outro exemplo:

```dart
print(10 ~/ 2);
```

Saída:

```dart
5
```

### Comparação

| Operador | Resultado |
|-----------|------------|
| / | Divisão real |
| ~/ | Divisão inteira |

Exemplo:

```dart
void main() {

  print(9 / 2);
  print(9 ~/ 2);

}
```

Saída:

```dart
4.5
4
```

---

# 3. Como verifico se uma variável é de um determinado tipo em Dart?

Usamos o operador:

```dart
is
```

Exemplo:

```dart
void main() {

  var valor = 10;

  print(valor is int);

}
```

Saída:

```dart
true
```

Outro exemplo:

```dart
var nome = "Rafael";

print(nome is String);
```

Saída:

```dart
true
```

Exemplo falso:

```dart
print(nome is int);
```

Saída:

```dart
false
```

---

## Operador `is!`

Significa:

> "não é do tipo"

Exemplo:

```dart
print(nome is! int);
```

Saída:

```dart
true
```

---

# 4. Qual a função do operador `?` em testes de tipo?

O operador `?` é usado para indicar tipos anuláveis (**nullable**).

Exemplo:

```dart
String? nome;
```

Isso significa:

A variável pode armazenar:

- uma `String`
- ou `null`

---

Exemplo:

```dart
Object? valor = "Olá";

if (valor is String) {
  print(valor.length);
}
```

Aqui ocorre **type promotion**.

O Dart entende que dentro do `if`, `valor` é uma `String`.

---

Outro exemplo:

```dart
String? nome = null;

if (nome != null) {
  print(nome.length);
}
```

---

### Resumo

| Símbolo | Função |
|----------|---------|
| ? | Torna o tipo anulável |
| is | Verifica tipo |
| is! | Negação de tipo |

---

# 5. Quando usar operadores de valores opcionais e valores requeridos em funções Dart?

Dart possui parâmetros opcionais e obrigatórios.

---

## Parâmetros opcionais

Usam colchetes:

```dart
[]
```

Exemplo:

```dart
void saudacao(String nome, [String? titulo]) {
  print("Olá $nome $titulo");
}
```

Uso:

```dart
saudacao("Rafael");
```

Saída:

```dart
Olá Rafael null
```

Com valor:

```dart
saudacao("Rafael", "Dr.");
```

### Quando usar?

Use parâmetros opcionais quando:

- o argumento não é obrigatório;
- existe valor padrão;
- a função pode funcionar sem ele.

---

## Parâmetros nomeados

Usam chaves:

```dart
{}
```

Exemplo:

```dart
void cadastro({

  String? nome,
  int? idade

}) {}
```

Chamada:

```dart
cadastro(
  nome: "Rafael",
  idade: 22
);
```

---

## Operador `required`

Torna parâmetros obrigatórios.

Exemplo:

```dart
void cadastro({

  required String nome,
  required int idade

}) {}
```

Uso correto:

```dart
cadastro(
  nome: "Ana",
  idade: 20
);
```

Uso incorreto:

```dart
cadastro(nome: "Ana");
```

Resultado:

```dart
Erro: Missing required parameter.
```

### Quando usar?

Use `required` quando:

- a informação é essencial;
- a função não consegue executar sem aquele valor.

---

# 6. Quais são os operadores de atribuição compostos?

Eles combinam:

**atribuição + operação matemática**

---

## `+=`

```dart
x += 5;
```

Equivale a:

```dart
x = x + 5;
```

---

## `-=`

```dart
x -= 2;
```

Equivale a:

```dart
x = x - 2;
```

---

## `*=`

```dart
x *= 3;
```

---

## `/=`

```dart
x /= 2;
```

---

## `~/=`

Divisão inteira.

```dart
x ~/= 2;
```

---

## `%=`

Resto da divisão.

```dart
x %= 2;
```

---

Exemplo completo:

```dart
void main() {

  int x = 10;

  x += 5;
  print(x);

  x *= 2;
  print(x);

}
```

Saída:

```dart
15
30
```

---

# 7. Como usar os operadores `&&` e `||` para combinar condições?

---

## Operador `&&` (AND lógico)

Todas as condições precisam ser verdadeiras.

Exemplo:

```dart
int idade = 20;
bool temIngresso = true;

if (idade >= 18 && temIngresso) {
  print("Pode entrar");
}
```

### Tabela lógica

| A | B | Resultado |
|---|---|------------|
| V | V | V |
| V | F | F |
| F | V | F |
| F | F | F |

---

## Operador `||` (OR lógico)

Basta uma condição verdadeira.

Exemplo:

```dart
bool estudante = true;

if (idade >= 60 || estudante) {
  print("Desconto");
}
```

### Tabela lógica

| A | B | Resultado |
|---|---|------------|
| V | V | V |
| V | F | V |
| F | V | V |
| F | F | F |

---

# 8. Qual a diferença entre usar `if-else` e expressões condicionais?

---

## `if-else`

Melhor para regras maiores e mais complexas.

Exemplo:

```dart
if (nota >= 7) {

  print("Aprovado");

} else {

  print("Reprovado");

}
```

---

## Expressão condicional (`?:`)

Forma reduzida.

Exemplo:

```dart
print(
  nota >= 7
  ? "Aprovado"
  : "Reprovado"
);
```

Estrutura:

```dart
condicao
? valorSeVerdadeiro
: valorSeFalso
```

### Quando usar?

**if-else**

- múltiplas linhas;
- lógica complexa.

**Operador ternário**

- decisões rápidas;
- expressões simples.

---

# 9. Em quais situações a notação em cascata pode tornar o código mais legível?

A notação em cascata usa:

```dart
..
```

Ela permite executar várias operações no mesmo objeto.

---

Sem cascata:

```dart
var pessoa = Pessoa();

pessoa.nome = "Rafael";
pessoa.idade = 22;
pessoa.exibir();
```

---

Com cascata:

```dart
Pessoa()
  ..nome = "Rafael"
  ..idade = 22
  ..exibir();
```

---

### Quando melhora a legibilidade?

- configuração de objetos;
- múltiplos setters;
- várias chamadas de métodos.

Muito utilizada no Flutter.

Exemplo:

```dart
TextStyle()
  ..fontSize = 20
  ..fontWeight = FontWeight.bold;
```

---

# 10. Qual a diferença entre usar notação em cascata e chamar métodos separadamente?

---

## Chamadas separadas

```dart
usuario.nome = "Ana";
usuario.salvar();
usuario.logout();
```

---

## Notação em cascata

```dart
usuario
  ..nome = "Ana"
  ..salvar()
  ..logout();
```

### Diferença

Sem cascata:

- repete a variável.

Com cascata:

- reutiliza o mesmo objeto continuamente.

Benefícios:

- menos repetição;
- código mais compacto;
- melhor legibilidade.

---

# 11. Como a notação em cascata pode ser usada após testes de tipo?

Podemos combinar `is` + `..`

Exemplo:

```dart
Object obj = Pessoa();

if (obj is Pessoa) {

  obj
    ..nome = "Rafael"
    ..idade = 22
    ..mostrar();

}
```

### Explicação

1. `is Pessoa` verifica o tipo.
2. O Dart faz **type promotion**.
3. Dentro do `if`, o objeto passa a ser tratado como `Pessoa`.
4. A notação em cascata modifica o objeto.

---

Exemplo completo:

```dart
class Pessoa {

  String nome = "";
  int idade = 0;

  void mostrar() {
    print("$nome $idade");
  }

}

void main() {

  Object obj = Pessoa();

  if (obj is Pessoa) {

    obj
      ..nome = "Ana"
      ..idade = 25
      ..mostrar();

  }

}
```

Saída:

```dart
Ana 25
```

---

# Resumo Geral

| Tema | Conceito |
|------|-----------|
| Comparação | Tipos compatíveis |
| / | Divisão real |
| ~/ | Divisão inteira |
| is | Verificação de tipo |
| is! | Negação de tipo |
| ? | Tipo anulável |
| required | Parâmetro obrigatório |
| += | Atribuição composta |
| && | AND lógico |
| || | OR lógico |
| if-else | Lógica extensa |
| ?: | Expressão curta |
| .. | Notação em cascata |