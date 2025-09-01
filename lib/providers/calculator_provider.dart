import 'package:flutter/material.dart';

// Clase que maneja el estado y la lógica de la calculadora.
// Usamos ChangeNotifier para notificar a la UI cuando los datos cambian.
class CalculatorProvider with ChangeNotifier {
  // Controladores para los campos de texto del precio y el descuento.
  final TextEditingController priceController = TextEditingController();
  final TextEditingController discountController = TextEditingController();

  // Variables para almacenar los resultados del cálculo.
  double _finalPrice = 0.0;
  double _amountSaved = 0.0;
  bool _showResults = false; // Controla si se muestran los resultados.

  // Getters públicos para que la UI pueda acceder a los valores de forma segura.
  double get finalPrice => _finalPrice;
  double get amountSaved => _amountSaved;
  bool get showResults => _showResults;

  // Función principal para realizar el cálculo del descuento.
  void calculateDiscount() {
    // Obtenemos los valores de los controladores y los convertimos a double.
    // Si el campo está vacío, usamos 0.0 como valor por defecto.
    final double price = double.tryParse(priceController.text) ?? 0.0;
    final double discount = double.tryParse(discountController.text) ?? 0.0;

    // Validamos que los valores no sean negativos.
    if (price > 0 && discount >= 0) {
      // Realizamos el cálculo.
      _amountSaved = (price * discount) / 100;
      _finalPrice = price - _amountSaved;
      _showResults = true; // Marcamos que los resultados deben mostrarse.
    } else {
      // Si los datos son inválidos, ocultamos los resultados.
      _showResults = false;
    }

    // Notificamos a todos los widgets que están "escuchando" a este provider
    // para que se reconstruyan con los nuevos datos.
    notifyListeners();
  }

  // Función para reiniciar todos los valores a su estado inicial.
  void reset() {
    priceController.clear();
    discountController.clear();
    _finalPrice = 0.0;
    _amountSaved = 0.0;
    _showResults = false;

    // Notificamos a la UI para que se actualice.
    notifyListeners();
  }

  // Liberamos los recursos (controladores) cuando el provider ya no se necesite.
  @override
  void dispose() {
    priceController.dispose();
    discountController.dispose();
    super.dispose();
  }
}