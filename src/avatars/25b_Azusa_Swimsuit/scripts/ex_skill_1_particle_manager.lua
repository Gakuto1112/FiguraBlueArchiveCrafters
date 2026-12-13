---@class Character25b.ExSkill1ParticleManager : SpawnObjectManager Exスキル1で使用する独自定義のパーティクルのマネージャークラス
local ExSkill1ParticleManager = {
    ---コンストラクタ
    ---@return Character25b.ExSkill1ParticleManager
    new = function ()
        ---@type Character25b.ExSkill1ParticleManager
        local instance = MiscUtils.instantiate(Character25b_ExSkill1ParticleManager, SpawnObjectManager)

        instance.managerName = "ex_skill_1_particle"

        return instance
    end;

    ---独自定義のパーティクルのインスタンスを生成して返す。
    ---@param type number パーティクルの種類（1か2）
    ---@param pos Vector2 画面上パーティクルの初期座標
    ---@param velocity Vector2 パーティクルの初速
    ---@param size Vector2 パーティクルのサイズ
    ---@return Character25b.ExSkill1Particle instance 生成したインスタンス
    getObject = function (_, type, pos, velocity, size)
        return Character25b_ExSkill1Particle.new(type, pos, velocity, size)
    end;
}

return ExSkill1ParticleManager