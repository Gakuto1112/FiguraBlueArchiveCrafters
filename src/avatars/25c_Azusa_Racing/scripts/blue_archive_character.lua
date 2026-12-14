---右目のテクスチャの列挙型
---@alias Character25c.RightEyeTextures
---| "NORMAL" # 通常
---| "SURPRISED" # 驚いた目（ダメージを受けたときなど）
---| "TIRED" # 疲れた目（死亡アニメーションなど）
---| "CLOSED" # 閉じた目（瞬き、睡眠中など）
---| "CENTER" # 少し反対側を見る目
---| "CLOSED2" # 閉じた目2
---| "MILD" # 和らいだ目
---| "VANITAS" # ᓀ‸ᓂ
---| "MILD_CENTER" # 和らぎつつ少し反対側を見る目

---左目のテクスチャの列挙型
---@alias Character25c.LeftEyeTextures
---| "NORMAL" # 通常
---| "SURPRISED" # 驚いた目（ダメージを受けたときなど）
---| "TIRED" # 疲れた目（死亡アニメーションなど）
---| "CLOSED" # 閉じた目（瞬き、睡眠中など）
---| "CENTER" # 少し反対側を見る目
---| "CLOSED2" # 閉じた目2
---| "MILD" # 和らいだ目
---| "VANITAS" # ᓀ‸ᓂ

---口のテクスチャの列挙型
---@alias Character25c.MouthTextures
---| "CLOSED" # 閉じた口
---| "ANXIOUS" # への口
---| "SMALL" # 小さく開いている口
---| "SMILE" # にっこり
---| "OPENED" # 開いた口

---@class (exact) Character25c : BlueArchiveCharacter キャラクターシート

---@type Character25c
local BlueArchiveCharacter = {
	basic = {
		avatarName = "25c_Azusa_Racing",

		birth = {
			month = 12,
			day = 26,
		},
	},

	faceParts = {
		rightEye = {
			NORMAL = vectors.vec2(0, 0), --必須
			SURPRISED = vectors.vec2(2, 0), --必須
			TIRED = vectors.vec2(3, 0), --必須
			CLOSED = vectors.vec2(4, 0), --必須
			CENTER = vectors.vec2(5, 0),
			CLOSED2 = vectors.vec2(7, 0),
			MILD = vectors.vec2(8, 0),
			VANITAS = vectors.vec2(10, 0),
			MILD_CENTER = vectors.vec2(11, 0),
		},

		leftEye = {
			NORMAL = vectors.vec2(0, 0), --必須
			SURPRISED = vectors.vec2(1, 0), --必須
			TIRED = vectors.vec2(2, 0), --必須
			CLOSED = vectors.vec2(3, 0), --必須
			CENTER = vectors.vec2(5, 0),
			CLOSED2 = vectors.vec2(6, 0),
			MILD = vectors.vec2(8, 0),
			VANITAS = vectors.vec2(9, 0),
		},

		mouth = {
			CLOSED = vectors.vec2(0, 0),
			ANXIOUS = vectors.vec2(1, 0),
			SMALL = vectors.vec2(2, 0),
			SMILE = vectors.vec2(3, 0),
			OPENED = vectors.vec2(4, 0),
		},
	},

	arms = {},

	skirt = {
		skirtModels = { models.models.main.Avatar.UpperBody.Body.Skirt },
	},

	gun = {
		scale = 1.4,

		gunPosition = {
			hold = {
				firstPersonPos = {
					right = vectors.vec3(0, 1.5, -7),
					left = vectors.vec3(0, 1.5, -7),
				},

				thirdPersonPos = {
					right = vectors.vec3(-1.75, -0.5, -7),
					left = vectors.vec3(1.75, -0.5, -7),
				},
			},

			put = {
				type = "HIDDEN",
			},
		},

		sound = {
			name = "minecraft:entity.firework_rocket.blast",
			pitch = 1,
		},
	},

	placementObjects = {},

	exSkill = {
		primary = {
			formationType = "SPECIAL",

			models = {
				models.models.ex_skill_1.Tank,
				ModelAlias.alias.avatar.leftArmBottom.Parasol,
				models.models.ex_skill_1.Gui,
			},

			animations = { "main", "ex_skill_1" },

			camera = {
				start = {
					rot = vectors.vec3(-10, -160, 0),
					pos = vectors.vec3(-27, 24, -85),
				},

				fin = {
					rot = vectors.vec3(-10, -117.5, 0),
					pos = vectors.vec3(-78, 22.625, -50.25),
				},
			},

			callbacks = {
				onPreAnimation = function(self)
					if not self.exSkill.primary.isInitialized then
						models.models.ex_skill_1.Tank.TankBody.BaseLeftSide4
							:newText("ex_skill_1_tank_text_1")
							:setText("§02年3組 備品")
							:setPos(0, 7, 14)
							:setRot(0, 90, 0)
							:setScale(0.55)
							:setAlignment("CENTER")
						models.models.ex_skill_1.Tank.TankBody.BaseLeftSide4
							:newText("ex_skill_1_tank_text_2")
							:setText("§0使用後、元の位置に！")
							:setPos(0, 2.25, 20)
							:setRot(0, 90, 0)
							:setScale(0.15)
							:setAlignment("CENTER")
						models.models.ex_skill_1.Tank.TankBody.Turret.TurretTank
							:newItem("ex_skill_1_tank_item_6")
							:setItem("minecraft:iron_shovel")
							:setPos(0, 0, 0.5)
							:setRot(0, 0, 45)

						self.exSkill.primary.isInitialized = true
					end

					if host:isHost() then
						local windowSize = client:getScaledWindowSize()
						local transitionTilt = math.abs(models.models.ex_skill_1.Gui.Transition.Transition2:getRot().z)
						models.models.ex_skill_1.Gui.Transition:setPos(windowSize:copy():scale(-0.5):augmented(0))
						local transitionHeight = windowSize.y / math.cos(math.rad(transitionTilt)) * 3
						models.models.ex_skill_1.Gui.Transition.Transition2:setScale(
							windowSize.x / math.cos(math.rad(transitionTilt))
								+ (windowSize.y - windowSize.x * math.sin(math.rad(transitionTilt)))
									* math.tan(math.rad(transitionTilt)),
							transitionHeight,
							1
						)

						events.RENDER:register(function()
							models.models.ex_skill_1.Gui.Transition.Transition2.Transition:setPos(
								0,
								models.models.ex_skill_1.Gui.Transition.TransitionAnimation:getAnimPos().y * 1.5,
								0
							)
						end, "ex_skill_1_render")
					end

					FaceParts:setEmotion("CENTER", "NORMAL", "ANXIOUS", 2, true)
				end,

				onAnimationTick = function(_, tick)
					if tick == 2 then
						FaceParts:setEmotion("NORMAL", "NORMAL", "ANXIOUS", 8, true)
					elseif tick == 10 then
						FaceParts:setEmotion("NORMAL", "CENTER", "ANXIOUS", 18, true)
						sounds:playSound(
							"minecraft:entity.item.pickup",
							ModelUtils.getModelWorldPos(ModelAlias.alias.avatar.root),
							1,
							1.2
						)
					elseif tick == 28 then
						FaceParts:setEmotion("CLOSED2", "CLOSED2", "ANXIOUS", 4, true)
					elseif tick == 29 and host:isHost() then
						sounds:playSound("minecraft:entity.player.attack.sweep", player:getPos(), 0.5, 0.75)
					elseif tick == 32 then
						ModelAlias.alias.avatar.leftArmBottom.Parasol.OpenedParasol:setVisible(true)
						ModelAlias.alias.avatar.leftArmBottom.Parasol.ClosedParasol:setVisible(false)
						FaceParts:setEmotion("NORMAL", "NORMAL", "ANXIOUS", 47, true)
						sounds:playSound(
							"minecraft:entity.bat.takeoff",
							ModelUtils.getModelWorldPos(ModelAlias.alias.avatar.root),
							0.5,
							2
						)
					elseif tick == 50 then
						sounds:playSound(
							"minecraft:entity.item.pickup",
							ModelUtils.getModelWorldPos(ModelAlias.alias.avatar.root),
							1,
							1.2
						)
					elseif tick == 59 then
						ModelUtils.moveTo(
							ModelAlias.alias.avatar.leftArmBottom.Parasol,
							models.models.ex_skill_1,
							ModelAlias.alias.avatar.leftArmBottom
						)
					elseif tick == 78 then
						FaceParts:setEmotion("CLOSED", "CLOSED", "NORMAL", 10, true)
						sounds:playSound(
							"minecraft:entity.item.pickup",
							ModelUtils.getModelWorldPos(ModelAlias.alias.avatar.root),
							1,
							0.7
						)
					elseif tick == 88 then
						FaceParts:setEmotion("NORMAL", math.random() > 0.75 and "CLOSED" or "NORMAL", "SMALL", 45, true)
						sounds:playSound(
							"minecraft:entity.egg.throw",
							ModelUtils.getModelWorldPos(ModelAlias.alias.avatar.root),
							1,
							1.5
						)
					elseif tick == 90 then
						local anchorPos = ModelUtils.getModelWorldPos(ModelAlias.alias.avatar.mouth)
						local bodyYaw = player:getBodyYaw()
						particles
							:newParticle("minecraft:heart", anchorPos)
							:setVelocity(vectors.rotateAroundAxis(bodyYaw * -1 - 53.5, 0, -0.3, 0.4, 0, 1, 0))
						for i = 0, 35 do
							local t = math.rad(i * 10)
							local x = -16 * math.sin(t) ^ 3
							local y = 13 * math.cos(t) - 5 * math.cos(2 * t) - 2 * math.cos(3 * t) - math.cos(4 * t)
							local scale = 0.15 / 16

							particles
								:newParticle("minecraft:dust 1 1 1 1", anchorPos)
								:setScale(1)
								:setVelocity(
									vectors.rotateAroundAxis(
										bodyYaw * -1 - 57.5,
										vectors.rotateAroundAxis(30, x * scale, y * scale, 0.15, 1, 0, 0),
										0,
										1,
										0
									)
								)
								:setColor(0.991, 0.819, 0.955)
								:setLifetime(60)
						end
					end

					local player = player:getPos()
					for _ = 1, 2 do
						particles
							:newParticle(
								"minecraft:firework",
								player:copy():add(math.random() * 15 - 7.5, 12, math.random() * 15 - 7.5)
							)
							:setScale(1)
							:setVelocity(math.random() * 0.5 - 0.25, 0, math.random() * 0.5 - 0.25)
							:setColor(
								math.random() > 0.5 and vectors.vec3(0.952, 0.213, 0.248) or vectors.vec3(1, 1, 1)
							)
							:setGravity(0.5)
							:setLifetime(80)
					end
				end,

				onPostAnimation = function()
					if host:isHost() then
						events.RENDER:remove("ex_skill_1_render")
					end

					if models.models.ex_skill_1.Parasol ~= nil then
						ModelUtils.moveTo(
							models.models.ex_skill_1.Parasol,
							ModelAlias.alias.avatar.leftArmBottom,
							models.models.ex_skill_1
						)
					end
					ModelAlias.alias.avatar.leftArmBottom.Parasol.OpenedParasol:setVisible(false)
					ModelAlias.alias.avatar.leftArmBottom.Parasol.ClosedParasol:setVisible(true)
				end,
			},

			---このExスキルが初期化されたかどうか。
			---@type boolean
			isInitialized = false,
		},
	},

	costume = {
		isAltCostumeEnabled = false,

		callbacks = {
			onArmorChange = function(_, parts, isVisible)
				if parts == "HELMET" then
					ModelAlias.alias.avatar.head.HairTailRibbon:setVisible(not isVisible)
				elseif parts == "CHEST_PLATE" then
					ModelAlias.alias.avatar.body.FrontHair:setPos(0, 0, isVisible and -1 or 0)
				elseif parts == "LEGGINGS" then
					ModelAlias.alias.avatar.body.Skirt:setVisible(not isVisible)
				end
			end,
		},
	},
	bubble = {
		callbacks = {
			onPlay = function(_, type, duration)
				if type == "GOOD" then
					FaceParts:setEmotion("NORMAL", "NORMAL", "CLOSED", duration, true)
				elseif type == "HEART" then
					FaceParts:setEmotion("MILD", "MILD", "SMILE", duration, true)
				elseif type == "NOTE" then
					FaceParts:setEmotion("CLOSED", "CLOSED", "OPENED", duration, true)
				elseif type == "QUESTION" then
					FaceParts:setEmotion("VANITAS", "VANITAS", "ANXIOUS", duration, true)
				elseif type == "SWEAT" then
					FaceParts:setEmotion("MILD_CENTER", "MILD", "ANXIOUS", duration, true)
				end
			end,

			onStop = function(_, _, forcedStop)
				if forcedStop then
					FaceParts:resetEmotion()
				end
			end,
		},
	},

	headModel = {},

	headBlock = {
		emotion = {
			rightEye = "NORMAL",
			leftEye = "NORMAL",
			mouth = "CLOSED",
		},

		callbacks = {
			onAfterModelCopy = function()
				ModelAlias.alias.head_block_avatar.head.HairTail:setScale(1, 0.65, 1)
				ModelAlias.alias.head_block_avatar.body.Skirt:setRot(50, 0, 0)
			end,
		},
	},

	portrait = {
		includeModels = {},
	},

	deathAnimation = {
		callbacks = {
			onPhase1 = function()
				ModelAlias.alias.dummy_avatar.head.HairTail:setRot(15, 0, 0)
				ModelAlias.alias.dummy_avatar.body.Wings.RightWing:setRot(0, 0, -20)
				ModelAlias.alias.dummy_avatar.body.Wings.LeftWing:setRot(0, 0, 20)
				ModelAlias.alias.dummy_avatar.body.Skirt:setRot(50, 0, 0)
			end,

			onPhase2 = function()
				ModelAlias.alias.dummy_avatar.head.HairTail:setRot(-20, 0, 0)
				ModelAlias.alias.dummy_avatar.body.Wings.RightWing:setRot(0, -90, 0)
				ModelAlias.alias.dummy_avatar.body.Wings.LeftWing:setRot(0, 50, 0)
				ModelAlias.alias.dummy_avatar.body.Skirt:setRot(7.5, 0, 0)
			end,
		},
	},

	actionWheelConfig = {
		isVehicleReplacementEnabled = false,
	},

	physics = {
		physicData = {
			{
				models = { ModelAlias.alias.avatar.head.HairTail },

				x = {
					vertical = {
						min = -170,
						neutral = 0,
						max = 30,
						sneakOffset = -20,

						headRotMultiplayer = -1,

						headX = {
							multiplayer = -80,
							min = -90,
							max = 10,
						},

						headRot = {
							multiplayer = 0.05,
							min = -90,
							max = 0,
						},

						bodyY = {
							multiplayer = 80,
							min = -170,
							max = 0,
						},
					},

					horizontal = {
						min = -135,
						neutral = -30,
						max = -30,

						headX = {
							multiplayer = -80,
							min = -45,
							max = -30,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.body.FrontHair },

				x = {
					vertical = {
						min = 0,
						neutral = 0,
						max = 150,
						sneakOffset = 30,

						bodyX = {
							multiplayer = -80,
							min = 0,
							max = 90,
						},

						bodyY = {
							multiplayer = -80,
							min = 0,
							max = 150,
						},

						bodyRot = {
							multiplayer = -0.05,
							min = 0,
							max = 90,
						},
					},

					horizontal = {
						min = 0,
						neutral = 90,
						max = 150,

						bodyX = {
							multiplayer = -80,
							min = 0,
							max = 150,
						},
					},
				},
			},
		},

		callbacks = {
			onPhysicPerformed = function(_, model)
				if model == ModelAlias.alias.avatar.head.HairTail then
					local modelRot = model:getRot()
					local headRotY = math.deg(math.asin(player:getLookDir().y))
					if headRotY < 0 then
						modelRot.x = math.min(modelRot.x, 10)
					end
					model:setRot(modelRot)
				end
			end,
		},
	},

	---初期化関数
	---この関数は消しても構わない。
	init = function()
		events.RENDER:register(function()
			if not client:isPaused() then
				local wingRotOffset = math.map(vanilla_model.RIGHT_LEG:getOriginRot().x, -90, 90, 20, 0)
				ModelAlias.alias.avatar.body.Wings.RightWing:setRot(0, wingRotOffset * -1, 0)
				ModelAlias.alias.avatar.body.Wings.LeftWing:setRot(0, wingRotOffset, 0)
			end
		end)
	end,
}

return BlueArchiveCharacter
