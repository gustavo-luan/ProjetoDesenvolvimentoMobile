import 'lib/models/aluno.dart';

void main() {
  // 1. Criando o objeto Aluno
  final aluno = Aluno(
    nome: 'Maria',
    id: 1234,
    anoLetivo: DateTime.now().year,
    nota1: 8.0,
    nota2: 6.0,
  );

  // 2. Consultando os dados e a média
  print('Nome: ${aluno.nome}');
  print('Matrícula: ${aluno.id}');
  print('Ano letivo: ${aluno.ano}');
  print('Média: ${aluno.media}');

  // 3. Convertendo o objeto para Map
  final dados = aluno.toMap();
  print('Map: $dados');

  // 4. Reconstruindo o objeto a partir do Map
  final alunoReconstruido = Aluno.fromMap(dados);
  print('Aluno reconstruído: ${alunoReconstruido.nome}');
  print('Média reconstruída: ${alunoReconstruido.media}');

  // 5. Testando matrícula inválida
  try {
    aluno.id = -1;
  } catch (e) {
    print('Erro de matrícula: $e');
  }

  // 6. Testando ano letivo inválido
  try {
    aluno.ano = 2010;
  } catch (e) {
    print('Erro de ano: $e');
  }
}