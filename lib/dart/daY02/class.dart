class Logger {
  final String name;
  bool mute = false;

  static final Map<String, dynamic> _cache = <String, Logger>{};

  factory Logger(String name) {
    print("Creating a new logger instance");
    return _cache.putIfAbsent(name, () => Logger._internal(name));
  }

  Logger._internal(this.name);

  factory Logger.fromJson(Map<String, dynamic> json) {
    print("Creating a new logger instance222");
    return Logger(json['name'].toString());
  }

  void log(String msg) {
    if (!mute) print('[$name] $msg');
  }
}

void main() {
  // var logger = Logger('UI');
  // logger.log('Button clicked');

  var logMap = {'name': 'UI'};
  var logger2 = Logger.fromJson(logMap);
  logger2.log('Button clicked');
}
