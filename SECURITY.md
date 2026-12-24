# Security policy

## Supported versions

There are no released application versions yet. Security fixes will be applied to the latest supported release once releases begin.

## Reporting a vulnerability

Please report suspected vulnerabilities privately through GitHub's **Report a vulnerability** feature for this repository. Include affected files or versions, steps to reproduce, and potential impact. Do not publish exploit details or personal data in a public issue before a fix is available.

The maintainers will acknowledge a report, assess its impact, and coordinate disclosure. Response times cannot be guaranteed while the project is volunteer-maintained.

## Security principles

- Never commit API keys, signing keys, credentials, or private user data.
- Validate imported JSON and file paths before use.
- Keep imported documents local unless the user explicitly chooses otherwise.
- Review dependency updates and run automated dependency checks in CI.
