# Sistema Escolar — Entrega 3

Aplicação de console em Dart para gerenciar alunos, notas e médias, usando orientação a objetos.

## O que foi feito

### Modelagem com POO

* Classe abstrata `Note`, com os campos comuns `valor` e `descricao`, e os getters abstratos `peso` e `tipo`.
* Subclasses `TestNote` e `WorkNote`, cada uma definindo seu próprio `peso` e `tipo` — sem nenhum `if`/`switch` de tipo espalhado pelo código.
* Classe `Students`, guardando o nome e a lista de notas de cada aluno, com um getter `media` que calcula a média ponderada pelos pesos das notas.
* Classe `Turma`, responsável por cadastrar alunos, lançar notas e listar os dados — orquestrando tudo sem precisar conhecer os detalhes internos de `Note` ou `Students`.

### Menu no console

* Cadastro de alunos.
* Lançamento de notas (Test ou Work) por aluno.
* Listagem de alunos com suas notas e médias.

### Serialização com toMap e JSON

* `Note.toMap()` converte cada nota num `Map<String, dynamic>`, incluindo `peso` e `tipo` — como cada subclasse já sabe seu próprio peso e tipo (polimorfismo), o método não precisa de nenhuma verificação manual de tipo.
* `Students.toMap()` monta o mapa do aluno e usa `.map()` para transformar a lista de `Note` em uma lista de `Map`.
* `Turma.exportarJson()` usa `.map()` sobre a lista de alunos e `jsonEncode` (de `dart:convert`) para gerar uma `String` JSON com os dados de toda a turma.
