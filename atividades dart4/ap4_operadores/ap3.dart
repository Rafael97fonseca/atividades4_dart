void main() {
  
  final listaOriginal = [
    'Dio',
    'Ozzy',
    'Max',
    'Joseph',
    'Jack',
    'Caesar',
    'Michael',
  ];

  
  final novaLista = removerElemento(
    lista: listaOriginal,
    elemento: 'Caesar',
  );

 
  for (var item in novaLista) {
    print('Item: $item');
  }
}

List<String> removerElemento({
  List<String>? lista,
  String? elemento,
}) {
  
  lista?.remove(elemento);

  
  return lista ?? [];
}