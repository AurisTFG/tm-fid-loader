enum LogLevel
{
    Info = 0,
    Success = 1,
    Warning = 2,
    Error = 3
}

namespace TextFade
{
    namespace _
    {
        const float DURATION = 3000.0f; // 3 seconds
        const array<vec4> LOG_LEVEL_COLORS = { Colors::White, Colors::Green, Colors::Yellow, Colors::Red };

        vec4 Color = Colors::White;
        string Text = "";
    }

    void Start(const string &in text, LogLevel level = LogLevel::Info, bool printToLog = true)
    {
        _::Text = text;
        _::Color = _::LOG_LEVEL_COLORS[level];

        if (!printToLog || _::Text == "")
        {
            return;
        }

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

    void Stop()
    {
        _::Text = "";
        _::Color.w = 1.0f;
    }

    void Render()
    {
        UI::PushStyleColor(UI::Col::Text, _::Color);
        UI::Text(_::Text);
        UI::PopStyleColor();
    }

    void Update(float dt)
    {
        if (_::Text == "")
        {
            return;
        }

        _::Color.w -= dt / _::DURATION;
        if (_::Color.w <= 0.0f)
        {
            Stop();
        }
    }
}
