// Servicio para validar una cédula ecuatoriana
class CedulaValidatorService {

  // Función que valida la cédula
  bool validar(String cedula) {

    // Verifica que tenga 10 dígitos
    if (cedula.length != 10) return false;

    // Verifica que solo tenga números
    if (!RegExp(r'^[0-9]+$').hasMatch(cedula)) return false;

    // Obtiene el código de provincia
    int provincia = int.parse(cedula.substring(0, 2));

    // Obtiene el tercer dígito
    int tercerDigito = int.parse(cedula[2]);

    // Verifica provincia válida
    if (provincia < 1 || provincia > 24) return false;

    // Verifica que el tercer dígito sea menor a 6
    if (tercerDigito >= 6) return false;

    // Coeficientes para el cálculo
    List<int> coef = [2,1,2,1,2,1,2,1,2];

    int suma = 0;

    // Recorre los primeros 9 dígitos
    for (int i = 0; i < 9; i++) {

      int valor = int.parse(cedula[i]) * coef[i];

      // Si el valor es mayor a 9 se resta 9
      if (valor > 9) {
        valor -= 9;
      }

      suma += valor;
    }

    // Dígito verificador
    int verificador = int.parse(cedula[9]);

    // Calcula la decena superior
    int decena = ((suma + 9) ~/ 10) * 10;

    // Resultado del cálculo
    int resultado = decena - suma;

    if (resultado == 10) resultado = 0;

    // Compara con el dígito verificador
    return resultado == verificador;

  }

}