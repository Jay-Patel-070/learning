import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

UsersModel usersModelFromJson(String str) => UsersModel.fromJson(json.decode(str));

String usersModelToJson(UsersModel data) => json.encode(data.toJson());

class UsersModel {
  List<User> users;
  int total;
  int skip;
  int limit;

  UsersModel({
    required this.users,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory UsersModel.fromJson(Map<String, dynamic> json) => UsersModel(
    users: List<User>.from(json["users"].map((x) => User.fromJson(x))),
    total: json["total"],
    skip: json["skip"],
    limit: json["limit"],
  );

  Map<String, dynamic> toJson() => {
    "users": List<dynamic>.from(users.map((x) => x.toJson())),
    "total": total,
    "skip": skip,
    "limit": limit,
  };
}

class User {
  int id;
  String firstName;
  String lastName;
  String maidenName;
  int age;
  Gender gender;
  String email;
  String phone;
  String username;
  String password;
  String birthDate;
  String image;
  String bloodGroup;
  double height;
  double weight;
  String eyeColor;
  Hair hair;
  String ip;
  Address address;
  String macAddress;
  String university;
  Bank bank;
  Company company;
  String ein;
  String ssn;
  String userAgent;
  Crypto crypto;
  Role role;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.maidenName,
    required this.age,
    required this.gender,
    required this.email,
    required this.phone,
    required this.username,
    required this.password,
    required this.birthDate,
    required this.image,
    required this.bloodGroup,
    required this.height,
    required this.weight,
    required this.eyeColor,
    required this.hair,
    required this.ip,
    required this.address,
    required this.macAddress,
    required this.university,
    required this.bank,
    required this.company,
    required this.ein,
    required this.ssn,
    required this.userAgent,
    required this.crypto,
    required this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    maidenName: json["maidenName"],
    age: json["age"],
    gender: genderValues.map[json["gender"]]!,
    email: json["email"],
    phone: json["phone"],
    username: json["username"],
    password: json["password"],
    birthDate: json["birthDate"],
    image: json["image"],
    bloodGroup: json["bloodGroup"],
    height: json["height"]?.toDouble(),
    weight: json["weight"]?.toDouble(),
    eyeColor: json["eyeColor"],
    hair: Hair.fromJson(json["hair"]),
    ip: json["ip"],
    address: Address.fromJson(json["address"]),
    macAddress: json["macAddress"],
    university: json["university"],
    bank: Bank.fromJson(json["bank"]),
    company: Company.fromJson(json["company"]),
    ein: json["ein"],
    ssn: json["ssn"],
    userAgent: json["userAgent"],
    crypto: Crypto.fromJson(json["crypto"]),
    role: roleValues.map[json["role"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "firstName": firstName,
    "lastName": lastName,
    "maidenName": maidenName,
    "age": age,
    "gender": genderValues.reverse[gender],
    "email": email,
    "phone": phone,
    "username": username,
    "password": password,
    "birthDate": birthDate,
    "image": image,
    "bloodGroup": bloodGroup,
    "height": height,
    "weight": weight,
    "eyeColor": eyeColor,
    "hair": hair.toJson(),
    "ip": ip,
    "address": address.toJson(),
    "macAddress": macAddress,
    "university": university,
    "bank": bank.toJson(),
    "company": company.toJson(),
    "ein": ein,
    "ssn": ssn,
    "userAgent": userAgent,
    "crypto": crypto.toJson(),
    "role": roleValues.reverse[role],
  };
}

class Address {
  String address;
  String city;
  String state;
  String stateCode;
  String postalCode;
  Coordinates coordinates;
  Country country;

  Address({
    required this.address,
    required this.city,
    required this.state,
    required this.stateCode,
    required this.postalCode,
    required this.coordinates,
    required this.country,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    address: json["address"],
    city: json["city"],
    state: json["state"],
    stateCode: json["stateCode"],
    postalCode: json["postalCode"],
    coordinates: Coordinates.fromJson(json["coordinates"]),
    country: countryValues.map[json["country"]]!,
  );

  Map<String, dynamic> toJson() => {
    "address": address,
    "city": city,
    "state": state,
    "stateCode": stateCode,
    "postalCode": postalCode,
    "coordinates": coordinates.toJson(),
    "country": countryValues.reverse[country],
  };
}

class Coordinates {
  double lat;
  double lng;

  Coordinates({
    required this.lat,
    required this.lng,
  });

  factory Coordinates.fromJson(Map<String, dynamic> json) => Coordinates(
    lat: json["lat"]?.toDouble(),
    lng: json["lng"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "lat": lat,
    "lng": lng,
  };
}

enum Country {
  UNITED_STATES
}

final countryValues = EnumValues({
  "United States": Country.UNITED_STATES
});

class Bank {
  String cardExpire;
  String cardNumber;
  String cardType;
  String currency;
  String iban;

  Bank({
    required this.cardExpire,
    required this.cardNumber,
    required this.cardType,
    required this.currency,
    required this.iban,
  });

  factory Bank.fromJson(Map<String, dynamic> json) => Bank(
    cardExpire: json["cardExpire"],
    cardNumber: json["cardNumber"],
    cardType: json["cardType"],
    currency: json["currency"],
    iban: json["iban"],
  );

  Map<String, dynamic> toJson() => {
    "cardExpire": cardExpire,
    "cardNumber": cardNumber,
    "cardType": cardType,
    "currency": currency,
    "iban": iban,
  };
}

class Company {
  String department;
  String name;
  String title;
  Address address;

  Company({
    required this.department,
    required this.name,
    required this.title,
    required this.address,
  });

  factory Company.fromJson(Map<String, dynamic> json) => Company(
    department: json["department"],
    name: json["name"],
    title: json["title"],
    address: Address.fromJson(json["address"]),
  );

  Map<String, dynamic> toJson() => {
    "department": department,
    "name": name,
    "title": title,
    "address": address.toJson(),
  };
}

class Crypto {
  Coin coin;
  Wallet wallet;
  Network network;

  Crypto({
    required this.coin,
    required this.wallet,
    required this.network,
  });

  factory Crypto.fromJson(Map<String, dynamic> json) => Crypto(
    coin: coinValues.map[json["coin"]]!,
    wallet: walletValues.map[json["wallet"]]!,
    network: networkValues.map[json["network"]]!,
  );

  Map<String, dynamic> toJson() => {
    "coin": coinValues.reverse[coin],
    "wallet": walletValues.reverse[wallet],
    "network": networkValues.reverse[network],
  };
}

enum Coin {
  BITCOIN
}

final coinValues = EnumValues({
  "Bitcoin": Coin.BITCOIN
});

enum Network {
  ETHEREUM_ERC20
}

final networkValues = EnumValues({
  "Ethereum (ERC20)": Network.ETHEREUM_ERC20
});

enum Wallet {
  THE_0_XB9_FC2_FE63_B2_A6_C003_F1_C324_C3_BFA53259162181_A
}

final walletValues = EnumValues({
  "0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a": Wallet.THE_0_XB9_FC2_FE63_B2_A6_C003_F1_C324_C3_BFA53259162181_A
});

enum Gender {
  FEMALE,
  MALE
}

final genderValues = EnumValues({
  "female": Gender.FEMALE,
  "male": Gender.MALE
});

class Hair {
  String color;
  Type type;

  Hair({
    required this.color,
    required this.type,
  });

  factory Hair.fromJson(Map<String, dynamic> json) => Hair(
    color: json["color"],
    type: typeValues.map[json["type"]]!,
  );

  Map<String, dynamic> toJson() => {
    "color": color,
    "type": typeValues.reverse[type],
  };
}

enum Type {
  CURLY,
  KINKY,
  STRAIGHT,
  WAVY
}

final typeValues = EnumValues({
  "Curly": Type.CURLY,
  "Kinky": Type.KINKY,
  "Straight": Type.STRAIGHT,
  "Wavy": Type.WAVY
});

enum Role {
  ADMIN,
  MODERATOR,
  USER
}

final roleValues = EnumValues({
  "admin": Role.ADMIN,
  "moderator": Role.MODERATOR,
  "user": Role.USER
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}






class Classes extends StatelessWidget {
  const Classes({super.key});

  @override
  Widget build(BuildContext context) {
    double screenheight = MediaQuery.of(context).size.height;
    double screenwidth = MediaQuery.of(context).size.width;
    Future<UsersModel> getusersApi() async{
      final response = await http.get(Uri.parse('https://dummyjson.com/users'));
      final data = jsonDecode(response.body.toString());
      if(response.statusCode == 200){
        return UsersModel.fromJson(data);
      }else{
        return UsersModel.fromJson(data);
      }
    }
    
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Whatsapp',style: TextStyle(color: Colors.white,fontSize: screenwidth * 0.08,fontWeight: FontWeight.bold),),
        actions: [
          Icon(Icons.qr_code_scanner,color: Colors.white,size: screenwidth * 0.08,),
          SizedBox(width: screenwidth * 0.04,),
          Icon(Icons.camera_alt_outlined,color: Colors.white,size: screenwidth * 0.08,),
          SizedBox(width: screenwidth * 0.04,),
          Icon(Icons.more_vert,color: Colors.white,size: screenwidth * 0.08,),
          SizedBox(width: screenwidth * 0.04,),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              height: screenheight * 0.06,
              width: screenwidth * 1,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(30)
              ),
              child: Row(
                children: [
                  SizedBox(width: screenwidth * 0.04,),
                  Icon(Icons.search,color: Colors.grey,size: screenwidth * 0.05,),
                  SizedBox(width: screenwidth * 0.02,),
                  Container(
                    height: screenheight * 0.05,
                    width: screenwidth * 0.8,
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search...',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 20
                        )
                      ),
                    ),
                  ),
                ],
              ),
            ),
            FutureBuilder(
                future: getusersApi(),
                builder: (context, snapshot) {
                  if(snapshot.hasData){
                    return ListView.builder(itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(snapshot.data!.users[index].image),
                          radius: 25,
                        ),
                        title: Text(snapshot.data!.users[index].firstName,style: TextStyle(color: Colors.white,fontSize: screenwidth * 0.05),),
                        subtitle: Text(snapshot.data!.users[index].email,style: TextStyle(color: Colors.grey,fontSize: screenwidth * 0.03),),
                        trailing: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(snapshot.data!.users[index].phone,style: TextStyle(color: Colors.green,fontSize: screenwidth * 0.03),),
                            SizedBox(height: screenheight * 0.008,),
                            Container(decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(10)
                            ),child: Padding(
                              padding: const EdgeInsets.only(left: 4,right: 4),
                              child: Text(snapshot.data!.users[index].age.toString()),
                            ))
                          ],
                        ),
                      );
                    },
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: snapshot.data!.users.length,
                    );
                  }else{
                    return CircularProgressIndicator();
                  }
                },
            )
          ],
        ),
      ),
    );
  }
}
// To parse this JSON data, do
//
//     final usersModel = usersModelFromJson(jsonString);


