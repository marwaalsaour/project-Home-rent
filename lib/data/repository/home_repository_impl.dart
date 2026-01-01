import '../models/home.dart';
import '../models/user_model.dart';

class HomeRepositoryImpl {
  Future<List<Home>> getHomes() async {
    await Future.delayed(const Duration(seconds: 1)); // محاكاة الشبكة

    final owner1 = UserModel(
      name: "Omar Khaled",
      phone: "+963991112233",
      imageUrl: "https://i.pravatar.cc/100?img=12",
    );

    final owner2 = UserModel(
      name: "Sara Ahmad",
      phone: "+963944556677",
      imageUrl: "https://i.pravatar.cc/100?img=25",
    );

    return [
      Home(
        id: 1,
        rating: 4.5,
        title: "Cozy Family House",
        description: "Beautiful 3-bedroom family house with garden.",
        category: "House",
        governorate: "Damascus",
        city: "Mazzeh",
        area: 80,
        pricePerDay: 100,
        images: [
          "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800",
        ],
        owner: owner1,
      ),
      Home(
        id: 2,
        rating: 4.8,
        title: "Luxury Villa",
        description: "Modern villa with private pool and parking.",
        category: "Villa",
        governorate: "Aleppo",
        city: "New City",
        area: 200,
        pricePerDay: 250,
        images: [
          "https://images.unsplash.com/photo-1600585154200-6ec2e9b78b9f?w=800",
        ],
        owner: owner2,
      ),
    ];
  }
}
