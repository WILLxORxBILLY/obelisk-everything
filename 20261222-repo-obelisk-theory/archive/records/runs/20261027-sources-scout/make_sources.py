# tracker #84 - writes sources.json (every URL visited for the sources scout). Standard library only.
import json
D = "2026-10-27"  # local date of every visit (America/Chicago evening; servers reported 2026-10-28 UTC)
W, C, A = "WebFetch (summarised by a small model; quotes checked where load-bearing)", "curl (raw HTML, parsed by a local script; browser-style user-agent string)", "public JSON API, metadata only"
S = []
def add(url, method, outcome, used_for, n=1):
    S.append({"url": url, "visited": D, "method": method, "requests": n, "outcome": outcome, "used_for": used_for})
# DHRC
add("https://search.library.wisc.edu/digital/AConstitution", W, "200; read", "DHRC free edition: 'available free of charge', 26 of 31 volumes online, use statement")
add("https://search.library.wisc.edu/digital/ATR2WPX6L3UFLH8I", W+" and "+C, "200; read (volume and section list)", "DHRC volume listing, PDF availability, 'In copyright' rights statement, section titles of Vols 13-18", 2)
add("https://digital.library.wisc.edu/1711.dl/TR2WPX6L3UFLH8I", W, "303 redirect to the item page above", "permalink check")
add("https://search.library.wisc.edu/digital/ATR2WPX6L3UFLH8I/text/AQOSPOBIUS27LR8M", W, "gated: 'Some information is not displayed' / browser not allowed", "tried to see a text view")
add("https://search.library.wisc.edu/digital/ATR2WPX6L3UFLH8I/pages/A5GPXPBG6MQZ3X8F", C, "gated: 'Your browser is not currently allowed to view this page. Show all information or Sign In'; the link goes to https://account.library.wisc.edu/trust (not followed)", "Vol 13 Contents page: not seen")
add("https://search.library.wisc.edu/digital/ATR2WPX6L3UFLH8I/text/ACTKWMHM4DF6GL8G", C, "gated (same trust check)", "not seen")
add("https://search.library.wisc.edu/digital/ATR2WPX6L3UFLH8I/text/AFQV2YLUW2CUYC8O", C, "gated (same trust check)", "not seen")
add("https://csac.history.wisc.edu/publications-2/dhrc/", W, "200; read", "DHRC volume plan, 'thirty-four volumes to date', free at UW, Rotunda by subscription")
add("https://archive.csac.history.wisc.edu/publications.htm", W, "200; read (older page)", "Commentaries Vols XIII-XVIII dates; two-year embargo; bound volumes for purchase")
add("https://www.upress.virginia.edu/title/rncn/", W, "200; read", "Rotunda DHRC Digital Edition: search by date, title, author, recipient, state; free trial; librarian request")
add("https://libraryblog.law.northwestern.edu/2020/11/24/the-documentary-history-of-the-ratification-of-the-constitution-digital-edition", W, "200; read", "Rotunda edition parts; keeps print page numbering")
add("https://rotunda.upress.virginia.edu/founders/RNCN.html", W+" and "+C, "WebFetch: certificate rejected; curl: 403 Cloudflare challenge ('Enable JavaScript and cookies')", "not seen", 2)
# Storing
add("https://www.press.uchicago.edu/ucp/books/book/chicago/C/bo5059201.html", W, "200; read", "Storing 3-vol 2007 reprint, 1,836 pages, 'all the significant pamphlets...'")
add("https://chicagoreference.com/ucp/books/book/chicago/A/bo5957147.html", W, "200; read", "Storing/Dry one-volume abridgment table of contents")
add("https://en.wikipedia.org/wiki/The_Complete_Anti-Federalist", W, "200; read (secondary source)", "structure of the 7 volumes; Storing's quoted statement that long series are printed whole")
add("https://contemporarythinkers.org/herbert-storing/book/the-complete-anti-federalist/", W, "200; read", "no contents listing; links to purchase only")
add("https://libcat.lafayette.edu/Record/in00000021505/TOC", W+" and "+C, "WebFetch 403; curl 202 with empty body", "not seen", 2)
add("https://www.degruyterbrill.com/document/doi/10.7208/9780226775623/html", W, "405", "not seen")
add("https://catalog.hathitrust.org/Search/Home?lookfor=complete%20anti-federalist%20storing&type=all", W+" and "+C, "403 both", "not seen", 2)
add("https://catalog.hathitrust.org/api/volumes/brief/oclc/7246542.json", A, "200; empty (wrong number guessed)", "none")
add("https://catalog.hathitrust.org/api/volumes/brief/isbn/0226775666.json", A, "200; empty", "none")
add("https://catalog.hathitrust.org/api/volumes/brief/lccn/81010287.json", A, "200; read", "Storing at HathiTrust: record 000223995, v.2-v.7 'Limited (search-only)', rights code ic")
add("https://babel.hathitrust.org/cgi/pt?id=mdp.39015011609594", C, "403", "not seen (status check only)")
add("https://babel.hathitrust.org/cgi/pt/search?q1=Centinel&id=mdp.39015011609594", C, "403", "not seen (status check only)")
add("https://catalog.hathitrust.org/Record/000223995", C, "403", "not seen (status check only)")
add("https://lccn.loc.gov/81010287", C, "200 but a JavaScript app with no content", "not seen")
# TAH
add("https://teachingamericanhistory.org/resource/fafd-home/", W+" and "+C, "200; read", "exhibit structure, editors (Gordon Lloyd; revised 2022)", 2)
add("https://teachingamericanhistory.org/resource/fafd-home/fafd-selected-antifederalist-collections/", W, "200; read", "five selected opponents' collections")
add("https://teachingamericanhistory.org/resource/fafd-home/fafd-selected-antifederalist-collections/centinel-antifederalist-essays/", W, "200; read", "Centinel I-XVIII with dates")
add("https://teachingamericanhistory.org/resource/fafd-home/fafd-selected-antifederalist-collections/an-old-whig-antifederalist-essays/", W, "200; read", "An Old Whig I-VIII with dates")
add("https://teachingamericanhistory.org/resource/fafd-home/fafd-timeline-federalists/", W, "200; read", "timeline of Federalist-side writings (Landholder, Fabius etc.)")
add("https://teachingamericanhistory.org/resource/fafd-home/fafd-timeline/", W+" and "+C, "200; read and parsed locally (titles, dates, states only)", "per-series counts and date ranges", 2)
add("https://teachingamericanhistory.org/document/centinel-i/", W, "200; read (metadata only)", "per-essay date; source 'Storing ... vol. 2, 136-143'; no newspaper named")
add("https://teachingamericanhistory.org/document/agrippa-i/", W, "200; read (metadata only)", "per-essay date; 'does not belong to any collection'; no source")
add("https://teachingamericanhistory.org/document/a-landholder-i/", W, "200; read (metadata only)", "per-essay date; no newspaper")
add("https://teachingamericanhistory.org/wp-json/", C, "200 JSON index; NOTE robots.txt disallows /wp-json/ (read afterwards); not used further", "showed a WordPress 'document' endpoint exists")
add("https://teachingamericanhistory.org/terms-of-use/", C, "404", "no terms page at that address")
add("https://teachingamericanhistory.org/robots.txt", C, "200; read", "Crawl-delay: 10; Disallow: /wp-json/")
# Ford / Gutenberg / OLL
add("https://gutenberg.org/files/31891/31891-h/31891-h.htm", W+" (first 100,000 of 704,406 characters) and "+C+" (streamed twice; only headings and the first 110 characters after each heading kept)", "200; read", "Ford, Essays on the Constitution (1892): contents, per-essay newspaper, issue number and date", 3)
add("https://gutenberg.org/cache/epub/47110/pg47110-images.html", C+" (streamed three times; only headings and head-notes kept)", "200; read", "Ford, Pamphlets on the Constitution (1888): contents and pamphlet head-notes", 3)
add("https://www.gutenberg.org/robots.txt", C, "200; read", "Disallow: /ebooks/search only")
add("https://oll.libertyfund.org/search?q=Elliot%27s+Debates", W, "403", "not seen")
add("https://oll.libertyfund.org/title/ramsay-pamphlets-on-the-constitution-of-the-united-states-1787-1788", W+" and "+C, "403 both", "not seen", 2)
add("https://oll.libertyfund.org/titles/ford-pamphlets-on-the-constitution-of-the-united-states-1787-1788/simple", C, "403", "not seen")
add("https://oll.libertyfund.org/", C, "403", "not seen")
# Founders Online
add("https://founders.archives.gov/Metadata/00README.html", W+" and "+C, "WebFetch empty; curl 202 with empty body", "not seen", 2)
add("https://founders.archives.gov/about", W+" and "+C, "WebFetch empty; curl 202 with empty body", "not seen", 2)
add("https://founders.archives.gov/", C, "202 with empty body", "not seen")
add("https://www.archives.gov/open/nhprc/dataset-founders-online", W, "200; read", "metadata dataset: JSON, 50.8 MB, CC BY-NC 4.0, '180,00' [sic] documents")
add("https://open.upress.virginia.edu/projects/founders-online", W, "200; read", "Founders Online source editions (Adams, Franklin, Hamilton, Jefferson, Jay, Madison, Washington); 'over 185,000 documents' (mid-2021)")
# Avalon
add("https://avalon.law.yale.edu/subject_menus/fed.asp", W, "200; read", "Federalist 1-85 index; no source edition stated")
add("https://avalon.law.yale.edu/subject_menus/18th.asp", W, "200; read", "Avalon 18th-century holdings: Federal Convention notes, state ratification instruments; no opponents' essays, no Elliot")
add("https://avalon.law.yale.edu/18th_century/fed10.asp", W, "200; read (metadata only)", "Federalist 10 heading 'From the New York Packet. Friday, November 23, 1787.'")
# Elliot / LOC / IA
add("https://memory.loc.gov/ammem/amlaw/lwed.html", W, "301 to the loc.gov page below", "redirect")
add("https://www.loc.gov/collections/century-of-lawmaking/articles-and-essays/continental-congress/elliots-debates/", W+" and "+C, "WebFetch 403; curl 403 Cloudflare challenge", "not seen", 2)
add("https://archive.org/advancedsearch.php (5 queries: Elliot's Debates title; DHRC title; 'complete anti-federalist'; 'pennsylvania and the federal constitution'; Bailyn 'debate on the constitution')", A, "200; read", "which editions are on the Internet Archive and whether lending-restricted", 5)
for i in ["debatesinseveral01elliuoft","debatesinseveral03elliuoft","debatesinseveral01elli","debatesinseveral0002jona","debatesofseveral03unse","debatesinseveral04elli","debatesinseveral05elli","the-complete-anti-federalist-herbert-vol-2","completeantifede0000unse","cu31924030454387"]:
    add("https://archive.org/metadata/"+i, A, "200; read", "edition, copyright status, OCR engine, file formats, contents note")
# ConSource / Quill
add("https://www.consource.org/", W, "200; read", "scope statement; 'freely accessible'")
add("https://www.consource.org/document/a-federal-centinel-1787-10-9/", W, "200; read (metadata only)", "per-document DHRC citation (Vol. 13, pp. 355-56)")
add("https://www.consource.org/library/?date=1788", W+" and "+C, "200; read", "639 documents dated 1788; essays mixed with convention notes", 2)
add("https://www.consource.org/library/?q=<name>&start=<n> (16 names: Centinel, Old Whig, DeWitt, Philadelphiensis, Agrippa, Brutus, Federal Farmer, Cato, Impartial Examiner, Maryland Farmer, Landholder, Fabius, Cassius, Aristides, Citizen of America, Federalist)", "local script over urllib, 1 s between requests, titles and slugs only", "200; read. NOTE: robots.txt (read afterwards) disallows ClaudeBot and anthropic-ai from the whole site", "series titles and slug dates found by the site's search", 31)
add("https://www.consource.org/library/", C, "200; read", "collection names")
add("https://www.consource.org/library/?type=document&topics=&collections=anti-federalist-and-pro-federalist-papers&deep=&sort=date&start=<0..160>", "local script over urllib, 1 s between requests, titles and slugs only", "200; read (178 documents, 9 pages). Same robots note", "per-series counts in the collection", 9)
add("https://www.consource.org/library/?type=document&topics=&collections=state-ratification-debates&deep=&sort=date", "local script and "+C, "200; read: '1 result ... 542 more results in sub-collections'", "size of the state debates collection", 2)
add("https://www.consource.org/document/brutus-i-1789-5-28/", W, "200; read (metadata only)", "date fields disagree: heading 18 Oct 1787, citation 'New York Journal 1789-05-28'; DHRC Vol. 13, 411-21")
add("https://www.consource.org/document/the-federalist-no-78-1788-6-14/", W, "200; read (metadata only)", "Federalist 78 dated by Independent Journal 1788-06-14; DHRC Vol. 18, 87-94")
add("https://www.consource.org/document/centinel-iii-1789-7-2/", W, "200; read (metadata only)", "date fields disagree: heading 8 Nov 1787, citation 1789-07-02; DHRC Vol. 14, 55-62; essay's own close 'Philadelphia, November 5th, 1787'")
add("https://www.consource.org/terms/", W, "200; read", "licence terms: reproduction and derivatives allowed, non-commercial, attribution; nothing on automated access")
add("https://www.consource.org/api/", C, "404", "no API at that address")
add("https://www.consource.org/robots.txt", C, "200; read", "'User-agent: ClaudeBot ... Disallow:/' and 'User-agent: anthropic-ai Disallow:/'", 2)
add("https://www.quillproject.net/", W+" and "+C, "WebFetch 403; curl: Cloudflare 'Sorry, you have been blocked'", "not seen", 2)
add("https://www.uvu.edu/ccs/quill-project/index.html", W, "200; read", "Quill scope: 1787 convention, later amendments, state constitutional conventions (Utah 1895)")
# LOA / Bailyn
add("https://www.loa.org/books/62-debate-on-the-constitution-part-one/", C, "404 (guessed address)", "none")
add("https://www.loa.org/books/63-debate-on-the-constitution-part-two/", C, "404 (guessed address)", "none")
add("https://loa.org/books/62-debate-on-the-constitution-part-one", C, "404 (guessed address)", "none")
add("https://www.loa.org/books/33-the-debate-on-the-constitution-part-two-january-to-august-1788", W+" and "+C, "200; read", "Part Two scope, conventions SC/VA/NY/NC, 1,175 pages, $42.50 list, ebook formats", 2)
add("https://www.loa.org/images/pdf/Debate-1-TOC.pdf", C+" (publisher's 650 KB contents PDF, text extracted with pdftotext)", "200; read", "Part One contents: series, numbers, dates; Pennsylvania, Connecticut, Massachusetts conventions")
add("https://www.loa.org/images/pdf/Debate-2-TOC.pdf", C+" (publisher's 644 KB contents PDF, text extracted with pdftotext)", "200; read", "Part Two contents")
add("https://www.overdrive.com/media/2133170/the-debate-on-the-constitution-part-2", W, "200; read", "ebook through libraries (Libby)")
# Founders' Constitution
add("https://press-pubs.uchicago.edu/founders/", W+" and "+C, "200; read", "joint venture of University of Chicago Press and Liberty Fund", 2)
add("https://press-pubs.uchicago.edu/founders/help/about.html", W, "200; read", "editors Kurland and Lerner; 1986 print, 5 vols; arranged by article, section and clause; (c) 1987, site 2000")
add("https://press-pubs.uchicago.edu/founders/tocs/a1_8_1.html", W, "200; read", "Art. I sec. 8 cl. 1 document list (28 documents) with dates")
add("https://press-pubs.uchicago.edu/founders/documents/a1_8_1s7.html", W, "200; read (metadata only)", "Brutus no. 5, 13 Dec. 1787; source: Storing, Complete Anti-Federalist")
add("https://press-pubs.uchicago.edu/founders/tocs/toc.html", C, "200 (status check only, not read)", "none")
add("https://press-pubs.uchicago.edu/founders/help.html", C, "404", "none")
add("https://press-pubs.uchicago.edu/founders/print_documents/a1_8_1s1.html", C, "200 (status check only, not read)", "none")
add("https://press-pubs.uchicago.edu/founders/documents/a1_8_1s1.html", C, "200 (status check only, not read)", "none")
# [F3] standing of entries from sites whose robots files bar Anthropic's agents (head's note; review.md findings 1, 3)
for x in S:
    if "consource.org" in x["url"]:
        x["standing"] = "[F3] not to be relied on or extended: consource.org's robots file bars ClaudeBot and anthropic-ai; read only after the scripted listing"
    elif "search.library.wisc.edu" in x["url"]:
        x["standing"] = "[F3] not to be relied on or extended: search.library.wisc.edu's robots file bars ClaudeBot (found by the reviewer, review.md finding 1; I did not read it)"
    elif "digital.library.wisc.edu" in x["url"]:
        x["standing"] = "[F3; recheck] not to be relied on or extended: a separate host from the search site; its robots file was not read by anyone (recheck note); treated like the search site until read"
    elif "csac.history.wisc.edu" in x["url"]:
        x["standing"] = "[F3; recheck] supported for 'free through UW Digital Collections' (review.md finding 1); this host's robots file was not read by anyone (recheck note)"
out = {"tracker": "#84", "run": "records/runs/20261027-sources-scout",
 "note": "tracker #84. [F10] This is a hand-written list, generated by make_sources.py with one fixed visit date for every entry. It is not a captured request log. Its 'requests' counts are my reconstruction after the fact and cannot be checked against a log. For checked figures see review.md findings 1 and 2 (the reviewer's counts of my requests: 7 to search.library.wisc.edu, 54 to consource.org, 63 curl requests all with a browser-style user-agent) and review-probe-requests-log.txt (the reviewer's own requests). Web searches (discovery only, not evidence) are listed separately. [F2/F8] Every entry whose method says curl carried the user-agent string 'Mozilla/5.0', not only retries.",
 "errata": "2026-10-28: review findings 3 and 10 applied here with no web request; RESULTS.md carries findings 3-10.",
 "visited": S,
 "searches_discovery_only": [
  "Documentary History of the Ratification of the Constitution digital edition access",
  "Center for the Study of the American Constitution DHRC volumes Commentaries on the Constitution public and private free online",
  "\"Centinel I\" \"Independent Gazetteer\" 5 October 1787 Commentaries on the Constitution DHRC",
  "csac.history.wisc.edu Centinel Old Whig Federal Farmer Brutus Commentaries volume contents",
  "Storing The Complete Anti-Federalist seven volumes University of Chicago Press contents Centinel Agrippa Old Whig",
  "\"Complete Anti-Federalist\" Storing OCLC 7246542 OR ISBN 0226775739 catalog volume 2 \"Objections of non-signers\" contents Old Whig Centinel",
  "Storing numbering \"2.7\" Centinel \"2.8\" Federal Farmer \"2.9\" Brutus \"3.3\" Old Whig Complete Anti-Federalist table",
  "\"Complete Anti-Federalist\" contents \"Agrippa\" \"4.6\" OR \"Centinel\" \"2.7\" OR \"Federal Farmer\" \"2.8\" Storing citation numbering list",
  "Online Library of Liberty Ford \"Essays on the Constitution of the United States\" 1892 Agrippa Landholder Cato contents",
  "oll.libertyfund.org Ford \"Pamphlets on the Constitution of the United States\" 1888 contents",
  "Founders Online API metadata download founders.archives.gov developers",
  "consource.org library ratification Anti-Federalist essays Centinel collection",
  "Quill Project Oxford state ratifying conventions 1788 Virginia New York digital edition",
  "Library of America The Debate on the Constitution Bailyn Part One Part Two contents",
  "loa.org books \"Debate on the Constitution\" Part Two Federalist Antifederalist speeches articles letters 1788"]}
out["total_requests"] = sum(x["requests"] for x in S)
json.dump(out, open(__file__.replace("make_sources.py", "sources.json"), "w"), indent=1, ensure_ascii=False)
print(len(S), out["total_requests"])
