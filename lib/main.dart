// ignore_for_file: unused_import

import 'package:course_flutter_2025/examples/homepage.dart';
import 'package:course_flutter_2025/examples/navigationbar.dart';
import 'package:course_flutter_2025/widgets/api.dart';
import 'package:course_flutter_2025/widgets/bottomsheet_widget.dart';
import 'package:course_flutter_2025/widgets/drop_down_list_widget.dart';
import 'package:course_flutter_2025/widgets/dropdownlistpackage_widget.dart';
import 'package:course_flutter_2025/widgets/fonts.dart';
import 'package:course_flutter_2025/widgets/futurebuilder.dart';
import 'package:course_flutter_2025/widgets/geolocator.dart';
import 'package:course_flutter_2025/widgets/googlemap_widget.dart';
import 'package:course_flutter_2025/widgets/listgenerated.dart';
import 'package:course_flutter_2025/widgets/navigationpush.dart';
import 'package:course_flutter_2025/widgets/appbar_widget.dart';
import 'package:course_flutter_2025/widgets/bottomnavigationbar_widget.dart';
import 'package:course_flutter_2025/widgets/buttons_widget.dart';
import 'package:course_flutter_2025/widgets/card.dart';
import 'package:course_flutter_2025/widgets/checkbox_widget.dart';
import 'package:course_flutter_2025/widgets/checkboxlisttaile_widget.dart';
import 'package:course_flutter_2025/widgets/column_widget.dart';
import 'package:course_flutter_2025/widgets/container_widget.dart';
import 'package:course_flutter_2025/widgets/customwidget_widget.dart';
import 'package:course_flutter_2025/widgets/drawer_widget.dart';
import 'package:course_flutter_2025/widgets/example1.dart';
import 'package:course_flutter_2025/widgets/expended_widget.dart';
import 'package:course_flutter_2025/widgets/gridview_widget.dart';
import 'package:course_flutter_2025/widgets/gridviewbuilder_widget.dart';
import 'package:course_flutter_2025/widgets/gridviewcount_widget.dart';
import 'package:course_flutter_2025/widgets/icon_widget.dart';
import 'package:course_flutter_2025/widgets/iconbutton_widget.dart';
import 'package:course_flutter_2025/widgets/image_widget.dart';
import 'package:course_flutter_2025/widgets/listtile_widget.dart';
import 'package:course_flutter_2025/widgets/listview_widget.dart';
import 'package:course_flutter_2025/widgets/listviewbuilder_widget.dart';
import 'package:course_flutter_2025/widgets/listviewseparated_widget.dart';
import 'package:course_flutter_2025/widgets/navigationroutes.dart';
import 'package:course_flutter_2025/widgets/pageview_widget.dart';
import 'package:course_flutter_2025/widgets/pageviewbuilder_widget.dart';
import 'package:course_flutter_2025/widgets/popupmenubutton_widget.dart';
import 'package:course_flutter_2025/widgets/radio_widget.dart';
import 'package:course_flutter_2025/widgets/radiolisttaile_widget.dart';
import 'package:course_flutter_2025/widgets/row_widget.dart';
import 'package:course_flutter_2025/widgets/scrollcontroller.dart';
import 'package:course_flutter_2025/widgets/searchdelegate_widget.dart';
import 'package:course_flutter_2025/widgets/sharedpreferences.dart';
import 'package:course_flutter_2025/widgets/showdialog_widget.dart';
import 'package:course_flutter_2025/widgets/singlechildscrollview_widget.dart';
import 'package:course_flutter_2025/widgets/snackbar_widget.dart';
import 'package:course_flutter_2025/widgets/stack_widget.dart';
import 'package:course_flutter_2025/widgets/statefulwidget_widget.dart';
import 'package:course_flutter_2025/widgets/switch_widget.dart';
import 'package:course_flutter_2025/widgets/switchlisttile_widget.dart';
import 'package:course_flutter_2025/widgets/tapbar_widget.dart';
import 'package:course_flutter_2025/widgets/text_widget.dart';
import 'package:course_flutter_2025/widgets/textfield_widget.dart';
import 'package:course_flutter_2025/widgets/textformfield_widget.dart';
import 'package:course_flutter_2025/widgets/theme.dart';
import 'package:course_flutter_2025/widgets/wrap_widget.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // GlobalKey<ScaffoldState> scafoldKey = GlobalKey<ScaffoldState>();
    return MaterialApp(
      theme: myThemeData(),
      debugShowCheckedModeBanner: false,
      routes: {
        "one": (BuildContext context) => PageOneNamed(),
        "tow": (BuildContext context) => PageTowNamed(),
        "home": (BuildContext context) => NavigationRoutes(),
      },
      home: Scaffold(
        appBar: appBarWidget(),
        drawer: drawerWidget(),
        // endDrawer: drawerWidget(),
        drawerScrimColor: Colors.purpleAccent.withAlpha(100),

        body: BodyPage(),
      ),
    );
  }
}

class BodyPage extends StatelessWidget {
  const BodyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return
    // textWidget();
    containerWidget();
    // imageWidget();
    // rowWidget();
    // columnWidget();
    // wrapWidget();
    // listViewWidget();
    // singleChildScrollViewWidget();
    // listViewBuilderWidget();
    // listViewSeparatedWidget();
    // gridviewWidget();
    // gridviewbuilderWidget();
    // gridviewcountWidget();
    // cardWidget();
    // listTileWidget();
    // iconWidget();
    // iconButtonWidget();
    // expandedWidget();
    // example1();
    // buttonsWidget();
    // pageViewWidget();
    // pageViewBuilderWidget();
    // CustomWidget();
    // NavigationPush();------------------------
    // NavigationRoutes();------------------------
    // dialogWidget(context);
    // MyStateFulWidget();------------------------
    // SwitchWidget();
    // SwitchListTileWidget();
    // RadioWidget();
    // RadioListTileWidget();
    // CheckBoxWidget();
    // CheckBoxListTaileWidget();
    // stackWidget();
    // TextFieldWidget();
    // TextFormFieldWidget();
    // TabBarWidget();
    // BottomNavigationBarWidget();
    // BottoSheetWidget();
    // SnackBarWidget();
    // HomePageExampleOne(); ------------------------
    // listGenerateWidget();
    // popUpMenuButtoonWidget();
    // searchDelegateWidget(context); ------------------------
    // MyScrollController();------------------------
    // MyApi();------------------------
    // MyFutureBuilder();------------------------
    // DropDownListWidget();------------------------
    // DropDownListWidget2();
    // mySharedPreferences();
    // fonts(context);
    // MyGeolocator();
    // MyMaps();
    // =================Example One Store=================
    // MyNavigationBarWidget();
  }
}
