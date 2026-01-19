import 'package:wellness1/model/form2_model.dart';

class Form2ServerModel {
  Form2Model? location_form2_response;

  Form2Model? get getServerFormResponse {
    return location_form2_response;
  }

  set setServerFormResponse(Form2Model? form2) {
    this.location_form2_response = form2;
  }

  Map<String, dynamic> toJson() => {
    'location_form2_response': location_form2_response,
  };
}
