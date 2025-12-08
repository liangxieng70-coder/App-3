import 'package:cloud_firestore/cloud_firestore.dart';

class Restaurant {
  final String id;
  final String name;
  final String address;
  final String tel;

  Restaurant({
    required this.id,
    required this.name,
    required this.address,
    required this.tel,
  });

  factory Restaurant.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return Restaurant(
      id: doc.id,
      name: data['name'] ?? 'Unknown Restraurant',
      address: data['address'] ?? 'No adress',
      tel: data['tel'] ?? 'Notel',
    );
  }

  static fromfirestore(QueryDocumentSnapshot<Object?> doc) {}
}
