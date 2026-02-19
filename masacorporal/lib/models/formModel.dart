class IMCModel {
  final height;
  final weight;
  final imc;

  IMCModel({this.height, this.weight}) : imc = weight / (height * height);

  String imcPrint () {
    if (imc < 18.5) return "Delgadez";
    if (imc >= 18.5 && imc < 24.9) return "Saludable";
    if (imc >= 25.0 && imc < 29.9) return "Sobrepeso";
    return "obesidad";
  }

  String imcValue() {
    return imc;
  }
}