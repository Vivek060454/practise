import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wellness1/screens/Approver/approver_home.dart';
import 'package:wellness1/screens/Verifier/verifierHome/verifierHome.dart';
import 'package:wellness1/screens/analyser/analyserHome/analyser_home.dart';
import 'package:wellness1/screens/broker/brokerAddLocation/brokerAddLocation.dart';
import 'package:wellness1/screens/broker/brokerFormCheckList/brokerFormDetails.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/screens/broker/brokerImageDetails/brokerImageDetails.dart';
import 'package:wellness1/screens/broker/brokerPdfDetails/brokerPdfDetails.dart';
import 'package:wellness1/screens/broker/brokerRatingDetails/brokerRatingDetails.dart';
import 'package:wellness1/screens/broker/brokerShowLocation/brokerShowLocation.dart';
import 'package:wellness1/screens/broker/brokerSurveyDetails/brokerSureyDetails.dart';
import 'package:wellness1/screens/signInScreen/sign_in.dart';

final Map<String, WidgetBuilder> routes = {
  BrokerHome.routeName: (context) => BrokerHome(),
  SignIn.routeName: (context) => SignIn(),
  BrokerAddLocation.routeName: (context) => BrokerAddLocation(),
  BrokerShowLocation.routeName: (context) => BrokerShowLocation(),
  BrokerSurveyDetails.routeName: (context) => BrokerSurveyDetails(),
  BrokerFormDetails.routeName: (context) => BrokerFormDetails(),
  BrokerImageDetails.routeName: (context) => BrokerImageDetails(),
  BrokerPdfDetails.routeName: (context) => BrokerPdfDetails(),
  BrokerRatingDetails.routeName: (context) => BrokerRatingDetails(),
  AnalyserHome.routeName: (context) => AnalyserHome(),
  VerifierHome.routeName: (context) => VerifierHome(),
  ApproverHome.routeName: (context) => ApproverHome(),
};
