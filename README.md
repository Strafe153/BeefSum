# BeefSum

BeefSum is a terminal utility for calculating and verifying SHA-256 and MD5 checksums.

## Usage

BeefSum uses the following syntax.

```bash
BeefSum <algorithm> <filePath> [hashToVerify]
```

To calculate SHA-256 hash:

```bash
BeefSum sha256 <file>
```

To verify SHA-256 hash against a value:

```bash
BeefSum sha256 <file> <hash>
```

To calculate MD5 hash:

```bash
BeefSum md5 <file>
```

To verify MD5 hash against a value:

```bash
BeefSum md5 <file> <hash>
```

## Disclaimer

Even though the program aims to be useful, it is distributed under the MIT License WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND.  
The users are solely responsible for determining the appropriateness of using or redistributing the Work and assume any risks associated with their exercise of permissions under the License.
