import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class Servicosuteis {
  precoParamoeda(double preco) {
    NumberFormat numberFormat = NumberFormat.simpleCurrency(locale: 'pt_BR');

    return numberFormat.format(preco);
  }

  String formatarDataHora(DateTime dataHora) {
    initializeDateFormatting();

    DateFormat dateFormat = DateFormat.yMd("pt_BR").add_Hm();
    return dateFormat.format(dataHora);
  }
}
