class UserModel {
    String id;
    String name;
    DateTime dob;
    String gender;
    String email;
    String phone;
    String password;
    String status;

    UserModel({
        required this.id,
        required this.name,
        required this.dob,
        required this.gender,
        required this.email,
        required this.phone,
        required this.password,
        required this.status,
    });

    factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        name: json["name"],
        dob: DateTime.parse(json["dob"]),
        gender: json["gender"],
        email: json["email"],
        phone: json["phone"],
        password: json["password"],
        status: json["status"],
    );
}