_G.config = {
    HeadSize = 20,          -- サイズ（20で十分デカい）
    TeamCheck = false,      -- 味方ヒット無効
    TargetPart = 'Head',    -- ターゲット部位（'HumanoidRootPart'に変えてもOK）
    Disabled = true,        -- 有効化
    Transparency = 0.7,     -- 透明度
    Color = BrickColor.new("Really blue"),  -- 色（青）
    Material = "Neon"       -- マテリアル
}
loadstring(game:HttpGet("https://raw.githubusercontent.com/D0LLYNHO/Hitbox/main/Universal", true))()
