enum LogLevel
{
    Info = 0,
    Success = 1,
    Warning = 2,
    Error = 3
}

void PrintToLog(const string &in text, LogLevel level)
{
    switch (level)
    {
        case LogLevel::Info:
            trace(text);
            break;
        case LogLevel::Success:
            print(text);
            break;
        case LogLevel::Warning:
            warn(text);
            break;
        case LogLevel::Error:
            error(text);
            break;
    }
}
