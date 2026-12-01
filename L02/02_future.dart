Future<List<String>> fetchNames() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Mouse', 'Laptop', 'Keyboard'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try{
    if (shouldFail){
      throw Exception('เครื่อข่ายขัดข้อง');
    }
    final items = await fetchNames();
    return 'โหลดสำเร็จ: ${items.length} กี่รายการ';
  } catch (e){
    return 'โหลดล้มเหลว: $e';
  }
}

void main() async {
  print('เริ่มโหลด');

  final names = await fetchNames();
  print(names);
  print('โหลดเสร็จแล้ว');

  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}