# Agent testers

AI agents that play a mobile game on emulated phones and report what they find.
Based on the open source project *mobile-agent-testers* by Pierre Raffalli (MIT, see `LICENSE`).

- The app under test is stored encrypted in the releases. The key is a secret of this repository.
- The reports are encrypted too: only the holder of the private key can read them.
- Runs are started by hand (`workflow_dispatch`) by the maintainers.

The encrypted apps and the game they contain are not covered by the MIT license.
