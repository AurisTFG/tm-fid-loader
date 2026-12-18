namespace Utils
{
    namespace _
    {
        const uint64 YIELD_AFTER_MS = 10;

        uint64 LastYield = Time::Now;
    }

    void YieldIfNeeded()
    {
        if (Time::Now - _::LastYield >= _::YIELD_AFTER_MS)
        {
            _::LastYield = Time::Now;
            yield();
        }
    }
}
