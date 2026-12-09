extern crate chrono;

use chrono::DateTime;
use chrono::Duration;
use chrono::UTC;

pub fn after(date: DateTime<UTC>) -> DateTime<UTC> {
  return date + Duration::seconds(1_000_000_000);
}