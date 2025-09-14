class ProductModel {
  String? sId;
  String? cTHVal;
  String? userId;
  String? createdAt;
  String? updatedAt;
  String? itcDesc;
  double? adcRate;
  double? aidcRate;
  double? bcdRate;
  double? cessRate;
  double? chessRate;
  double? chessSpcAmts;
  double? gstcessRate;
  double? hlthRate;
  double? igstRate;
  double? safgRate;
  double? scdRate;

  ProductModel(
      {this.sId,
        this.cTHVal,
        this.userId,
        this.createdAt,
        this.updatedAt,
        this.itcDesc,
        this.adcRate,
        this.aidcRate,
        this.bcdRate,
        this.cessRate,
        this.chessRate,
        this.chessSpcAmts,
        this.gstcessRate,
        this.hlthRate,
        this.igstRate,
        this.safgRate,
        this.scdRate});

  ProductModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cTHVal = json['CTH_Val'];
    userId = json['userId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    itcDesc = json['itc_desc'];
    adcRate = json['adc_rate'];
    aidcRate = json['aidc_rate'];
    bcdRate = json['bcd_rate'];
    cessRate = json['cess_rate'];
    chessRate = json['chess_rate'];
    chessSpcAmts = json['chess_spc_amts'];
    gstcessRate = json['gstcess_rate'];
    hlthRate = json['hlth_rate'];
    igstRate = json['igst_rate'];
    safgRate = json['safg_rate'];
    scdRate = json['scd_rate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['CTH_Val'] = cTHVal;
    data['userId'] = userId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['itc_desc'] = itcDesc;
    data['adc_rate'] = adcRate;
    data['aidc_rate'] = aidcRate;
    data['bcd_rate'] = bcdRate;
    data['cess_rate'] = cessRate;
    data['chess_rate'] = chessRate;
    data['chess_spc_amts'] = chessSpcAmts;
    data['gstcess_rate'] = gstcessRate;
    data['hlth_rate'] = hlthRate;
    data['igst_rate'] = igstRate;
    data['safg_rate'] = safgRate;
    data['scd_rate'] = scdRate;
    return data;
  }
}
