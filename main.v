module main

import scanner

const input = "take(bin)
  .each(|x| (~x) & 1)"

fn main() {
  mut res := scanner.new_scanner(input)
  tok := res.scan();
  println(tok)
}
