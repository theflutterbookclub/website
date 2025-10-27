class Testimonial {
  final String image;
  final String name;
  final String position;
  final String quote;

  Testimonial({
    required this.image,
    required this.name,
    required this.position,
    required this.quote,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Testimonial &&
          runtimeType == other.runtimeType &&
          quote == other.quote;

  @override
  int get hashCode => quote.hashCode;
}
