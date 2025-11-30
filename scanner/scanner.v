module scanner

import token
import util

pub struct Scanner {
pub mut:
  buffer      string
  pos         int 
  npos        int
  cur_ln      int = -1
  col_pos     int
  last_nl_pos int
}

pub fn new_scanner(buf string) &Scanner {
  mut s := &Scanner{
    buffer: buf,
    cur_ln: 1
  }
  // s.scan_buffered_tokens()
  return s
}

// EOF check

fn (s &Scanner) look_ahead(idx int) u8 {
  if s.pos + idx < s.buffer.len {
    return s.buffer[s.pos + idx]
  } else {
    return `\0`
  }
}

fn (mut s Scanner) lit_name() (string, int, int) {
  start := s.pos
  s.pos++
  for s.pos < s.buffer.len {
    ch := s.buffer[s.pos]
    if util.name_char_table[ch] {
      s.pos++
      continue
    }
    break
  }
  name := s.buffer[start..s.pos]
  s.pos-- // to eliminate the non literal extra value
  return name, start - s.last_nl_pos, s.pos - s.last_nl_pos
}

fn (mut s Scanner) scan_digit() (string) {
  start := s.pos
  s.pos++
  for s.pos < s.buffer.len {
    ch := s.buffer[s.pos]
    if ch.is_digit() {
      s.pos++
      continue
    }
    break
  }
  seq := s.buffer[start..s.pos]
  s.pos--
  return seq
}

@[inline]
fn (mut s Scanner) current_pos_based_on_col() int {
   return s.pos - s.last_nl_pos 
}

fn (mut s Scanner) skip_whitespaces() {
  for s.pos < s.buffer.len {
    if s.buffer[s.pos] == ` ` {
      s.pos++
      println("spaces")
      // continue
    } 

    println("newLine")
    // else if s.buffer[s.pos] == `\n` { // move this to a apropriate function
    //   s.pos++
    //   s.cur_ln++
    //   s.last_nl_pos = s.pos
    //   continue
    // }
    break
  }
}

pub fn (mut s Scanner) scan() []token.Token {
  mut tok := []token.Token{}
  for {
    if s.pos >= s.buffer.len {
      tok << token.new_token(.eof, "eof")
      break
    }
    mut ch := s.buffer[s.pos]
    // next_char := s.buffer[s.pos + 1]

    if util.name_char_table[ch] {
      name, start, end := s.lit_name()
      tok << token.new_token(.literal, name, pos: token.Pos{start: start + 1, end: (end + 1), col: s.cur_ln })
      s.pos++
      // continue
    }

    if ch.is_digit() {
      digit := s.scan_digit()
      tok << token.new_token(.number, digit)
      s.pos++
    }

    s.skip_whitespaces()
    s.col_pos = 0

    match ch {
      `(` {
        s.pos++
        tok << token.new_token(.lparen, "(", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `)` {
        s.pos++
        tok << token.new_token(.rparen, ")", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `{` {
        s.pos++
        tok << token.new_token(.lbrace, "{", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `}` {
        s.pos++
        tok << token.new_token(.rbrace, "}", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `[` {
        s.pos++
        tok << token.new_token(.lbracket, "[", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `]` {
        s.pos++
        tok << token.new_token(.rbracket, "]", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `.` {
        s.pos++
        tok << token.new_token(.period, ".", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `*` {
        s.pos++
        tok << token.new_token(.asterisk, "*", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `&` {
        s.pos++
        tok << token.new_token(.ampersand, "&", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `~` {
        s.pos++
        tok << token.new_token(.tilde, "~", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `^` {
        s.pos++
        tok << token.new_token(.caret, "^", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `:` {
        s.pos++
        tok << token.new_token(.colon, ":", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      `|` {
        s.pos++
        tok << token.new_token(.pipe, "|", pos: token.Pos{start: s.col_pos, end: s.col_pos, col: s.cur_ln })
        continue
      }
      else {}
    }
  }
  return tok
}
