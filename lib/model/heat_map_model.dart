class HeatMapModel {
  String? fileName;
  String? filePath;
  String? fileType;

  HeatMapModel({this.fileName, this.filePath, this.fileType});

  factory HeatMapModel.fromJson(Map<String, dynamic> json) {
    return HeatMapModel(
      fileName: json["fileName"],
      filePath: json["filePath"],
      fileType: json["fileType"],
    );
  }

  Map<String, dynamic> toJson() => {
    "fileName": fileName,
    "filePath": filePath,
    "fileType": fileType,
  };
}
