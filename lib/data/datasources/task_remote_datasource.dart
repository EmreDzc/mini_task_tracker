import 'dart:math';
import '../models/task_model.dart';

// Bu sınıfın görevi: Sanki internetten veri çekiyormuşuz gibi davranmak.
class TaskRemoteDataSource {
  
  // Fake API çağrısı
  Future<List<TaskModel>> fetchTasksFromApi() async {
    // 1. Simülasyon: 2 saniye bekle 
    await Future.delayed(const Duration(seconds: 2));

    // 2. Simülasyon: %10 ihtimalle hata fırlat (Error state'i test etmek için)
    if (Random().nextInt(100) < 10) { 
      throw Exception("Sunucuya erişilemiyor (Fake Error)");
    }

    // 3. Fake Veri Dönüşü
    // Normalde burası HTTP isteği olurdu. Şimdilik boş liste veya örnek veri dönüyoruz.
    // İlk açılışta boş gelmesi normal, kullanıcı ekledikçe local dolacak.
    // Ancak "Remote'dan veri geldi UI güncellendi"yi göstermek için 1 tane dummy data koyalım.
    return [
      TaskModel(
        id: 'remote_1',
        title: 'Serverdan Gelen Görev',
        description: 'Bu görev remote datasource simülasyonudur.',
        createdAt: DateTime.now(),
        isCompleted: false,
      ),
    ];
  }
}