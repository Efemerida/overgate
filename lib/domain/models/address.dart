class Address{

  int id;
  String address;

  Address(this.id, this.address);

  @override
  String toString() {
    return 'Address{id: $id, address: $address}';
  }
}