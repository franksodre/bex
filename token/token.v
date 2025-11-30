module token

pub struct Pos {
pub mut: 
  start int = -1
  end   int = -1
  col   int = -1
}

pub struct Token {
pub mut:
  kind  Kind
  lit   string
  row   Pos
}

@[params]
pub struct OptTokenParams {
pub: 
  pos Pos = Pos{}
}

pub enum Kind {
  unknown
  eof
  literal
  number
  lt
  gt
  // parenthesis
  lparen
  rparen
  lbracket
  rbracket
  lbrace
  rbrace
  asterisk
  period
  tilde
  pipe
  ampersand
  caret // -> ^
  colon
}

pub fn new_token(k token.Kind, lit string, p OptTokenParams) Token {
  return token.Token{
    kind: k,
    lit: lit,
    row: p.pos,
  }
}

