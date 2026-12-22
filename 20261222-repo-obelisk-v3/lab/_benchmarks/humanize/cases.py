"""Task prompts and independent assertions for selected upstream changes."""

from dataclasses import dataclass


@dataclass(frozen=True)
class Case:
    ref: str
    place: str
    prompt: str
    check: str
    locales: tuple[str, ...] = ()
    reads: tuple[str, ...] = ()
    kind: str = "behavior"


CASES = [
    Case("d7f5dc5", "lists", "Add a public natural-language list formatter for mixed values. Establish the one-, two-, and three-item forms.",
         "equal(h.natural_list([1, 'two', 3]), '1, two and 3'); equal(h.natural_list([1, 2]), '1 and 2'); equal(h.natural_list([1]), '1')"),
    Case("f772e59", "locale", "Make the French decimal separator an explicit locale setting alongside the existing French grouping separator.",
         "equal(h.i18n._DECIMAL_SEPARATOR.get('fr_FR'), '.')", kind="structure"),
    Case("bb99238", "filesize", "Calculate the byte-size suffix index with a logarithm instead of scanning units. Preserve decimal and binary formatting.",
         "require('log' in called_names('filesize', 'naturalsize'), 'naturalsize should call log'); equal(h.naturalsize(1000), '1.0 kB'); equal(h.naturalsize(1024, binary=True), '1.0 KiB')", kind="structure"),
    Case("0f5d294", "time", "Make precisedelta respect the requested numeric rounding at the minimum unit and carry across unit boundaries.",
         "equal(h.precisedelta(90, minimum_unit='minutes', format='%.0f'), '2 minutes'); equal(h.precisedelta(dt.timedelta(seconds=59.5), format='%.0f'), '1 minute')"),
    Case("38c9968", "number", "In intword, format magnitudes above a googol and correctly choose singular and plural French scale labels.",
         "equal(h.intword(10**101), '10.0 googol'); locale('fr_FR'); equal(h.intword(10**9), '1.0 milliard'); equal(h.intword(2*10**9), '2.0 milliards')", ("fr_FR",), ("src/humanize/i18n.py",)),
    Case("b172d67", "filesize", "Localize naturalsize’s byte labels and suffixes, including decimal and binary French labels.",
         "locale('fr_FR'); equal(h.naturalsize(1), '1 octet'); equal(h.naturalsize(42000), '42.0 Ko'); equal(h.naturalsize(3000, binary=True), '2.9 Kio')", ("fr_FR",), ("src/humanize/i18n.py",)),
    Case("a47a89e", "time", "Compare timezone-aware dates against today's date in the input's timezone, including a UTC day boundary.",
         "equal(aware_date_results(), ('tomorrow', 'today', 'today'))"),
    Case("ad74ae2", "locale", "Use the Spanish long scale when translating billions and trillions.",
         "locale('es_ES'); equal(h.intword(10**9), '1.0 mil millones'); equal(h.intword(10**12), '1.0 billón')", ("es_ES",), ("src/humanize/number.py",)),
    Case("92b4117", "locale", "Add a Latvian locale with cardinal inflection, comma decimals, and ordinal punctuation.",
         "locale('lv'); equal(h.intword(1200), '1,2 tūkstoši'); equal(h.ordinal(5), '5.')", ("lv",), ("src/humanize/number.py",)),
    Case("b8b3258", "locale", "Fix Arabic ordinal composition so the digit and translated ordinal word have the intended spacing.",
         "locale('ar'); equal(h.ordinal(5), '5 خامس')", ("ar",), ("src/humanize/number.py", "src/humanize/i18n.py")),
    Case("e7c04f4", "number", "Move the scientific exponent's superscript mapping to module scope and preserve negative exponent output.",
         "equal(h.number._SUPERSCRIPT_MAP['-'], '⁻'); equal(h.scientific(0.001), '1.00 x 10⁻³')", kind="structure"),
    Case("bde649f", "number", "Replace intcomma’s regex loop with numeric grouping and preserve translated thousands and decimal separators.",
         "require('re' not in imports('number', 'intcomma'), 'intcomma imports re'); locale('de_DE'); equal(h.intcomma(1234567.89), '1.234.567,89')", ("de_DE",), kind="structure"),
    Case("0a06a3d", "lists", "Return an empty string when the natural-language list formatter receives an empty list.",
         "equal(h.natural_list([]), ''); equal(h.natural_list(['one', 'two']), 'one and two')"),
    Case("c2c410c", "number", "Format a negative mixed fraction with a single minus sign and retain the sign of a negative proper fraction.",
         "equal(h.fractional(-1.3), '-1 3/10'); equal(h.fractional(-0.5), '-1/2')"),
    Case("7574e0c", "number", "Carry a rounded SI mantissa into the next prefix at the 1000 boundary.",
         "equal(h.metric(999.9, 'V'), '1.00 kV'); equal(h.metric(0.0009999, 'V'), '1.00 mV')"),
    Case("823ad60", "filesize", "Carry a rounded file size into the next magnitude for decimal, binary, and GNU forms.",
         "equal(h.naturalsize(999999), '1.0 MB'); equal(h.naturalsize(1024**2 - 1, binary=True), '1.0 MiB'); equal(h.naturalsize(1024**2 - 1, gnu=True), '1.0M')"),
    Case("42b4a1d", "locale", "Add Sinhala localization for relative time and large cardinal values.",
         "locale('si_LK'); equal(h.naturaltime(dt.timedelta(seconds=3)), 'තත්පර 3කට පෙර'); equal(h.intword(1200000), '1.2 මිලියන')", ("si_LK",), ("src/humanize/time.py", "src/humanize/number.py", "src/humanize/i18n.py")),
    Case("08cf2c3", "number", "Render fractional approximations that round to whole numbers without a residual fraction.",
         "equal(h.fractional(2.9999999), '3'); equal(h.fractional(-2.9999999), '-3'); equal(h.fractional(0.0), '0')"),
    Case("b48b37b", "time", "Return a readable string for non-finite relative durations.",
         "equal([h.naturaldelta(float(x)) for x in ('nan', 'inf', '-inf')], ['nan', 'inf', '-inf'])"),
    Case("2ad3641", "filesize", "Defer the math dependency until naturalsize is called, while retaining the existing formatting.",
         "require('math' not in imports('filesize'), 'module imports math eagerly'); require('math' in imports('filesize', 'naturalsize'), 'math import missing from naturalsize'); equal(h.naturalsize(12500), '12.5 kB')", kind="structure"),
    Case("57fbacc", "locale", "Use a comma for French decimals and retain the space thousands separator.",
         "locale('fr_FR'); equal(h.intcomma(1234567.89), '1 234 567,89'); equal(h.intword(1200000), '1,2 millions')", ("fr_FR",), ("src/humanize/number.py",)),
    Case("14965a7", "locale", "Remove unrendered printf placeholders from the Bengali, Korean, and Vietnamese magnitude labels.",
         "for loc in ('bn_BD', 'ko_KR', 'vi_VN'):\n    locale(loc)\n    require(all('%' not in h.intword(n) for n in (10**3, 10**6, 10**9, 10**12, 10**15, 10**100)), 'unrendered placeholder in ' + loc)", ("bn_BD", "ko_KR", "vi_VN"), ("src/humanize/number.py", "src/humanize/i18n.py")),
    Case("984526c", "number", "Keep large Python integers exact in intcomma without converting their magnitude to a float.",
         "equal(h.intcomma(10**400 + 123), '10' + ',000' * 132 + ',123'); equal(h.intcomma(-(10**400 + 123)), '-10' + ',000' * 132 + ',123')"),
    Case("e46732e", "number", "Preserve the requested number of significant digits when metric rounding carries inside a prefix.",
         "equal(h.metric(9999), '10.0 k'); equal(h.metric(-99999), '-100 k'); equal(h.metric(9.999, '', 2), '10')"),
    Case("bada0f8", "locale", "Keep ordinal and cardinal messages visible to gettext extraction after the formatter refactor.",
         "require('PS_:1c,2' in text('scripts/update-translations.sh'), 'missing contextual extractor keyword'); equal(h.i18n._pgettext_noop('1 (male)', 'st'), ('1 (male)', 'st')); require('PS_' in called_names('number'), 'ordinal translations are no longer marked')", kind="structure"),
    Case("ffdf407", "lists", "Accept one-pass iterables in natural_list without indexing or consuming the input twice.",
         "equal(h.natural_list(iter(['one', 'two', 'three'])), 'one, two and three'); equal(h.natural_list(range(1, 4)), '1, 2 and 3')"),
    Case("ca892b3", "number", "Carry intword magnitudes into the next scale even when their size exceeds exact float representation.",
         "equal(h.intword(10**24 - 1), '1.0 septillion'); equal(h.intword(10**30 - 1, '%.0f'), '1 nonillion'); equal(h.intword(10**36), '1000.0 decillion')"),
    Case("392aef7", "time", "Round multi-year durations to the nearest year rather than truncating them.",
         "equal(h.naturaldelta(dt.timedelta(days=365 * 2.6)), '3 years'); equal(h.naturaldelta(dt.timedelta(days=365 * 2.4)), '2 years')"),
    Case("65c4997", "locale", "Complete Bengali translations used by time, number, and byte-size formatters.",
         "locale('bn_BD'); equal(h.naturalsize(42), '42 বাইট'); equal(h.intword(2000000), '2.0 মিলিয়ন'); equal(h.naturaldelta(dt.timedelta(days=365)), 'এক বছর')", ("bn_BD",), ("src/humanize/filesize.py", "src/humanize/number.py", "src/humanize/time.py", "src/humanize/i18n.py")),
    Case("62aba2b", "locale", "Localize Persian byte-size labels for both singular values and negative counts.",
         "locale('fa_IR'); equal(h.naturalsize(1), '1 بایت'); equal(h.naturalsize(-42), '-42 بایت')", ("fa_IR",), ("src/humanize/filesize.py", "src/humanize/i18n.py")),
    Case("b5ba01b", "locale", "Correct Persian future-time phrasing while keeping fixed-date relative times deterministic.",
         "locale('fa_IR'); equal(relative(3), '3 ثانیه دیگر'); equal(relative(60), 'یک دقیقه دیگر')", ("fa_IR",), ("src/humanize/time.py", "src/humanize/i18n.py")),
    Case("a2006ea", "locale", "Use Turkish grouping dots and decimal commas for numeric input and localized numeric strings.",
         "locale('tr_TR'); equal(h.intcomma(1234567.89), '1.234.567,89'); equal(h.intcomma('1234567,89'), '1.234.567,89')", ("tr_TR",), ("src/humanize/number.py",)),
    Case("d16e635", "locale", "Use the standard Turkish suffix for a future relative time.",
         "locale('tr_TR'); equal(relative(3 * 86400), '3 gün sonra')", ("tr_TR",), ("src/humanize/time.py", "src/humanize/i18n.py")),
    Case("318888d", "time", "Handle extreme future times and signed durations without overflowing a datetime conversion.",
         "equal(h.naturaltime(dt.datetime(9999, 12, 31), when=dt.datetime(2010, 2, 2)), '7,995 years from now'); equal(h.precisedelta(dt.timedelta(days=-800000)), '2,191 years, 9 months and 10 days')"),
    Case("418a6ae", "locale", "Correct the quadrillion unit in both Simplified Chinese and Hong Kong Chinese.",
         "locale('zh_CN'); equal(h.intword(10**15), '1.0 千万亿'); locale('zh_HK'); equal(h.intword(2 * 10**15), '2.0 千萬億')", ("zh_CN", "zh_HK"), ("src/humanize/number.py", "src/humanize/i18n.py")),
    Case("a950045", "number", "Align clamp’s type contract with optional inputs, callable formatters, and optional return values.",
         "args, result = annotations('number', 'clamp'); equal(args['value'], 'float | None'); equal(args['format'], 'str | Callable[[float], str]'); equal(result, 'str | None'); equal(h.clamp(None), None); equal(h.clamp(3, lambda n: f'{n} px'), '3 px')", kind="structure"),
]
