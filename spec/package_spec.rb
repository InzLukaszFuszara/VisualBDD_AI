# SPDX-FileCopyrightText: 2026 SketchLinux contributors
# SPDX-License-Identifier: LGPL-3.0-or-later
RSpec.describe "Gem distribution" do
  it "ships the licence, CLI and review template from the standalone repository" do
    gem = Gem::Specification.load(File.expand_path("../VisualBDD_AI.gemspec", __dir__))
    expect(gem.homepage).to eq("https://github.com/InzLukaszFuszara/VisualBDD_AI")
    expect(gem.runtime_dependencies.map(&:name)).to include("base64")
    expect(gem.files).to include("LICENSES/LGPL-3.0-or-later.txt", "exe/visualbdd_ai",
                                 "templates/claude/skills/visual-review/SKILL.md")
  end
end
