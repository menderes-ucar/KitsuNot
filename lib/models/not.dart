class Not{
  final String id;
  final String ad;
  final String icerik;

  Not({
    required this.id,
    required this.ad,
    required this.icerik,
});
  Map<String,dynamic> toMap(){
    return {
    'id':id,
    'ad':ad,
    'icerik':icerik,
  };
}
  factory Not.fromMap(Map<String,dynamic>map){
    return Not(
        id: map['id'],
        ad: map['ad'],
        icerik: map['icerik'],
    );
  }
}