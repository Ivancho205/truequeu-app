import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/bata.dart';

/// Servicio encargado de leer y guardar las batas directamente en Cloud Firestore.
class BataService {
  final CollectionReference<Map<String, dynamic>> _coleccionBatas =
      FirebaseFirestore.instance.collection('batas');

  /// Obtiene todas las batas guardadas en Firestore ordenadas de la más reciente a la más antigua.
  Future<List<Bata>> listar() async {
    final snapshot =
        await _coleccionBatas.orderBy('creadoEn', descending: true).get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      final timestamp = data['creadoEn'] as Timestamp?;

      return Bata(
        id: doc.id.hashCode,
        talla: (data['talla'] ?? '').toString(),
        estado: (data['estado'] ?? 'Excelente').toString(),
        ubicacion: (data['ubicacion'] ?? '').toString(),
        correoEstudiante: (data['correoEstudiante'] ?? '').toString(),
        tipoOperacion: (data['tipoOperacion'] ?? 'Ofrecer').toString(),
        creadoEn: timestamp?.toDate() ?? DateTime.now(),
      );
    }).toList();
  }

  /// Valida que no exista un registro duplicado en Firestore y guarda la nueva bata.
  Future<Bata> crear({
    required String talla,
    required String estado,
    required String ubicacion,
    required String correoEstudiante,
    required String tipoOperacion,
  }) async {
    final tallaNormalizada = talla.trim().toUpperCase();
    final correoNormalizado = correoEstudiante.trim().toLowerCase();
    final ubicacionNormalizada = ubicacion.trim();

    final duplicados = await _coleccionBatas
        .where('correoEstudiante', isEqualTo: correoNormalizado)
        .where('talla', isEqualTo: tallaNormalizada)
        .where('tipoOperacion', isEqualTo: tipoOperacion)
        .limit(1)
        .get();

    if (duplicados.docs.isNotEmpty) {
      throw StateError(
        'Ya tienes un registro activo de tipo "$tipoOperacion" para la talla $tallaNormalizada.',
      );
    }

    final ahora = DateTime.now();
    final docRef = await _coleccionBatas.add({
      'talla': tallaNormalizada,
      'estado': estado,
      'ubicacion': ubicacionNormalizada,
      'correoEstudiante': correoNormalizado,
      'tipoOperacion': tipoOperacion,
      'creadoEn': Timestamp.fromDate(ahora),
    });

    return Bata(
      id: docRef.id.hashCode,
      talla: tallaNormalizada,
      estado: estado,
      ubicacion: ubicacionNormalizada,
      correoEstudiante: correoNormalizado,
      tipoOperacion: tipoOperacion,
      creadoEn: ahora,
    );
  }
}