double getRowHeight({
  required int numberOfTextField,
  required int numberOfDropDown,
  required double height,
}) {
  int temHeight = 45 + (60 * numberOfDropDown) + (95 * numberOfTextField) + 50;
  if (temHeight < height) {
    return temHeight / 1;
  } else {
    return height * 0.9;
  }
}
