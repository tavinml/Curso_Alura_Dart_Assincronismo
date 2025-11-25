import 'package:dart_assincronismo/api_key.dart';
import 'package:http/http.dart';
import 'dart:convert';

void main(){
  //requestData();
  //requestDataAsync();
  sendDataAsync({
    "id": "1111",
    "name": "Gustavo",
    "lastName": "Monteiro",
    "balance": "1350",
  });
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

  print("Ultima coisa a acontecer na função.");
}


//Todo retorno de uma função ASYNC retorna uma future
Future<List<dynamic>> requestDataAsync() async {
  //é uma função que permite que você execute operações 
  //que podem demorar (como requisições a um servidor) 
  //sem bloquear o restante do seu código.

  String url = "https://api.github.com/gists/413c0aefe6c6abc464581c29029c8ace";
  Response response = await get(Uri.parse(url)); //await antes de uma função que retorna o future
  
  return json.decode(response.body);

}

  // São metodos do objeto json que servem para:
  //decode(): converte uma string JSON em um objeto dinâmico, como uma lista de Map
  //encode(): transforma em objeto em JSON
  // ou seja, um converte de JSON para Dart e o outro de Dart para JSON


  sendDataAsync(Map<String,dynamic> mapAccount) async {
    List<dynamic> listAccounts = await requestDataAsync();
    listAccounts.add(mapAccount);
    String content = json.encode(listAccounts);

    String url = 
      "https://api.github.com/gists/413c0aefe6c6abc464581c29029c8ace";

    Response response = await post(
      Uri.parse(url), 
      headers: {
        "Authorization" : "Bearer $githubApiKey"
      },
      body: json.encode({
        "description" : "account.json",
        "public" : true,
        "files": {
          "accounts.json" : {
            "content" : content,
          }
        }
      }),
    );
    print(response.statusCode);
  }
