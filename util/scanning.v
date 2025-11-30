module util

pub const name_char_table = get_name_char_table()

// this is from v programming language repo and it's beautiful
fn get_name_char_table() [256]bool {
  mut res := [256]bool{}
  for ch in 0..256 {
    res[ch] = u8(ch).is_letter() || ch == `_`
  }
  return res
}
