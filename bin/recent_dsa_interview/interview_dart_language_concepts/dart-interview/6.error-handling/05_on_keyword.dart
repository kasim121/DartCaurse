/*
 * INTERVIEW: on keyword — typed catch
 *
 * Q: What does "on" do in catch?
 * A: on SpecificType catch (e) — catches ONLY that type (and subtypes). Others propagate.
 *
 * Q: on vs bare catch?
 * A: on FormatException — type-filtered, precise handling.
 *    catch (e) — catches everything (avoid unless truly needed).
 *
 * Q: Can you chain multiple on clauses?
 * A: Yes. First matching handler wins. Put specific types before general ones.
 *
 * Q: on Type catch (e, st)?
 * A: Yes. Second parameter is StackTrace, useful for logging.
 */

void main() {
  for (final input in ['42', 'abc', '-5']) {
    print('\nParsing: "$input"');
    try {
      final n = _parsePositiveInt(input);
      print('Success: $n');
    } on FormatException catch (e) {
      print('FormatException handler: $e');
    } on RangeError catch (e) {
      print('RangeError handler: $e');
    } on Exception catch (e) {
      print('Generic Exception handler: $e');
    }
  }
}

int _parsePositiveInt(String input) {
  final value = int.parse(input); // may throw FormatException
  if (value < 0) throw RangeError('Must be positive');
  return value;
}
