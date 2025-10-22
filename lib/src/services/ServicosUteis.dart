import 'package:intl/intl.dart';

class Servicosuteis {
  precoParamoeda(double preco) {
    NumberFormat numberFormat = NumberFormat.simpleCurrency(locale: 'pt_BR');

    return numberFormat.format(preco);
  }
}
