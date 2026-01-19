class ImageModel {
  String? imageName;
  String? imageType;

  ImageModel({this.imageName, this.imageType});

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      imageName: json["imageName"],
      imageType: json["imageType"],
    );
  }

  Map<String, dynamic> toJson() => {
    "imageName": imageName,
    "imageType": imageType,
  };
}
