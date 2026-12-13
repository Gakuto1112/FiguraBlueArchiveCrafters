---@class Character25b.ExSkill1Particle : SpawnObject Exスキル1で使用する独自定義のパーティクルのクラス
---@field package object SpriteTask インスタンスで制御するスプライト
---@field package type number パーティクルの種類（1か2）
---@field package lifeTimeCount integer このパーティクルの出現時間
---@field package currentPos Vector2 このパーティクルの現在位置
---@field package nextPos Vector2 このパーティクルの次の位置
---@field package velocity Vector2 このパーティクルの速度
---@field package size Vector2 パーティクルのサイズ
local ExSkill1Particle = {
    ---コンストラクタ
    ---@param type number パーティクルの種類（1か2）
    ---@param pos Vector2 画面上パーティクルの初期座標
    ---@param velocity Vector2 パーティクルの初速
    ---@param size Vector2 パーティクルのサイズ
    ---@return Character25b.ExSkill1Particle
    new = function (type, pos, velocity, size)
        ---@type Character25b.ExSkill1Particle
        local instance = MiscUtils.instantiate(Character25b_ExSkill1Particle, SpawnObject)

        instance.object = models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffectSpriteArea:newSprite(instance.uuid)
        instance.type = type
        instance.lifeTimeCount = 0
        instance.currentPos = pos:copy()
        instance.nextPos = instance.currentPos:copy()
        instance.velocity = velocity:copy()
        instance.size = size:copy()

        instance.callbacks = {
            ---@param self Character25b.ExSkill1Particle
            onInit = function (self)
                self.object:setTexture(textures["textures.ex_skill_1"])
                self.object:setDimensions(textures["textures.ex_skill_1"]:getDimensions())
                self.object:setSize(self.size)
                if self.type == 1 then
                    self.object:setRegion(9, 9)
                    self.object:setUVPixels(51, 38)
                else
                    self.object:setRegion(5, 5)
                    self.object:setUVPixels(60, 38)
                end
            end;

            ---@param self Character25b.ExSkill1Particle
            onDeinit = function (self)
                models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffectSpriteArea:removeTask(self.uuid)
            end;

            ---@param self Character25b.ExSkill1Particle
            onTick = function (self)
                self.currentPos = self.nextPos:copy()
                self.nextPos = self.currentPos:copy():add(self.velocity)
                self.lifeTimeCount = self.lifeTimeCount + 1
                if self.lifeTimeCount == 24 then
                    self.shouldDeinit = true
                end
            end;

            ---@param self Character25b.ExSkill1Particle
            onRender = function (self, delta)
                self.object:setPos(self.nextPos:copy():sub(self.currentPos):scale(delta):add(self.currentPos):add(self.size:copy():scale(0.5)):augmented(0))
            end;
        }

        return instance
    end;
}

return ExSkill1Particle
