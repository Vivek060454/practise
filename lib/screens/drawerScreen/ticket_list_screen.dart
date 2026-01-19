import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wellness1/constraints/status_chip.dart';
import 'package:wellness1/model/fetch_ticket_response_model.dart';
import 'package:wellness1/screens/ticketingSystem/raise_ticket.dart';

import '../../services/form1services.dart';

class TicketListScreen extends StatefulWidget {
  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  String userId = Get.arguments[0];
  FetchTicketResponseModel responseModel = FetchTicketResponseModel();
  bool isLoading = false;
  List<String> statusList = ["Open", "Closed", "InProgress","OnHold","Answered"];
  String? status;
  String? selectedValue;





  @override
  void initState(){
    print("User $userId");
    isLoading = true;
    fetchTicket('',"0");
    setState((){});
  super.initState();
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff4CAF50),
        title: Text(
          "Tickets List",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 19.0,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: (){
              print("sad");
              CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Loading Data'
    );
              fetchTicket('',"1");
              selectedValue =null;

            },
              child: Padding(
                padding: const EdgeInsets.only(right: 18.0),
                child: Icon(Icons.refresh_outlined,color: Colors.white),
              ))
        ],
      ),
      body: isLoading == true ? Center(child: CircularProgressIndicator(color: Colors.black,)):Column(
        children: [
          Container(
            margin: EdgeInsets.all(15),
            child: DropdownButtonHideUnderline(
              child: DropdownButton2(
                isExpanded: true,
                hint: Row(
                  children: const [
                    SizedBox(
                      width: 4,
                    ),
                    Expanded(
                      child: Text(
                        'Select Status',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                items: statusList
                    .map((item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ))
                    .toList(),
                value: selectedValue,
                onChanged: (value) {
                  setState(() {
                    selectedValue = value as String;
                    if(selectedValue == 'Open'){
                      status ='1';
                    }else if(selectedValue == 'Closed'){
                      status ='5';
                    }else if(selectedValue == 'InProgress'){
                      status ='2';
                    }else if(selectedValue == 'OnHold'){
                      status ='4';
                    }else if(selectedValue == 'Answered'){
                      status ='3';
                    }
                    CoolAlert.show(
                        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
                        barrierDismissible: false,
                        context: context,
                        type: CoolAlertType.loading,
                        text: 'Loading Data'
                    );
                    fetchTicket(status??"","1");
                  });
                },
                buttonStyleData: ButtonStyleData(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.black26),
                    color: const Color.fromRGBO(242, 242, 242, 1),
                  ),
                  elevation: 2,
                ),
                iconStyleData: const IconStyleData(
                  icon: Icon(Icons.keyboard_arrow_down_sharp),
                  iconSize: 25,
                  iconEnabledColor: Colors.black,
                  iconDisabledColor: Colors.black,
                ),
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: const Color.fromRGBO(242, 242, 242, 1),
                  ),
                  elevation: 8,
                  offset: const Offset(0, 0),
                ),
                menuItemStyleData: const MenuItemStyleData(
                  height: 40,
                  padding: EdgeInsets.symmetric(horizontal: 14),
                ),
              ),
            ),
          ),
          responseModel.tickets != null ?
          Expanded(
            child: ListView(
              children: [

               /* Container(
                  margin: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.all(Radius.circular(10.0)),
                    color:Color.fromRGBO(242, 242, 242, 1),
                     ),
                  child: DropdownSearch<String>(
                    items: statusList,
                    mode: Mode.MENU,
                    showAsSuffixIcons: false,
                    //maxHeight: 300,
                    label: "Status",
                    hint: "Select Status",
                    showSearchBox: true,
                    selectedItem: statusController.text,
                    dropdownButtonBuilder: (_) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        size: 24,
                        color: Colors.black,
                      ),
                    ),
                    searchBoxDecoration: InputDecoration(
                      labelStyle: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.7),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Color(0x451C1A1A),
                        fontFamily: "Sofia",
                        fontWeight: FontWeight.w800,
                        fontSize: 28.0,
                      ),
                      hintText: "Select Status",
                      hintStyle: TextStyle(
                        shadows: [
                          BoxShadow(
                              color: Colors.white.withOpacity(0.7),
                              blurRadius: 10.0,
                              spreadRadius: 2.0)
                        ],
                        color: Colors.black,
                        fontFamily: "Sofia",
                        fontSize: 15.0,
                      ),
                    ),
                    dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        labelText: "Status",
                        hintStyle: TextStyle(
                          color: Color(0xA40C0B0B),
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.0,
                        ),
                        labelStyle: TextStyle(
                          color: Color(0xA40C0B0B),
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.0,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1, color: Color(0x451C1A1A)),
                          borderRadius: const BorderRadius.all(
                            const Radius.circular(8.0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 1.0),
                          borderRadius: const BorderRadius.all(
                            const Radius.circular(8.0),
                          ),
                        ),
                        contentPadding: EdgeInsets.only(left: 8.0)),
                    onChanged: (String value) {
                      setState(() {
                        statusController.text = value;
                      });
                    },
                  ),
                ),*/
                ...List.generate(
                    (responseModel.tickets?.length ??0),
                    (index) => Container(
                          margin: EdgeInsets.all(10),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                  color: Color.fromRGBO(204, 204, 204, 1))),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Row(
                                    children: [
                                      Text('Status: ',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Inter',
                                              color: Color.fromRGBO(
                                                  102, 102, 102, 1),
                                              fontSize: 15)),
                                      StatusChip(
                                        chipType: responseModel.tickets?[index].statusName == 'Closed'
                                            ? StatusEnum.closed
                                            : responseModel.tickets?[index].statusName == 'Answered'
                                                ? StatusEnum.answered
                                                : responseModel.tickets?[index].statusName == 'In progress'
                                                    ? StatusEnum.inProgress
                                                    : responseModel.tickets?[index].statusName == 'Open'
                                                        ? StatusEnum.open
                                                        : StatusEnum.onHold,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text('Subject: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color:
                                              Color.fromRGBO(102, 102, 102, 1),
                                          fontSize: 15)),
                                  Flexible(
                                    child: Text(responseModel.tickets?[index].subject??"",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontFamily: 'Inter',
                                            color:
                                                Color.fromRGBO(51, 51, 51, 1),
                                            fontSize: 15)),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Text('Created at: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color:
                                              Color.fromRGBO(102, 102, 102, 1),
                                          fontSize: 15)),
                                  Text(responseModel.tickets?[index].date.toString()??"",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color: Color.fromRGBO(51, 51, 51, 1),
                                          fontSize: 15)),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Text('Priority: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color:
                                              Color.fromRGBO(102, 102, 102, 1),
                                          fontSize: 15)),
                                  Text(responseModel.tickets?[index].priorityName??"",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color: Color.fromRGBO(51, 51, 51, 1),
                                          fontSize: 15)),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Description: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color:
                                              Color.fromRGBO(102, 102, 102, 1),
                                          fontSize: 15)),
                                  Flexible(
                                    child: Text(responseModel.tickets?[index].message??"",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontFamily: 'Inter',
                                            color:
                                                Color.fromRGBO(51, 51, 51, 1),
                                            fontSize: 15)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ))
              ],
            ),
          ):Container(
              height:50,child: Center(child: Text('No Tickets Available'),)),
          Container(
            margin: EdgeInsets.only(left: 15,right: 15,bottom: 15),
            child: TextButton(
              onPressed: ()async {
                bool result = await
                Get.to(RaiseTicket(),arguments: [userId]);
                if(result){
                  print("userrr $userId");
                  fetchTicket('','0');

                }
              },
              child: Text(
                'Create New Ticket',style: TextStyle( fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: Colors.white,
                    fontSize: 15),
              ),
              style: TextButton.styleFrom(
                minimumSize: Size(300, 45),
                  //shadowColor: enableColor.withOpacity(0.3),
                  //elevation: 14,
                  padding: EdgeInsets.all(10),
                  backgroundColor: Color(0xff4CAF50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  )),
            ),
          )
        ],
      ),
    );
  }

  fetchTicket(String status,String back) async{
     /*CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Loading Data'
    );*/
     var jsonString;
     var jsonMap;
    var response = await FormServices.fetchTickets(userId,status);

    print(userId);
    if(response == null){
      Get.back();
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Server Problem")
          )
      );
    }else{
      if (response.statusCode == 200) {
        jsonString = response.body;
        jsonMap = json.decode(jsonString);
      }
      responseModel = FetchTicketResponseModel.fromJson(jsonMap);
      print(responseModel.tickets?.length);
      isLoading =false;
      if(back == "1"){
        Get.back();
      }
      setState((){});

    }
  }
}
