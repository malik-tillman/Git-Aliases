## git-aliases

A collection of git aliases for easier git usage.

| Name       | Command   | Description                                                                                                                                        | Usage                                           |
|------------|-----------|----------------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------------------|
| Branch Off | git bo    | Creates a new branch with a prefix and name from a remote branch. Supports shorthand remote names (rc=release-candidate, d/dv=develop, main=main). | `git bo [branch-name] [remote-branch] [prefix]` |
| Rebase     | git rb    | Rebases the current branch onto a specified remote branch. Supports shorthand remote names (rc=release-candidate, d/dv=develop, d=dev, main=main). | `git rb [remote-branch]`                        |
| Push       | git pusha | Pushes the current branch to the remote repository with confirmation. Checks for uncommitted changes and prompts for force push option.            | `git pusha`                                     |
| Push Tags  | git pt    | Pushes all tags to the remote repository.                                                                                                          | `git pt`                                        |

## How to set it

```bash
git config --global <alias>> `<Local path to alias>`
```
