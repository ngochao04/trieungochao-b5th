// models/recipe.dart
class Recipe {
  final String id;
  final String name;
  final String imageUrl;
  final String shortDescription;
  final List<String> ingredients;
  final List<String> steps;
  final String cookingTime;
  final int servings;

  Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.shortDescription,
    required this.ingredients,
    required this.steps,
    required this.cookingTime,
    required this.servings,
  });
}

// Dữ liệu mẫu
List<Recipe> sampleRecipes = [
  Recipe(
    id: '1',
    name: 'Phở Bò Hà Nội',
    imageUrl: 'https://images.unsplash.com/photo-1591814468924-caf88d1232e1?w=400',
    shortDescription: 'Món ăn truyền thống Việt Nam với nước dùng thơm ngon',
    cookingTime: '3 giờ',
    servings: 4,
    ingredients: [
      '1kg xương ống bò',
      '500g thịt nạm',
      '2 củ hành tây',
      '1 miếng gừng (5cm)',
      '3 cây hành lá',
      '400g bánh phở tươi',
      'Gia vị: hồi, quế, thảo quả, muối, đường',
      'Rau thơm: ngò gai, húng quế, giá đỗ',
    ],
    steps: [
      'Rửa sạch xương và thịt bò, chần sơ qua nước sôi để loại bỏ tạp chất',
      'Rang hành tây và gừng trên bếp cho thơm',
      'Cho xương, thịt vào nồi nước, thêm hành tây và gừng đã rang',
      'Thêm các loại gia vị: hồi, quế, thảo quả vào túi vải',
      'Ninh trong 2-3 giờ với lửa nhỏ, vớt bọt thường xuyên',
      'Nêm nếm gia vị cho phù hợp',
      'Luộc bánh phở, thái thịt bò mỏng',
      'Xếp bánh phở, thịt vào tô, chan nước dùng nóng',
      'Thêm hành lá, ngò gai, giá đỗ và các loại rau thơm',
    ],
  ),
  Recipe(
    id: '2',
    name: 'Bún Chả Hà Nội',
    imageUrl: 'https://images.unsplash.com/photo-1626804475297-41608ea09aeb?w=400',
    shortDescription: 'Món bún chả nổi tiếng với thịt nướng thơm lừng',
    cookingTime: '45 phút',
    servings: 2,
    ingredients: [
      '300g thịt ba chỉ',
      '200g thịt vai',
      '2 củ hành tím',
      '3 tép tỏi',
      'Bún tươi 300g',
      'Nước mắm, đường, giấm',
      'Rau sống: xà lách, rau thơm',
    ],
    steps: [
      'Thái thịt ba chỉ thành từng lát mỏng',
      'Băm nhỏ thịt vai, trộn với hành tím và tỏi băm',
      'Ướp thịt với nước mắm, đường, tiêu trong 30 phút',
      'Nặn thịt vai thành từng viên tròn',
      'Nướng thịt trên bếp than hoa cho thơm',
      'Pha nước chấm từ nước mắm, đường, giấm, tỏi ớt',
      'Bày bún, rau sống ra đĩa',
      'Cho thịt nướng vào bát nước chấm',
    ],
  ),
  Recipe(
    id: '3',
    name: 'Cơm Tấm Sườn Nướng',
    imageUrl: 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400',
    shortDescription: 'Món ăn đường phố Sài Gòn đặc trưng',
    cookingTime: '1 giờ',
    servings: 2,
    ingredients: [
      '400g sườn non',
      '2 chén cơm tấm',
      '2 quả trứng',
      'Dưa leo, cà chua',
      'Hành phi, mỡ hành',
      'Nước mắm pha: nước mắm, đường, chanh, ớt',
      'Gia vị ướp: sả, tỏi, nước mắm, mật ong',
    ],
    steps: [
      'Rửa sạch sườn, dùng dao đập nhẹ để sườn mềm',
      'Ướp sườn với sả băm, tỏi băm, nước mắm, mật ong trong 30 phút',
      'Nướng sườn trên than hoa hoặc nướng bằng lò',
      'Chiên trứng ốp la',
      'Nấu cơm tấm (gạo tấm)',
      'Pha nước mắm chua ngọt',
      'Xếp cơm, sườn, trứng lên đĩa',
      'Thêm dưa leo, cà chua thái lát và hành phi',
      'Ăn kèm với nước mắm pha',
    ],
  ),
  Recipe(
    id: '4',
    name: 'Gỏi Cuốn Tôm Thịt',
    imageUrl: 'https://images.unsplash.com/photo-1559847844-5315695dadae?w=400',
    shortDescription: 'Món ăn nhẹ, tươi mát và bổ dưỡng',
    cookingTime: '30 phút',
    servings: 3,
    ingredients: [
      '200g tôm sú',
      '150g thịt ba chỉ',
      '12 tờ bánh tráng',
      'Bún tươi 200g',
      'Rau sống: xà lách, húng quế, rau thơm',
      'Nước chấm: tương đen, tỏi, ớt, đậu phộng',
    ],
    steps: [
      'Luộc tôm và thịt ba chỉ chín, để nguội',
      'Thái tôm dọc theo thân thành 2 phần',
      'Thái mỏng thịt ba chỉ',
      'Luộc bún, để ráo nước',
      'Rửa sạch rau sống',
      'Làm ướt bánh tráng, để lên thớt',
      'Đặt rau, bún, tôm, thịt lên bánh tráng',
      'Cuốn chặt tay, cắt đôi nếu muốn',
      'Pha nước chấm từ tương đen, đậu phộng rang giã',
    ],
  ),
];