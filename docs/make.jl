using StatisticalRethinkingCmdStanPlutoSupport, Documenter

makedocs(
    sitename = "StatisticalRethinkingCmdStanPlutoSupport.jl",
    authors = "Rob Goedman and contributors.",
    # StatisticalRethinking.jl's CmdStan extension: the Functions page shows its docstrings too.
    modules = [StatisticalRethinkingCmdStanPlutoSupport,
        Base.get_extension(StatisticalRethinking, :CmdStanExt)],
    checkdocs = :exports,
    repo = Remotes.GitHub("StatisticalRethinkingJulia", "StatisticalRethinkingCmdStanPlutoSupport.jl"),
    format = Documenter.HTML(prettyurls = haskey(ENV, "GITHUB_ACTIONS"), edit_link = "main"),
    pages = ["Home" => "index.md", "Contents" => "contents.md", "Example" => "example.md",
        "Functions" => "functions.md"],
)

deploydocs(
    repo = "github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl.git",
    devbranch = "main",
    push_preview = true,
)
