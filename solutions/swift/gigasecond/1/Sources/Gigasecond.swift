import Foundation

class Gigasecond {
  let gigasecond: String

  init?(from: String) {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"

    if let input = dateFormatter.date(from: from) {
      let calendar = Calendar.current
      if let gs = calendar.date(byAdding: .second, value: 1000000000, to: input) {
        self.gigasecond = dateFormatter.string(from: gs)
      } else {
        return nil
      }
    } else {
      return nil
    }
  }

  var description: String {
    get {
      return self.gigasecond
    }
  }
}