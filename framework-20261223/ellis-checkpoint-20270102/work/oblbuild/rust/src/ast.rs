#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Span {
    pub line: usize,
    pub col: usize,
    pub offset: usize,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub struct OccurrenceId(pub usize);

/// Exact 32 reserved words of the Obelisk language (`ObeliskDictionary.DictWord`).
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub enum DictWord {
    // I. Sovereign Model, Port & Active 2-End State Declarations (01-05)
    Model,
    Port,
    Line,
    Case,
    Word,
    // II. Internal Question & Force-Logic Formula Constructors (06-11)
    Bit,
    Read,
    Compare,
    Other,
    Change,
    Branch,
    // III. Endogenous Sovereign Multi-End Operators (12-18)
    Turn,
    Braid,
    Produce,
    Witness,
    Compose,
    Compile,
    Enact,
    // IV. Force-Logic Semantic Operators & Preservation Judgments (19-26)
    Covers,
    Force,
    Switch,
    Perp,
    Cancel,
    Derive,
    Reuse,
    Reversible,
    // V. Shared Formation Cost & Standard Complexity Judgments (27-30)
    Build,
    Encode,
    Decide,
    PerpInf,
    // VI. Kernel Verification Directives (31-32)
    Prove,
    Refute,
}

impl DictWord {
    pub const ALL: [DictWord; 32] = [
        Self::Model,
        Self::Port,
        Self::Line,
        Self::Case,
        Self::Word,
        Self::Bit,
        Self::Read,
        Self::Compare,
        Self::Other,
        Self::Change,
        Self::Branch,
        Self::Turn,
        Self::Braid,
        Self::Produce,
        Self::Witness,
        Self::Compose,
        Self::Compile,
        Self::Enact,
        Self::Covers,
        Self::Force,
        Self::Switch,
        Self::Perp,
        Self::Cancel,
        Self::Derive,
        Self::Reuse,
        Self::Reversible,
        Self::Build,
        Self::Encode,
        Self::Decide,
        Self::PerpInf,
        Self::Prove,
        Self::Refute,
    ];

    pub fn from_token(s: &str) -> Option<Self> {
        Some(match s {
            "model" => Self::Model,
            "port" => Self::Port,
            "line" => Self::Line,
            "case" => Self::Case,
            "word" => Self::Word,
            "bit" => Self::Bit,
            "read" => Self::Read,
            "compare" => Self::Compare,
            "other" => Self::Other,
            "change" => Self::Change,
            "branch" => Self::Branch,
            "turn" => Self::Turn,
            "braid" => Self::Braid,
            "produce" => Self::Produce,
            "witness" => Self::Witness,
            "compose" => Self::Compose,
            "compile" => Self::Compile,
            "enact" => Self::Enact,
            "covers" => Self::Covers,
            "force" => Self::Force,
            "switch" => Self::Switch,
            "perp" => Self::Perp,
            "cancel" => Self::Cancel,
            "derive" => Self::Derive,
            "reuse" => Self::Reuse,
            "reversible" => Self::Reversible,
            "build" => Self::Build,
            "encode" => Self::Encode,
            "decide" => Self::Decide,
            "perp_inf" => Self::PerpInf,
            "prove" => Self::Prove,
            "refute" => Self::Refute,
            _ => return None,
        })
    }

    pub fn as_str(self) -> &'static str {
        match self {
            Self::Model => "model",
            Self::Port => "port",
            Self::Line => "line",
            Self::Case => "case",
            Self::Word => "word",
            Self::Bit => "bit",
            Self::Read => "read",
            Self::Compare => "compare",
            Self::Other => "other",
            Self::Change => "change",
            Self::Branch => "branch",
            Self::Turn => "turn",
            Self::Braid => "braid",
            Self::Produce => "produce",
            Self::Witness => "witness",
            Self::Compose => "compose",
            Self::Compile => "compile",
            Self::Enact => "enact",
            Self::Covers => "covers",
            Self::Force => "force",
            Self::Switch => "switch",
            Self::Perp => "perp",
            Self::Cancel => "cancel",
            Self::Derive => "derive",
            Self::Reuse => "reuse",
            Self::Reversible => "reversible",
            Self::Build => "build",
            Self::Encode => "encode",
            Self::Decide => "decide",
            Self::PerpInf => "perp_inf",
            Self::Prove => "prove",
            Self::Refute => "refute",
        }
    }

    pub fn intrinsic_change_cost(self) -> usize {
        match self {
            Self::Change | Self::Branch | Self::Compose => 1,
            _ => 0,
        }
    }

    pub fn is_callable_op(self) -> bool {
        !matches!(self, Self::Model | Self::Case | Self::Prove | Self::Refute)
    }

    pub fn is_judgment_head(self) -> bool {
        matches!(
            self,
            Self::Covers
                | Self::Force
                | Self::Switch
                | Self::Perp
                | Self::Cancel
                | Self::Derive
                | Self::Reuse
                | Self::Reversible
                | Self::Witness
                | Self::Compose
                | Self::Compile
                | Self::Build
                | Self::Encode
                | Self::Decide
                | Self::PerpInf
        )
    }
}

/// Retired legacy `obelisk-v8` / batch-table tokens explicitly rejected by the sovereign 32-word parser.
pub fn retired_v8_diagnostic(tok: &str) -> Option<&'static str> {
    Some(match tok {
        "state" => "retired v8 token 'state': passive/idle state containers do not exist in Obelisk; declare active >=2-end states via 'line(p, q)' or live bindings",
        "action" => "retired v8 token 'action': explicit dynamics tables do not exist in Obelisk; motion is endogenous ('turn', 'braid', 'produce', 'enact', 'compose')",
        "allow" => "retired v8 token 'allow': central static permission menus do not exist; interactions occur strictly via shared fusion-boundary ports",
        "keep" => "retired v8 token 'keep': archival Memory/Record primitives do not exist; distinctions survive strictly in live configurations ('covers', 'compile', 'reversible')",
        "wire" => "retired v8 token 'wire': global spatial wire tables do not exist; multi-end states relate strictly via shared ports ('witness', 'compose', 'enact')",
        "let" => "retired token 'let': non-dictionary keyword; write '<name> = <expr>' or '<port|line|word|read|case> <name> = <expr>'",
        "probe" => "retired v8 token 'probe': non-dictionary keyword; declare observations via 'read <name> = <expr>'",
        "type" => "retired v8 token 'type': non-dictionary keyword; declare boundary ports via 'port [...]' and case domains via 'case [...]' inside 'model'",
        "assume" => "retired v8 token 'assume': non-dictionary keyword; declare binary comparison inside 'model' via 'compare = ...' or 'compare([[u, v], ...])'",
        "apply" => "retired v8 token 'apply': imperative state mutation is retired; use functional 'turn', 'braid', 'produce', or 'enact'",
        "seq" | "par" => "retired v8 block token: use functional composition or simultaneous multi-end tuples over the 32-word dictionary",
        "return" => "retired v8 token 'return': bus-routing side effects are retired; use sovereign 'enact' or 'covers'",
        "by" | "cert" => "retired v8 token: certificates are synthesized deterministically by the compiler from 'prove <goal>' / 'refute <goal>'",
        "recover" => "retired v8 token 'recover': unified under 'covers(W, q)' and 'force(W, w, q)' in the 32-word dictionary",
        "least" => "retired v8 token 'least': minimal Nerode & reversible quotients are synthesized deterministically by 'compile' and 'reversible'",
        "cup" | "cap" | "sample" | "superpose" | "inverse" | "tensor" | "heat" | "measure"
        | "realize" | "separate" | "bound" => {
            "retired unimplemented v8 placeholder token: not part of the closed 32-word computationally deterministic dictionary"
        }
        _ => return None,
    })
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Program {
    pub model: ModelDecl,
    pub declarations: Vec<Decl>,
    pub judgments: Vec<JudgmentDecl>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum CompareSpec {
    Matrix(Term),
    Edges(Term),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ModelDecl {
    pub name: String,
    pub ports: Vec<PortDecl>,
    pub cases: Option<CaseSpec>,
    pub compare: Option<(CompareSpec, Span)>,
    pub span: Span,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PortDecl {
    pub name: String,
    pub coords: Option<(i64, i64)>,
    pub span: Span,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum CaseSpec {
    Named(Vec<String>),
    Count(usize),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum DeclTag {
    Bare,
    Port,
    Line,
    Case,
    Word,
    Read,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Decl {
    pub tag: DeclTag,
    pub name: String,
    pub value: Term,
    pub span: Span,
}

/// Pure untyped-map-free literal domain (`{ ... }` record literals do not exist in `.obl`).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Literal {
    Int(i64),
    Str(String),
    List(Vec<Term>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Term {
    pub occ: OccurrenceId,
    pub span: Span,
    pub node: TermNode,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum TermNode {
    Name(String),
    Lit(Literal),
    Call(DictWord, Vec<Term>),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum JudgmentMode {
    Prove,
    Refute,
}

impl JudgmentMode {
    pub fn as_str(self) -> &'static str {
        match self {
            Self::Prove => "prove",
            Self::Refute => "refute",
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct JudgmentDecl {
    pub mode: JudgmentMode,
    pub head: DictWord,
    pub args: Vec<Term>,
    pub span: Span,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ObType {
    Bit,
    Int,
    Str,
    Port(String),
    Line(String),
    Profile(String),
    Graph(String),
    Transform(String),
    CaseDomain(usize),
    SignedWord(usize),
    Formula(usize),
    Reading,
    Quotient,
    Witness,
    Force,
    List(Box<ObType>),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Verdict {
    Proved,
    Refuted,
}

impl Verdict {
    pub fn as_str(self) -> &'static str {
        match self {
            Self::Proved => "proved",
            Self::Refuted => "refuted",
        }
    }
}
