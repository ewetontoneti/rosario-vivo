/// Chave do dia: a data **local** do momento, 'AAAA-MM-DD'.
String dayKey(DateTime localTime) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${localTime.year.toString().padLeft(4, '0')}-'
      '${two(localTime.month)}-${two(localTime.day)}';
}
