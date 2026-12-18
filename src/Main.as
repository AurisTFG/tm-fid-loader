const bool DEV = Meta::ExecutingPlugin().Name.ToLower().EndsWith("(dev)");
const bool OP_DEV_MODE = Meta::IsDeveloperMode();

#if TMNEXT
const bool OP_EXTRACT_PERMISSION = Permissions::UseExternalProgram();
#else
const bool OP_EXTRACT_PERMISSION = true;
#endif

const string PLUGIN_NAME = "Fid Loader";
const string PLUGIN_LABEL = "\\$b1f" + Icons::FolderOpen + (DEV ? "\\$d00" : "\\$z") + " " + PLUGIN_NAME + (DEV ? " (Dev)" : "");

void Main()      { Init(); }
void OnEnabled() { Init(); }
void Init()
{
    FidLoader::Init();
}

void OnDisabled()  { CleanUp(); }
void OnDestroyed() { CleanUp(); }
void CleanUp()
{
    FidLoader::CleanUp();
}

void RenderMenu()
{
    FidLoader::MenuItem();
}

void RenderInterface()
{
    FidLoader::Render();
}

void Update(float dt)
{
    TextFade::Update(dt);
}
