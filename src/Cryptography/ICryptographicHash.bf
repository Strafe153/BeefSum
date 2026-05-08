using System;

namespace BeefSum.Cryptography;

public interface ICryptographicHash
{
    void Update(Span<uint8> span);
    void Finish(String output);
}