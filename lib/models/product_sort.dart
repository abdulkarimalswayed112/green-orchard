/// Backend column names stay independent of the selected UI language.
enum ProductSort {
  newest('Newest', 'created_at', false),
  priceLowToHigh('Price: low to high', 'price', true),
  priceHighToLow('Price: high to low', 'price', false),
  name('Name', 'name', true);

  const ProductSort(this.label, this.column, this.ascending);
  final String label;
  final String column;
  final bool ascending;
}
