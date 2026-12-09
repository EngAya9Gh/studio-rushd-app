/// Credits as people read them: `30`, not `30.0`, but `2.25` stays.
String formatCredits(num value) =>
    value == value.truncate() ? '${value.toInt()}' : '$value';
