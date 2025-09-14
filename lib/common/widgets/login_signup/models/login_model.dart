class LoginModel {
  String? err;
  String? msg;
  String? token;
  String? id;
  String? type;

  LoginModel({this.err, this.msg, this.token, this.id, this.type});

  LoginModel.fromJson(Map<String, dynamic> json) {
    err = json['err'];
    msg = json['msg'];
    token = json['token'];
    id = json['id'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['err'] = err;
    data['msg'] = msg;
    data['token'] = token;
    data['id'] = id;
    data['type'] = type;
    return data;
  }
}
