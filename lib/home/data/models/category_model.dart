class CategoryModel {
   int? id;
   String? name;
   String? color;
   String? iconUrl;
   String? imageFilter;
   int? imageSeedOffset;
   String? createdAt;

   CategoryModel(
       {this.id,
          this.name,
          this.color,
          this.iconUrl,
          this.imageFilter,
          this.imageSeedOffset,
          this.createdAt});

   CategoryModel.fromJson(Map<String, dynamic> json) {
      id = json['id'];
      name = json['name'];
      color = json['color'];
      iconUrl = json['icon_url'];
      imageFilter = json['image_filter'];
      imageSeedOffset = json['image_seed_offset'];
      createdAt = json['created_at'];
   }

   Map<String, dynamic> toJson() {
      final Map<String, dynamic> data = <String, dynamic>{};
      data['id'] = id;
      data['name'] = name;
      data['color'] = color;
      data['icon_url'] = iconUrl;
      data['image_filter'] = imageFilter;
      data['image_seed_offset'] = imageSeedOffset;
      data['created_at'] = createdAt;
      return data;
   }
}