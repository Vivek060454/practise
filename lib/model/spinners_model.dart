import 'dart:convert';

LocationSpinner locationSpinnerFromJson(String str) =>
    LocationSpinner.fromJson(json.decode(str));

String locationSpinnerToJson(LocationSpinner data) => json.encode(data.toJson());

class LocationSpinner {
    final String? rId;
    final String? rName;
    final String? srId;
    final String? srName;
    final String? pcId;
    final String? fromLocation;
    final String? toLocation;

    const LocationSpinner({
        this.rId,
        this.rName,
        this.srId,
        this.srName,
        this.pcId,
        this.fromLocation,
        this.toLocation,
    });

    factory LocationSpinner.fromJson(Map<String, dynamic> json) => LocationSpinner(
        rId: json["r_id"],
        rName: json["r_name"],
        srId: json["sr_id"],
        srName: json["sr_name"],
        pcId: json["pc_id"],
        fromLocation: json["from_location"],
        toLocation: json["to_location"],
    );

    Map<String, dynamic> toJson() => {
        "r_id": rId,
        "r_name": rName,
        "sr_id": srId,
        "sr_name": srName,
        "pc_id": pcId,
        "from_location": fromLocation,
        "to_location": toLocation,
    };

    // Useful for modifying specific fields without creating a new instance from scratch
    LocationSpinner copyWith({
        String? rId,
        String? rName,
        String? srId,
        String? srName,
        String? pcId,
        String? fromLocation,
        String? toLocation,
    }) {
        return LocationSpinner(
            rId: rId ?? this.rId,
            rName: rName ?? this.rName,
            srId: srId ?? this.srId,
            srName: srName ?? this.srName,
            pcId: pcId ?? this.pcId,
            fromLocation: fromLocation ?? this.fromLocation,
            toLocation: toLocation ?? this.toLocation,
        );
    }
}
