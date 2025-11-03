import 'package:get/get.dart';
import '../models/kelas_model.dart';
import '../services/kelas_service.dart';

class KelasController extends GetxController {
  var isLoading = false.obs;
  var kelasList = <Kelas>[].obs;
  var errorMessage = ''.obs;

  final KelasService _kelasService = KelasService();

  @override
  void onInit() {
    super.onInit();
    fetchKelas();
  }

  Future<void> fetchKelas() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final List<Kelas> result = await _kelasService.getKelas();
      kelasList.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Gagal memuat data kelas: $e';
      print('Error fetching kelas: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addKelas(String judul, String deskripsi) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final newKelas = await _kelasService.addKelas(judul, deskripsi);
      kelasList.add(newKelas);
      
      Get.back(); // Tutup dialog/form
      Get.snackbar('Sukses', 'Kelas berhasil ditambahkan');
    } catch (e) {
      errorMessage.value = 'Gagal menambah kelas: $e';
      Get.snackbar('Error', 'Gagal menambah kelas');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteKelas(String id) async {
    try {
      // Konfirmasi delete
      final result = await Get.dialog(
        AlertDialog(
          title: Text('Hapus Kelas'),
          content: Text('Apakah Anda yakin ingin menghapus kelas ini?'),
          actions: [
            TextButton(
              onPressed: () => Get.back(result: false),
              child: Text('Batal'),
            ),
            TextButton(
              onPressed: () => Get.back(result: true),
              child: Text('Hapus'),
            ),
          ],
        ),
      );

      if (result == true) {
        isLoading.value = true;
        errorMessage.value = '';
        
        final success = await _kelasService.deleteKelas(id);
        if (success) {
          kelasList.removeWhere((kelas) => kelas.id == id);
          Get.snackbar('Sukses', 'Kelas berhasil dihapus');
        }
      }
    } catch (e) {
      errorMessage.value = 'Gagal menghapus kelas: $e';
      Get.snackbar('Error', 'Gagal menghapus kelas');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleStatusKelas(String id) async {
    try {
      final kelas = kelasList.firstWhere((k) => k.id == id);
      final newStatus = !kelas.selesai;
      
      final updatedKelas = await _kelasService.updateStatusKelas(id, newStatus);
      
      final index = kelasList.indexWhere((k) => k.id == id);
      if (index != -1) {
        kelasList[index] = updatedKelas;
      }
      
      Get.snackbar(
        'Sukses', 
        'Status kelas berhasil diubah menjadi ${newStatus ? 'Selesai' : 'Belum Selesai'}'
      );
    } catch (e) {
      errorMessage.value = 'Gagal mengubah status: $e';
      Get.snackbar('Error', 'Gagal mengubah status kelas');
    }
  }

  Future<void> updateKelas(Kelas updatedKelas) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final result = await _kelasService.updateKelas(updatedKelas);
      
      final index = kelasList.indexWhere((k) => k.id == updatedKelas.id);
      if (index != -1) {
        kelasList[index] = result;
      }
      
      Get.back(); // Tutup edit page
      Get.snackbar('Sukses', 'Kelas berhasil diperbarui');
    } catch (e) {
      errorMessage.value = 'Gagal memperbarui kelas: $e';
      Get.snackbar('Error', 'Gagal memperbarui kelas');
    } finally {
      isLoading.value = false;
    }
  }

  // Getter untuk memisahkan state
  List<Kelas> get completedKelas => 
      kelasList.where((kelas) => kelas.selesai).toList();
  
  List<Kelas> get pendingKelas => 
      kelasList.where((kelas) => !kelas.selesai).toList();
}