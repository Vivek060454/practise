import 'package:shared_value/shared_value.dart';

final SharedValue<bool> isUserLocationStored = SharedValue(
  value: false, // initial value
  key: "user_location", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isAllLocationStatusStored = SharedValue(
  value: false, // initial value
  key: "all_location_status", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isAllLocationDetailsStored = SharedValue(
  value: false, // initial value
  key: "all_location_details", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<String> userId = SharedValue(
  value: "", // initial value
  key: "userId", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<String> userType = SharedValue(
  value: "", // initial value
  key: "userType", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<String> userName = SharedValue(
  value: "", // initial value
  key: "userName", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<String> userEmail = SharedValue(
  value: "", // initial value
  key: "userEmail", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<String> userPassword = SharedValue(
  value: "", // initial value
  key: "userPassword", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> logInStatus = SharedValue(
  value: false, // initial value
  key: "logInStatus", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isAllUserDetailsStored = SharedValue(
  value: false, // initial value
  key: "userDetails", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isLocationForm1ResponseStored = SharedValue(
  value: false, // initial value
  key: "form1Response", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isLocationForm2ResponseStored = SharedValue(
  value: false, // initial value
  key: "form2Response", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isVerifierResponseStored = SharedValue(
  value: false, // initial value
  key: "verifierResponse", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isScheduleMeetingListStored = SharedValue(
  value: false, // initial value
  key: "scheduleMeetingResponse", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isBrokerSurveyStored = SharedValue(
  value: false, // initial value
  key: "brokerSurvey", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);

final SharedValue<bool> isAnalyserSurveyStored = SharedValue(
  value: false, // initial value
  key: "analyserSurvey", // disk storage key for shared_preferences
  autosave: true, // auto save to shared prefs when value changes
);