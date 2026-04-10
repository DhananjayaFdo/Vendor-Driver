import 'package:intl/intl.dart';

var dateFormats = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'";
var currencyFormat = NumberFormat("###,###,###.00", "en_US");
var currencyFormat2 = NumberFormat("###,###,##0.00", "en_US");
var priceFormat = NumberFormat("###,###.00", "fa_IR");
var vatFormat = NumberFormat("###,###,#00.00", "en_US");
var shortDateFormat = "yyyy-MM-dd";
List<String> sellingPriceList = ["General", "Unit Conversion", "Variable"];
List<String> generalPriceList = ["TakeAway", "Delivery", "Table"];
