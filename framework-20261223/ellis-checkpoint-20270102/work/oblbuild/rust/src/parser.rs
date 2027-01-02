use crate::ast::*;
use std::fmt;

#[derive(Debug, Clone)]
pub struct ParseError {
    pub span: Span,
    pub message: String,
}

impl fmt::Display for ParseError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(
            f,
            "parse error at {}:{}: {}",
            self.span.line, self.span.col, self.message
        )
    }
}

impl std::error::Error for ParseError {}

#[derive(Debug, Clone, PartialEq, Eq)]
enum TokKind {
    Ident(String),
    Int(i64),
    Str(String),
    LBrace,
    RBrace,
    LParen,
    RParen,
    LBracket,
    RBracket,
    Comma,
    Eq,
    Semi,
    Eof,
}

#[derive(Debug, Clone)]
struct Tok {
    kind: TokKind,
    span: Span,
}

fn lex(src: &str) -> Result<Vec<Tok>, ParseError> {
    let bytes = src.as_bytes();
    let mut i = 0usize;
    let mut line = 1usize;
    let mut col = 1usize;
    let mut out = Vec::new();

    let advance = |i: &mut usize, line: &mut usize, col: &mut usize| -> u8 {
        let b = bytes[*i];
        *i += 1;
        if b == b'\n' {
            *line += 1;
            *col = 1;
        } else {
            *col += 1;
        }
        b
    };

    while i < bytes.len() {
        let span = Span {
            line,
            col,
            offset: i,
        };
        let b = bytes[i];
        if b.is_ascii_whitespace() {
            advance(&mut i, &mut line, &mut col);
            continue;
        }
        if b == b'#' || (b == b'/' && i + 1 < bytes.len() && bytes[i + 1] == b'/') {
            while i < bytes.len() && bytes[i] != b'\n' {
                advance(&mut i, &mut line, &mut col);
            }
            continue;
        }
        if b == b'/' && i + 1 < bytes.len() && bytes[i + 1] == b'*' {
            advance(&mut i, &mut line, &mut col);
            advance(&mut i, &mut line, &mut col);
            let mut closed = false;
            while i + 1 < bytes.len() {
                if bytes[i] == b'*' && bytes[i + 1] == b'/' {
                    advance(&mut i, &mut line, &mut col);
                    advance(&mut i, &mut line, &mut col);
                    closed = true;
                    break;
                }
                advance(&mut i, &mut line, &mut col);
            }
            if !closed {
                return Err(ParseError {
                    span,
                    message: "unclosed block comment".into(),
                });
            }
            continue;
        }
        match b {
            b'{' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::LBrace,
                    span,
                });
            }
            b'}' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::RBrace,
                    span,
                });
            }
            b'(' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::LParen,
                    span,
                });
            }
            b')' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::RParen,
                    span,
                });
            }
            b'[' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::LBracket,
                    span,
                });
            }
            b']' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::RBracket,
                    span,
                });
            }
            b',' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::Comma,
                    span,
                });
            }
            b';' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::Semi,
                    span,
                });
            }
            b'=' => {
                advance(&mut i, &mut line, &mut col);
                out.push(Tok {
                    kind: TokKind::Eq,
                    span,
                });
            }
            b'"' => {
                advance(&mut i, &mut line, &mut col);
                let mut s = String::new();
                let mut closed = false;
                while i < bytes.len() {
                    let c = advance(&mut i, &mut line, &mut col);
                    if c == b'"' {
                        closed = true;
                        break;
                    }
                    if c == b'\\' {
                        if i >= bytes.len() {
                            break;
                        }
                        let esc = advance(&mut i, &mut line, &mut col);
                        match esc {
                            b'n' => s.push('\n'),
                            b't' => s.push('\t'),
                            b'"' => s.push('"'),
                            b'\\' => s.push('\\'),
                            other => s.push(other as char),
                        }
                    } else {
                        s.push(c as char);
                    }
                }
                if !closed {
                    return Err(ParseError {
                        span,
                        message: "unterminated string literal".into(),
                    });
                }
                out.push(Tok {
                    kind: TokKind::Str(s),
                    span,
                });
            }
            b'-' | b'0'..=b'9'
                if b.is_ascii_digit()
                    || (b == b'-' && i + 1 < bytes.len() && bytes[i + 1].is_ascii_digit()) =>
            {
                let start = i;
                advance(&mut i, &mut line, &mut col);
                while i < bytes.len() && bytes[i].is_ascii_digit() {
                    advance(&mut i, &mut line, &mut col);
                }
                let text = &src[start..i];
                let val = text.parse::<i64>().map_err(|_| ParseError {
                    span,
                    message: format!("invalid integer '{text}'"),
                })?;
                out.push(Tok {
                    kind: TokKind::Int(val),
                    span,
                });
            }
            _ if b.is_ascii_alphabetic() || b == b'_' => {
                let start = i;
                advance(&mut i, &mut line, &mut col);
                while i < bytes.len() && (bytes[i].is_ascii_alphanumeric() || bytes[i] == b'_') {
                    advance(&mut i, &mut line, &mut col);
                }
                out.push(Tok {
                    kind: TokKind::Ident(src[start..i].to_string()),
                    span,
                });
            }
            _ => {
                return Err(ParseError {
                    span,
                    message: format!("unexpected character '{}'", b as char),
                });
            }
        }
    }
    out.push(Tok {
        kind: TokKind::Eof,
        span: Span {
            line,
            col,
            offset: i,
        },
    });
    Ok(out)
}

struct Parser {
    toks: Vec<Tok>,
    pos: usize,
    next_occ: usize,
}

impl Parser {
    fn new(toks: Vec<Tok>) -> Self {
        Self {
            toks,
            pos: 0,
            next_occ: 0,
        }
    }

    fn alloc_occ(&mut self) -> OccurrenceId {
        let id = OccurrenceId(self.next_occ);
        self.next_occ += 1;
        id
    }

    fn peek(&self) -> &Tok {
        &self.toks[self.pos]
    }

    fn peek_next(&self) -> &Tok {
        if self.pos + 1 < self.toks.len() {
            &self.toks[self.pos + 1]
        } else {
            &self.toks[self.pos]
        }
    }

    fn next_tok(&mut self) -> Tok {
        let t = self.toks[self.pos].clone();
        if self.pos + 1 < self.toks.len() {
            self.pos += 1;
        }
        t
    }

    fn skip_semis(&mut self) {
        while self.peek().kind == TokKind::Semi {
            self.next_tok();
        }
    }

    fn expect(&mut self, expected: TokKind, desc: &str) -> Result<Span, ParseError> {
        let t = self.next_tok();
        if t.kind == expected {
            Ok(t.span)
        } else {
            Err(ParseError {
                span: t.span,
                message: format!("expected {desc}, found {:?}", t.kind),
            })
        }
    }

    fn expect_user_ident(&mut self, role: &str) -> Result<(String, Span), ParseError> {
        let t = self.next_tok();
        match t.kind {
            TokKind::Ident(s) => {
                if let Some(msg) = retired_v8_diagnostic(&s) {
                    return Err(ParseError {
                        span: t.span,
                        message: msg.to_string(),
                    });
                }
                if DictWord::from_token(&s).is_some() {
                    return Err(ParseError {
                        span: t.span,
                        message: format!(
                            "cannot shadow reserved 32-word dictionary token '{s}' as {role}"
                        ),
                    });
                }
                Ok((s, t.span))
            }
            other => Err(ParseError {
                span: t.span,
                message: format!("expected {role} identifier, found {:?}", other),
            }),
        }
    }

    fn parse_program(&mut self) -> Result<Program, ParseError> {
        self.skip_semis();
        let model = self.parse_model()?;
        let mut declarations = Vec::new();
        let mut judgments = Vec::new();

        loop {
            self.skip_semis();
            if self.peek().kind == TokKind::Eof {
                break;
            }
            let head_tok = self.peek().clone();
            let TokKind::Ident(head) = &head_tok.kind else {
                return Err(ParseError {
                    span: head_tok.span,
                    message: format!("unexpected top-level token {:?}", head_tok.kind),
                });
            };
            if let Some(msg) = retired_v8_diagnostic(head) {
                return Err(ParseError {
                    span: head_tok.span,
                    message: msg.to_string(),
                });
            }
            match DictWord::from_token(head) {
                Some(DictWord::Prove) => {
                    self.next_tok();
                    judgments.push(self.parse_judgment(JudgmentMode::Prove, head_tok.span)?);
                }
                Some(DictWord::Refute) => {
                    self.next_tok();
                    judgments.push(self.parse_judgment(JudgmentMode::Refute, head_tok.span)?);
                }
                Some(
                    w @ (DictWord::Port
                    | DictWord::Line
                    | DictWord::Case
                    | DictWord::Word
                    | DictWord::Read),
                ) => {
                    self.next_tok();
                    let tag = match w {
                        DictWord::Port => DeclTag::Port,
                        DictWord::Line => DeclTag::Line,
                        DictWord::Case => DeclTag::Case,
                        DictWord::Word => DeclTag::Word,
                        DictWord::Read => DeclTag::Read,
                        _ => unreachable!(),
                    };
                    let (name, _) = self.expect_user_ident("binding")?;
                    self.expect(TokKind::Eq, "'='")?;
                    let value = self.parse_term()?;
                    declarations.push(Decl {
                        tag,
                        name,
                        value,
                        span: head_tok.span,
                    });
                }
                Some(other_kw) => {
                    return Err(ParseError {
                        span: head_tok.span,
                        message: format!(
                            "reserved 32-word dictionary token '{}' cannot start a statement without 'prove'/'refute' or a binding target",
                            other_kw.as_str()
                        ),
                    });
                }
                None => {
                    let (name, span) = self.expect_user_ident("binding")?;
                    self.expect(TokKind::Eq, "'=' after binding identifier")?;
                    let value = self.parse_term()?;
                    declarations.push(Decl {
                        tag: DeclTag::Bare,
                        name,
                        value,
                        span,
                    });
                }
            }
        }

        Ok(Program {
            model,
            declarations,
            judgments,
        })
    }

    fn parse_model(&mut self) -> Result<ModelDecl, ParseError> {
        let t = self.next_tok();
        match &t.kind {
            TokKind::Ident(s) if s == "model" => {}
            TokKind::Ident(s) => {
                if let Some(msg) = retired_v8_diagnostic(s) {
                    return Err(ParseError {
                        span: t.span,
                        message: msg.to_string(),
                    });
                }
                return Err(ParseError {
                    span: t.span,
                    message: format!(
                        "program must begin with 'model <Name> {{ ... }}', found '{s}'"
                    ),
                });
            }
            other => {
                return Err(ParseError {
                    span: t.span,
                    message: format!("program must begin with 'model', found {:?}", other),
                })
            }
        }
        let (name, _) = self.expect_user_ident("model")?;
        self.expect(TokKind::LBrace, "'{'")?;

        let mut ports = Vec::new();
        let mut cases = None;
        let mut compare = None;

        loop {
            self.skip_semis();
            if self.peek().kind == TokKind::RBrace {
                self.next_tok();
                break;
            }
            let item_tok = self.next_tok();
            let TokKind::Ident(kw) = &item_tok.kind else {
                return Err(ParseError {
                    span: item_tok.span,
                    message: format!(
                        "expected 'port', 'case', or 'compare' inside model, found {:?}",
                        item_tok.kind
                    ),
                });
            };
            if let Some(msg) = retired_v8_diagnostic(kw) {
                return Err(ParseError {
                    span: item_tok.span,
                    message: msg.to_string(),
                });
            }
            match DictWord::from_token(kw) {
                Some(DictWord::Port) => {
                    if self.peek().kind == TokKind::LBracket {
                        self.next_tok();
                        while self.peek().kind != TokKind::RBracket {
                            let (pname, pspan) = self.expect_user_ident("port")?;
                            let coords = if self.peek().kind == TokKind::Eq {
                                self.next_tok();
                                Some(self.parse_int_pair()?)
                            } else {
                                None
                            };
                            ports.push(PortDecl {
                                name: pname,
                                coords,
                                span: pspan,
                            });
                            if self.peek().kind == TokKind::Comma {
                                self.next_tok();
                            } else {
                                break;
                            }
                        }
                        self.expect(TokKind::RBracket, "']'")?;
                    } else {
                        let (pname, pspan) = self.expect_user_ident("port")?;
                        let coords = if self.peek().kind == TokKind::Eq {
                            self.next_tok();
                            Some(self.parse_int_pair()?)
                        } else {
                            None
                        };
                        ports.push(PortDecl {
                            name: pname,
                            coords,
                            span: pspan,
                        });
                    }
                }
                Some(DictWord::Case) => {
                    if cases.is_some() {
                        return Err(ParseError {
                            span: item_tok.span,
                            message: "duplicate 'case' declaration in model".into(),
                        });
                    }
                    if self.peek().kind == TokKind::Eq {
                        self.next_tok();
                    }
                    match &self.peek().kind {
                        TokKind::Int(n) => {
                            let val = *n;
                            let sp = self.next_tok().span;
                            if val <= 0 {
                                return Err(ParseError {
                                    span: sp,
                                    message: "case count must be positive".into(),
                                });
                            }
                            cases = Some(CaseSpec::Count(val as usize));
                        }
                        TokKind::LBracket => {
                            self.next_tok();
                            let mut names = Vec::new();
                            while self.peek().kind != TokKind::RBracket {
                                let (cname, _) = self.expect_user_ident("case")?;
                                names.push(cname);
                                if self.peek().kind == TokKind::Comma {
                                    self.next_tok();
                                } else {
                                    break;
                                }
                            }
                            self.expect(TokKind::RBracket, "']'")?;
                            if names.is_empty() {
                                return Err(ParseError {
                                    span: item_tok.span,
                                    message: "case list cannot be empty".into(),
                                });
                            }
                            cases = Some(CaseSpec::Named(names));
                        }
                        other => {
                            return Err(ParseError {
                                span: self.peek().span,
                                message: format!(
                                    "expected '[c0, ...]' or positive integer after 'case', found {:?}",
                                    other
                                ),
                            });
                        }
                    }
                }
                Some(DictWord::Compare) => {
                    if compare.is_some() {
                        return Err(ParseError {
                            span: item_tok.span,
                            message: "duplicate 'compare' declaration in model".into(),
                        });
                    }
                    if self.peek().kind == TokKind::LParen {
                        self.next_tok();
                        let edges = self.parse_term()?;
                        self.expect(TokKind::RParen, "')' after compare([[u, v], ...])")?;
                        compare = Some((CompareSpec::Edges(edges), item_tok.span));
                    } else {
                        self.expect(TokKind::Eq, "'=' or '(' after 'compare'")?;
                        let matrix = self.parse_term()?;
                        compare = Some((CompareSpec::Matrix(matrix), item_tok.span));
                    }
                }
                _ => {
                    return Err(ParseError {
                        span: item_tok.span,
                        message: format!(
                            "unexpected token '{kw}' inside model (only 'port', 'case', and 'compare' belong in a model scope)"
                        ),
                    });
                }
            }
        }

        Ok(ModelDecl {
            name,
            ports,
            cases,
            compare,
            span: t.span,
        })
    }

    fn parse_int_pair(&mut self) -> Result<(i64, i64), ParseError> {
        self.expect(TokKind::LBracket, "'[' for port pair [u, v]")?;
        let u = self.parse_signed_int()?;
        self.expect(TokKind::Comma, "',' in port pair [u, v]")?;
        let v = self.parse_signed_int()?;
        self.expect(TokKind::RBracket, "']' after port pair [u, v]")?;
        Ok((u, v))
    }

    fn parse_signed_int(&mut self) -> Result<i64, ParseError> {
        let t = self.next_tok();
        match t.kind {
            TokKind::Int(v) => Ok(v),
            other => Err(ParseError {
                span: t.span,
                message: format!("expected integer literal, found {:?}", other),
            }),
        }
    }

    fn parse_judgment(
        &mut self,
        mode: JudgmentMode,
        span: Span,
    ) -> Result<JudgmentDecl, ParseError> {
        let t = self.next_tok();
        let TokKind::Ident(head_str) = &t.kind else {
            return Err(ParseError {
                span: t.span,
                message: format!(
                    "expected dictionary judgment call after '{}'",
                    mode.as_str()
                ),
            });
        };
        if let Some(msg) = retired_v8_diagnostic(head_str) {
            return Err(ParseError {
                span: t.span,
                message: msg.to_string(),
            });
        }
        let Some(head) = DictWord::from_token(head_str) else {
            return Err(ParseError {
                span: t.span,
                message: format!(
                    "unknown judgment '{}' (must be one of the 32 dictionary tokens)",
                    head_str
                ),
            });
        };
        if !head.is_judgment_head() {
            return Err(ParseError {
                span: t.span,
                message: format!(
                    "dictionary word '{}' is not a prove/refute judgment predicate",
                    head.as_str()
                ),
            });
        }
        let args = self.parse_arg_list()?;
        if let TokKind::Ident(next_s) = &self.peek().kind {
            if next_s == "by" || next_s == "cert" {
                let sp = self.peek().span;
                return Err(ParseError {
                    span: sp,
                    message: retired_v8_diagnostic(next_s).unwrap().to_string(),
                });
            }
        }
        Ok(JudgmentDecl {
            mode,
            head,
            args,
            span,
        })
    }

    fn parse_arg_list(&mut self) -> Result<Vec<Term>, ParseError> {
        self.expect(TokKind::LParen, "'('")?;
        let mut args = Vec::new();
        while self.peek().kind != TokKind::RParen {
            args.push(self.parse_term()?);
            if self.peek().kind == TokKind::Comma {
                self.next_tok();
            } else {
                break;
            }
        }
        self.expect(TokKind::RParen, "')'")?;
        Ok(args)
    }

    fn parse_term(&mut self) -> Result<Term, ParseError> {
        let occ = self.alloc_occ();
        let t = self.peek().clone();
        match &t.kind {
            TokKind::LBrace => Err(ParseError {
                span: t.span,
                message: "untyped map/record literals '{ ... }' do not exist in Obelisk; use the 32-word dictionary constructors".into(),
            }),
            TokKind::Int(v) => {
                let val = *v;
                self.next_tok();
                Ok(Term {
                    occ,
                    span: t.span,
                    node: TermNode::Lit(Literal::Int(val)),
                })
            }
            TokKind::Str(s) => {
                let text = s.clone();
                self.next_tok();
                Ok(Term {
                    occ,
                    span: t.span,
                    node: TermNode::Lit(Literal::Str(text)),
                })
            }
            TokKind::LBracket => {
                self.next_tok();
                let mut items = Vec::new();
                while self.peek().kind != TokKind::RBracket {
                    items.push(self.parse_term()?);
                    if self.peek().kind == TokKind::Comma {
                        self.next_tok();
                    } else {
                        break;
                    }
                }
                self.expect(TokKind::RBracket, "']'")?;
                Ok(Term {
                    occ,
                    span: t.span,
                    node: TermNode::Lit(Literal::List(items)),
                })
            }
            TokKind::Ident(name) => {
                let ident = name.clone();
                if let Some(msg) = retired_v8_diagnostic(&ident) {
                    return Err(ParseError {
                        span: t.span,
                        message: msg.to_string(),
                    });
                }
                if self.peek_next().kind == TokKind::LParen {
                    self.next_tok();
                    let Some(dw) = DictWord::from_token(&ident) else {
                        return Err(ParseError {
                            span: t.span,
                            message: format!(
                                "unknown operator '{ident}' (only the 32 closed dictionary words are callable operators)"
                            ),
                        });
                    };
                    if !dw.is_callable_op() {
                        return Err(ParseError {
                            span: t.span,
                            message: format!(
                                "dictionary word '{}' is a structural directive, not an expression operator",
                                dw.as_str()
                            ),
                        });
                    }
                    let args = self.parse_arg_list()?;
                    Ok(Term {
                        occ,
                        span: t.span,
                        node: TermNode::Call(dw, args),
                    })
                } else {
                    if let Some(dw) = DictWord::from_token(&ident) {
                        if dw != DictWord::Compare {
                            return Err(ParseError {
                                span: t.span,
                                message: format!(
                                    "dictionary operator '{}' requires '(' arguments ')'",
                                    dw.as_str()
                                ),
                            });
                        }
                    }
                    self.next_tok();
                    Ok(Term {
                        occ,
                        span: t.span,
                        node: TermNode::Name(ident),
                    })
                }
            }
            other => Err(ParseError {
                span: t.span,
                message: format!("expected expression term, found {:?}", other),
            }),
        }
    }
}

pub fn parse_program(src: &str) -> Result<Program, ParseError> {
    let toks = lex(src)?;
    let mut parser = Parser::new(toks);
    parser.parse_program()
}
