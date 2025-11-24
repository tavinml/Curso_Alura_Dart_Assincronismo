import 'package:http/http.dart';
import 'dart:convert';

void main(){
  print("OPa chefe");
  requestData();
}

requestData(){

  //Responsavel para pegar o que ta no arquivo la no server
  String url = 
    "https://gist.githubusercontent.com/tavinml/9b3bdc9033c6040bd1f6d22223e562fa/raw/75a83439e8adfab0b25e8bfcddc70fbc0fc9b610/accounts.json";
  Future<Response> futureResponse= get(Uri.parse(url));
  print(futureResponse);
  futureResponse.then((Response response) {
    print(response);
    print(response.body);
    List<dynamic> listAccounts = json.decode(response.body);
    Map<String, dynamic> mapCarla = listAccounts.firstWhere((element) => element["name"] == "Carla",);

    print(mapCarla["balance"]);
  },);

  // São metodos do objeto json que servem para:
  //decode(): converte uma string JSON em um objeto dinâmico, como uma lista de Map
  //encode(): transforma em objeto em JSON
  // ou seja, um converte de JSON para Dart e o outro de Dart para JSON
}