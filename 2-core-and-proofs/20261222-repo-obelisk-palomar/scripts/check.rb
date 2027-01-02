# frozen_string_literal: true

require "json"
require "yaml"
require "find"

Dir.chdir(File.expand_path("..", __dir__))
packages = %w[parity-wyner hc4-nine rectangular-harper two-port-visibility]
toolchain = File.read("lean-toolchain")
abort "Unexpected Lean release" unless toolchain.strip == "leanprover/lean4:v4.36.0"
mathlib = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
count = 0

Find.find(".") do |path|
  Find.prune if %w[.work .git .lake].include?(File.basename(path))
  next unless path.end_with?(".lean")

  abort "Source symlink: #{path}" if File.symlink?(path)
  src = File.read(path)
  abort "Module header: #{path}" unless src.start_with?("module\n")
  abort "Line cap: #{path}" unless src.lines.size < 10_000
  abort "Unapproved declaration: #{path}" if src.match?(/\b(?:axiom|admit|native_decide|sorryAx|unsafe|extern)\b/)
  next if File.basename(path) == "Challenge.lean"

  abort "Unfinished proof: #{path}" if src.match?(/\bsorry\b/)
  abort "Independent proof required: #{path}" if src.match?(/^.*\bimport\s+Challenge\b/)
end

packages.each do |dir|
  Dir.chdir(dir) do
    abort dir unless File.read("lean-toolchain") == toolchain
    manifest = JSON.parse(File.read("lake-manifest.json"))
    deps = manifest.fetch("packages")
    abort dir unless deps.all? { |p| p["type"] == "git" && p["rev"].match?(/\A[0-9a-f]{40}\z/) }
    abort dir unless deps.reject { |p| p["inherited"] }.map { |p| [p["name"], p["rev"]] } == [["mathlib", mathlib]]
    cfg = JSON.parse(File.read("comparator.json"))
    abort dir unless cfg.values_at("challenge_module", "solution_module") == %w[Challenge Solution]
    abort dir unless cfg["permitted_axioms"] == %w[propext Quot.sound Classical.choice]
    info = YAML.safe_load(File.read("formalization.yaml"))
    abort dir unless info["version"] == "v0.4" && info.dig("project", "license") == "Apache-2.0"
    abort dir unless info.fetch("sources").any? && info.fetch("automation").fetch("methods").any?
    names = cfg.fetch("theorem_names")
    abort dir unless names == info.dig("alignment", "statements").map { |s| s.fetch("lean") }
    challenge = File.read("Challenge.lean")
    abort dir unless challenge.lines.size < 160 && challenge.scan(/\bsorry\b/).size == names.size
    abort dir unless challenge.lines.grep(/\bimport\b/).all? { |l| l.start_with?("public import Mathlib.") }
    [challenge, File.read("Solution.lean")].each do |src|
      ns = info.dig("alignment", "namespace")
      decls = src.scan(/^theorem (\w+)/).flatten.map { |name| "#{ns}.#{name}" }
      abort dir unless names == decls && !names.empty? && names.uniq == names
    end
    count += names.size
    puts "#{dir}: #{names.size} statements, #{challenge.lines.size} challenge lines"
  end
end
puts "#{count} statements across #{packages.size} packages"
