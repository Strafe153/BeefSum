using System;
using System.Security.Cryptography;

namespace BeefSum.Cryptography;

public class Md5Hash : ICryptographicHash
{
    private MD5 hash = new .();

    public void Update(Span<uint8> span) => hash.Update(span);

    public void Finish(String output) => hash.Finish().ToString(output);
}