import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:eazydoctor/app_config/style.dart';
import 'package:nb_utils/nb_utils.dart' as appStore;

import 'appwidget.dart';

const textSizeSmall = 12.0;
const textSizeSMedium = 14.0;
const textSizeMedium = 16.0;
const textSizeLargeMedium = 18.0;
const textSizeNormal = 20.0;
const textSizeLarge = 24.0;
const textSizeXLarge = 30.0;
const textSizeXXLarge = 35.0;

Row profileText(var label, {var maxline = 1}) {
  return Row(
    children: <Widget>[
      Padding(padding: const EdgeInsets.fromLTRB(20, 0, 10, 0), child: text(label, fontSize: textSizeLargeMedium, textColor: appStore.textPrimaryColor, maxLine: maxline)),
    ],
  );
}



Text profile(var label) {
  return Text(label, style: TextStyle(color: KFarmergreen, fontSize: 18, fontFamily: 'Medium'), textAlign: TextAlign.center);
}
Row rowHeading(var label) {
  return Row(
    children: <Widget>[
      Padding(
        padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
        child: Text(label, style: TextStyle(color: appStore.textPrimaryColor, fontSize: 18, fontWeight: FontWeight.bold, ), textAlign: TextAlign.left),
      ),
    ],
  );
}
BoxDecoration boxDecoration({double radius = 2, Color color = Colors.transparent, Color? bgColor, var showShadow = false}) {
  return BoxDecoration(
    color: bgColor ?? appStore.white,
    boxShadow: showShadow ? appStore.defaultBoxShadow(shadowColor: appStore.shadowColorGlobal) : [BoxShadow(color: Colors.transparent)],
    border: Border.all(color: color),
    borderRadius: BorderRadius.all(Radius.circular(radius)),
  );
}
