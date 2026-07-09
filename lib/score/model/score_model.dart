class Score {
  Score({
    this.clockScore,
    this.clockDateTime,
    this.abcdScore,
    this.abcdDateTime,
    this.numbersScore,
    this.numbersDateTime,
    this.fruitsScore,
    this.fruitsDateTime,
  });

  final int? clockScore;
  final String? clockDateTime;
  
  final int? abcdScore;
  final String? abcdDateTime;
  
  final int? numbersScore;
  final String? numbersDateTime;

  final int? fruitsScore;
  final String? fruitsDateTime;

  @override
  String toString() {
    return 'ScoreState{clock: $clockScore, abcd: $abcdScore, numbers: $numbersScore, fruits: $fruitsScore}';
  }
}
