class Cell {
  const Cell({
    this.colorIndex,
    this.clueNumber,
  });

  final int? colorIndex;
  final int? clueNumber;

  bool get isEmpty => colorIndex == null;

  Cell copyWith({
    int? colorIndex,
    bool clearColor = false,
    int? clueNumber,
  }) {
    return Cell(
      colorIndex: clearColor ? null : (colorIndex ?? this.colorIndex),
      clueNumber: clueNumber ?? this.clueNumber,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is Cell &&
        other.colorIndex == colorIndex &&
        other.clueNumber == clueNumber;
  }

  @override
  int get hashCode => Object.hash(colorIndex, clueNumber);
}
