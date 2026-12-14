---右目のテクスチャの列挙型
---@alias Character25b.RightEyeTextures
---| "NORMAL" # 通常
---| "SURPRISED" # 驚いた目（ダメージを受けたときなど）
---| "TIRED" # 疲れた目（死亡アニメーションなど）
---| "CLOSED" # 閉じた目（瞬き、睡眠中など）
---| "CLOSED2" # 閉じた目2
---| "UNEQUAL" # 不等号目
---| "MILD" # 和らいだ目
---| "VANITAS" # ᓀ‸ᓂ
---| "MILD_CENTER" # 和らぎつつ少し反対側を見る目

---左目のテクスチャの列挙型
---@alias Character25b.LeftEyeTextures
---| "NORMAL" # 通常
---| "SURPRISED" # 驚いた目（ダメージを受けたときなど）
---| "TIRED" # 疲れた目（死亡アニメーションなど）
---| "CLOSED" # 閉じた目（瞬き、睡眠中など）
---| "CENTER" # 少し反対側を見る目
---| "CLOSED2" # 閉じた目2
---| "UNEQUAL" # 不等号目
---| "MILD" # 和らいだ目
---| "VANITAS" # ᓀ‸ᓂ

---口のテクスチャの列挙型
---@alias Character25b.MouthTextures
---| "CLOSED" # 閉じた口
---| "CLOSED2" # 閉じた口2
---| "SMALL" # 小さく開いている口
---| "SHOCK" # 驚いた口
---| "ANXIOUS" # への口
---| "SMILE" # にっこり
---| "OPENED" # 開いた口

---@class (exact) Character25b : BlueArchiveCharacter キャラクターシート

---@type Character25b
local BlueArchiveCharacter = {
	basic = {
		avatarName = "25b_Azusa_Swimsuit",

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
			CENTER = vectors.vec2(6, 0),
			UNEQUAL = vectors.vec2(7, 0),
			MILD = vectors.vec2(8, 0),
			VANITAS = vectors.vec2(10, 0),
			MILD_CENTER = vectors.vec2(11, 0),
		},

		leftEye = {
			NORMAL = vectors.vec2(0, 0), --必須
			SURPRISED = vectors.vec2(1, 0), --必須
			TIRED = vectors.vec2(2, 0), --必須
			CLOSED = vectors.vec2(3, 0), --必須
			CENTER = vectors.vec2(4, 0),
			UNEQUAL = vectors.vec2(6, 0),
			MILD = vectors.vec2(8, 0),
			VANITAS = vectors.vec2(9, 0),
		},

		mouth = {
			CLOSED = vectors.vec2(0, 0),
			CLOSED2 = vectors.vec2(1, 0),
			SMALL = vectors.vec2(2, 0),
			SHOCK = vectors.vec2(3, 0),
			ANXIOUS = vectors.vec2(4, 0),
			SMILE = vectors.vec2(5, 0),
			OPENED = vectors.vec2(6, 0),
		},
	},

	arms = {},

	skirt = {
		skirtModels = { ModelAlias.alias.avatar.body.Skirt },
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
			formationType = "STRIKER",

			models = { models.models.ex_skill_1.Suitcases, models.models.ex_skill_1.Gui },

			animations = { "main", "ex_skill_1" },

			camera = {
				start = {
					rot = vectors.vec3(-10, -170, 0),
					pos = vectors.vec3(-1, 28, -16),
				},

				fin = {
					rot = vectors.vec3(-10, -160, 0),
					pos = vectors.vec3(-8.25, 12.5, -26),
				},
			},

			callbacks = {
				onPreAnimation = function(self)
					if not self.exSkill.primary.isInitialized then
						if host:isHost() then
							models.models.ex_skill_1.Gui.CameraGui:setScale(4, 4, 1)
						end

						for i = 1, 4 do
							local task = models.models.ex_skill_1.Suitcases["ShulkerBox" .. i]:newBlock(
								"ex_skill_1_shulker_box_" .. i
							)
							task:setPos(-8, 0, -8)
						end
						models.models.ex_skill_1.Suitcases.ShulkerBox1
							:getTask("ex_skill_1_shulker_box_1")
							:setBlock("minecraft:light_gray_shulker_box")
						models.models.ex_skill_1.Suitcases.ShulkerBox2
							:getTask("ex_skill_1_shulker_box_2")
							:setBlock("minecraft:cyan_shulker_box")
						models.models.ex_skill_1.Suitcases.ShulkerBox3
							:getTask("ex_skill_1_shulker_box_3")
							:setBlock("minecraft:yellow_shulker_box")
						models.models.ex_skill_1.Suitcases.ShulkerBox4
							:getTask("ex_skill_1_shulker_box_4")
							:setBlock("minecraft:gray_shulker_box")

						models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffectSpriteArea:setScale(4, 4, 1)

						self.exSkill.primary.isInitialized = true
					end

					if host:isHost() then
						local windowSize = client:getScaledWindowSize()
						local outerYOffset = 4
						local outerXOffset = outerYOffset * (windowSize.x / windowSize.y)
						models.models.ex_skill_1.Gui.CameraGui.OuterTL:setPos(-outerXOffset, -outerYOffset, 0)
						models.models.ex_skill_1.Gui.CameraGui.OuterTR:setPos(
							windowSize.x / 4 * -1 + outerXOffset,
							-outerYOffset,
							0
						)
						models.models.ex_skill_1.Gui.CameraGui.OuterBL:setPos(
							-outerXOffset,
							windowSize.y / 4 * -1 + outerYOffset,
							0
						)
						models.models.ex_skill_1.Gui.CameraGui.OuterBR:setPos(
							windowSize.x / 4 * -1 + outerXOffset,
							windowSize.y / 4 * -1 + outerYOffset,
							0
						)
						local innerYOffset = 8
						local innerXOffset = innerYOffset * (windowSize.x / windowSize.y)
						local cameraCenter = windowSize:copy():scale(-0.125)
						models.models.ex_skill_1.Gui.CameraGui.InnerTL:setPos(
							cameraCenter.x + innerXOffset,
							cameraCenter.y + innerYOffset,
							0
						)
						models.models.ex_skill_1.Gui.CameraGui.InnerTR:setPos(
							cameraCenter.x - innerXOffset,
							cameraCenter.y + innerYOffset,
							0
						)
						models.models.ex_skill_1.Gui.CameraGui.InnerBL:setPos(
							cameraCenter.x + innerXOffset,
							cameraCenter.y - innerYOffset,
							0
						)
						models.models.ex_skill_1.Gui.CameraGui.InnerBR:setPos(
							cameraCenter.x - innerXOffset,
							cameraCenter.y - innerYOffset,
							0
						)
						models.models.ex_skill_1.Gui.CameraGui.CrossHair:setPos(cameraCenter.x, cameraCenter.y, 0)
						models.models.ex_skill_1.Gui.CameraGui.CrossHair:setScale(0.25, 0.25, 0.25)
						models.models.ex_skill_1.Gui.CameraGui.Battery:setPos(
							-4 * (windowSize.x / windowSize.y) - 3,
							windowSize.y / 4 * -1 + 2 + 4,
							0
						)
						models.models.ex_skill_1.Gui.CameraGui.Flash:setPos(
							windowSize.x / 4 * -1 - (-4 * (windowSize.x / windowSize.y) - 3),
							windowSize.y / 4 * -1 + 2 + 5,
							0
						)

						models.models.ex_skill_1.Gui.Transition.Transition:setScale(
							windowSize.x * 2,
							windowSize.y * 2,
							1
						)
						events.RENDER:register(function()
							models.models.ex_skill_1.Gui.Transition:setOpacity(
								models.models.ex_skill_1.Gui.Transition.TransitionOpacity:getAnimScale().x
							)
							models.models.ex_skill_1.Gui.Photo.PhotoCore:setOpacity(
								models.models.ex_skill_1.Gui.Photo.PhotoCore.PhotoCoreOpacity:getAnimScale().x
							)
						end, "ex_skill_1_render")

						models.models.ex_skill_1.Gui.Photo:setVisible(false)
					end

					FaceParts:setEmotion("NORMAL", "CENTER", "CLOSED2", 9)
				end,

				onAnimationTick = function(self, tick)
					if tick == 9 then
						FaceParts:setEmotion("CLOSED", "CLOSED", "CLOSED2", 2)
					elseif tick == 11 then
						FaceParts:setEmotion("NORMAL", "CENTER", "CLOSED2", 15)
					elseif tick == 26 then
						FaceParts:setEmotion("CENTER", "NORMAL", "SMALL", 11)
					elseif tick == 35 then
						sounds:playSound("minecraft:entity.item.pickup", player:getPos(), 1, 0.75)
					elseif tick == 37 then
						FaceParts:setEmotion("CLOSED", "CLOSED", "CLOSED2", 2)
					elseif tick == 39 then
						ModelAlias.alias.avatar.head.FaceLayer:setVisible(true)
						FaceParts:setEmotion("NORMAL", "NORMAL", "SHOCK", 12)
						sounds:playSound("minecraft:entity.item.pickup", player:getPos(), 1, 1.5)
					elseif tick == 51 then
						FaceParts:setEmotion("UNEQUAL", "UNEQUAL", "ANXIOUS", 11)
					elseif tick == 60 then
						sounds:playSound("minecraft:entity.item.pickup", player:getPos(), 1, 2)
					elseif tick == 62 then
						FaceParts:setEmotion("NORMAL", "CENTER", "ANXIOUS", 51)
					elseif tick == 74 then
						for _, modelPart in ipairs({
							models.models.ex_skill_1.Gui.CameraGui,
							models.models.ex_skill_frame.Gui,
						}) do
							modelPart:setVisible(false)
						end
					elseif tick == 75 and host:isHost() then
						self.exSkill.primary.photoTexture = host:screenshot("ex_skill_1")
						models.models.ex_skill_frame.Gui:setVisible(true)
					elseif tick == 76 then
						if host:isHost() then
							models.models.ex_skill_1.Gui.Photo:setVisible(true)
							local windowSize = client:getScaledWindowSize()
							models.models.ex_skill_1.Gui.Photo.PhotoBackground:setScale(windowSize.x, windowSize.y, 1)
							models.models.ex_skill_1.Gui.Photo.PhotoCore:setPos(
								windowSize:copy():scale(-0.5):augmented(0)
							)
							models.models.ex_skill_1.Gui.Photo.PhotoCore:setScale(windowSize.x, windowSize.y, 1)
							models.models.ex_skill_1.Gui.Photo.PhotoCore.Photo:setPrimaryTexture(
								"CUSTOM",
								self.exSkill.primary.photoTexture
							)
							local photoFrameWidth = 16
							local inflateScale = vectors.vec2(
								(windowSize.x + photoFrameWidth) / windowSize.x,
								(windowSize.y + photoFrameWidth) / windowSize.y
							)
							models.models.ex_skill_1.Gui.Photo.PhotoCore.PhotoFrame:setScale(
								inflateScale.x,
								inflateScale.y,
								1
							)

							models.models.ex_skill_1.Gui.Photo.PhotoEffects:setPos(
								windowSize:copy():scale(-0.5):augmented(0)
							)
							for _, modelPart in ipairs({
								models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectT,
								models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectB,
							}) do
								modelPart:setScale(
									inflateScale.x * windowSize.x * 0.8,
									photoFrameWidth / windowSize.y * windowSize.y * 0.8,
									1
								)
							end
							for _, modelPart in ipairs({
								models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectR,
								models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectL,
							}) do
								modelPart:setScale(
									photoFrameWidth / windowSize.x * windowSize.x * 0.8,
									inflateScale.y * windowSize.y * 0.8,
									1
								)
							end
							models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectT:setPos(
								0,
								windowSize.y * 0.4,
								0
							)
							models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectB:setPos(
								0,
								windowSize.y * -0.4,
								0
							)
							models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectR:setPos(
								windowSize.x * 0.4,
								0,
								0
							)
							models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1.PhotoEffectL:setPos(
								windowSize.x * -0.4,
								0,
								0
							)
							for i = 2, 10 do
								models.models.ex_skill_1.Gui.Photo.PhotoEffects["PhotoEffect" .. i]:addChild(
									models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect1:copy(
										"PhotoEffect" .. i
									)
								)
							end

							sounds:playSound("minecraft:block.piston.extend", player:getPos(), 1, 1.5)
						end
					end

					if tick >= 39 and tick < 51 then
						local anchorPos = ModelUtils.getModelWorldPos(ModelAlias.alias.avatar.head)
						for _ = 1, 2 do
							local offset = vectors.vec3(
								math.random() * 0.5 - 0.25,
								math.random() * 0.5,
								math.random() * 0.5 - 0.25
							)
							particles
								:newParticle("minecraft:splash", anchorPos:copy():add(offset))
								:setVelocity(offset:copy():scale(0.25):mul(1, 2, 1))
						end
						if (tick - 39) % 4 == 0 then
							sounds:playSound(
								"minecraft:block.bubble_column.bubble_pop",
								player:getPos(),
								0.15,
								2 - math.random() * 0.5
							)
						end
					end

					if tick >= 77 then
						for _ = 1, 5 do
							local dir = math.random() * math.pi * 2
							if math.random() < 0.5 then
								Character25b_ExSkill1ParticleManager:spawn(
									1,
									vectors.vec2(0, 0),
									vectors.vec2(math.cos(dir) * 3, math.sin(dir) * 3),
									vectors.vec2(7, 7)
								)
							else
								Character25b_ExSkill1ParticleManager:spawn(
									2,
									vectors.vec2(0, 0),
									vectors.vec2(math.cos(dir) * 3, math.sin(dir) * 3),
									vectors.vec2(3, 3)
								)
							end
						end
					end
				end,

				onPostAnimation = function(self, forcedStop)
					if forcedStop and host:isHost() then
						models.models.ex_skill_frame.Gui:setVisible(true)
					end

					if host:isHost() then
						events.RENDER:remove("ex_skill_1_render")
						models.models.ex_skill_1.Gui.CameraGui:setVisible(true)
						models.models.ex_skill_1.Gui.Photo:setVisible(false)
						if models.models.ex_skill_1.Gui.Photo.PhotoEffects.PhotoEffect2.PhotoEffect2 ~= nil then
							for i = 2, 10 do
								local model =
									models.models.ex_skill_1.Gui.Photo.PhotoEffects["PhotoEffect" .. i]["PhotoEffect" .. i]
								models.models.ex_skill_1.Gui.Photo.PhotoEffects["PhotoEffect" .. i]:removeChild(model)
								model:remove()
							end
						end
						Character25b_ExSkill1ParticleManager:removeAll()
						self.exSkill.primary.photoTexture = nil
					end

					ModelAlias.alias.avatar.head.FaceLayer:setVisible(false)
				end,
			},

			---このExスキルが初期化されたかどうか
			---@type boolean
			isInitialized = false,

			---Exスキルの写真テクスチャ
			---@type Texture
			photoTexture = nil,
		},
	},

	costume = {
		isAltCostumeEnabled = false,

		callbacks = {
			onArmorChange = function(_, parts, isVisible)
				if parts == "CHEST_PLATE" then
					ModelAlias.alias.avatar.body.Hairs.FrontHair:setPos(0, 0, isVisible and -1 or 0)
					ModelAlias.alias.avatar.body.Hairs.BackHair:setPos(0, 0, isVisible and 1 or 0)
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
				for _, modelPart in ipairs({
					ModelAlias.alias.head_block_avatar.head.HairTails.RightBackHairTail,
					ModelAlias.alias.head_block_avatar.head.HairTails.LeftBackHairTail,
				}) do
					modelPart:setScale(1, 0.65, 1)
				end
				ModelAlias.alias.head_block_avatar.body.Skirt:setRot(-45, 0, 0)
			end,
		},
	},

	portrait = {
		includeModels = {},
	},

	deathAnimation = {
		callbacks = {
			onPhase1 = function()
				for _, modelPart in ipairs({
					ModelAlias.alias.dummy_avatar.head.HairTails.RightFrontHairTail,
					ModelAlias.alias.dummy_avatar.head.HairTails.LeftFrontHairTail,
				}) do
					modelPart:setRot(30, 0, 0)
				end
				for _, modelPart in ipairs({
					ModelAlias.alias.dummy_avatar.head.HairTails.RightBackHairTail,
					ModelAlias.alias.dummy_avatar.head.HairTails.LeftBackHairTail,
				}) do
					modelPart:setRot(20, 0, 0)
				end
				ModelAlias.alias.dummy_avatar.body.Hairs.BackHair:setRot(-35, 0, 0)
				ModelAlias.alias.dummy_avatar.body.Wings.RightWing:setRot(0, 0, -20)
				ModelAlias.alias.dummy_avatar.body.Wings.LeftWing:setRot(0, 0, 20)
				ModelAlias.alias.dummy_avatar.body.Skirt:setRot(-55, 0, 0)
			end,

			onPhase2 = function()
				for _, modelPart in ipairs({
					ModelAlias.alias.dummy_avatar.head.HairTails.RightFrontHairTail,
					ModelAlias.alias.dummy_avatar.head.HairTails.LeftFrontHairTail,
				}) do
					modelPart:setRot(-15, 0, 0)
				end
				for _, modelPart in ipairs({
					ModelAlias.alias.dummy_avatar.head.HairTails.RightBackHairTail,
					ModelAlias.alias.dummy_avatar.head.HairTails.LeftBackHairTail,
				}) do
					modelPart:setRot(-17.5, 0, 0)
				end
				ModelAlias.alias.dummy_avatar.body.Hairs.BackHair:setRot(-10, 0, -15)
				ModelAlias.alias.dummy_avatar.body.Wings.RightWing:setRot(0, -90, 0)
				ModelAlias.alias.dummy_avatar.body.Wings.LeftWing:setRot(0, 50, 0)
				ModelAlias.alias.dummy_avatar.body.Skirt:setRot(-10, 0, 0)
			end,
		},
	},

	actionWheelConfig = {
		isVehicleReplacementEnabled = false,
	},

	physics = {
		physicData = {
			{
				models = {
					ModelAlias.alias.avatar.head.HairTails.LeftBackHairTail,
					ModelAlias.alias.avatar.head.HairTails.RightBackHairTail,
				},

				x = {
					vertical = {
						min = -180,
						neutral = 0,
						max = 90,
						headRotMultiplayer = -1,

						headX = {
							multiplayer = -80,
							min = -90,
							max = 90,
						},

						headRot = {
							multiplayer = 0.05,
							min = -90,
							max = 90,
						},

						bodyY = {
							multiplayer = 80,
							min = -180,
							max = 0,
						},
					},

					horizontal = {
						min = -180,
						neutral = -45,
						max = 95,

						headX = {
							multiplayer = -80,
							min = -45,
							max = 45,
						},

						bodyY = {
							multiplayer = 80,
							min = -45,
							max = 45,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairTails.LeftBackHairTail.LeftBackHairTailZPivot },

				z = {
					vertical = {
						min = -70,
						neutral = 0,
						max = 90,

						headZ = {
							multiplayer = -80,
							min = -70,
							max = 90,
						},
					},

					horizontal = {
						min = -70,
						neutral = 0,
						max = 90,
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairTails.RightBackHairTail.RightBackHairTailZPivot },

				z = {
					vertical = {
						min = -90,
						neutral = 0,
						max = 70,

						headZ = {
							multiplayer = -80,
							min = -90,
							max = 70,
						},
					},

					horizontal = {
						min = -90,
						neutral = 0,
						max = 70,
					},
				},
			},

			{
				models = {
					ModelAlias.alias.avatar.head.HairTails.RightFrontHairTail,
					ModelAlias.alias.avatar.head.HairTails.LeftFrontHairTail,
				},

				x = {
					vertical = {
						min = -180,
						neutral = 0,
						max = 90,
						headRotMultiplayer = -1,

						headX = {
							multiplayer = -120,
							min = -90,
							max = 90,
						},

						headRot = {
							multiplayer = 0.075,
							min = -90,
							max = 90,
						},

						bodyY = {
							multiplayer = 120,
							min = -180,
							max = 0,
						},
					},

					horizontal = {
						min = -180,
						neutral = -45,
						max = 95,

						headX = {
							multiplayer = -120,
							min = -45,
							max = 45,
						},

						bodyY = {
							multiplayer = 120,
							min = -45,
							max = 45,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairTails.LeftFrontHairTail.LeftFrontHairTailZPivot },

				z = {
					vertical = {
						min = -90,
						neutral = 0,
						max = 7.5,

						headZ = {
							multiplayer = -120,
							min = -90,
							max = 7.5,
						},
					},

					horizontal = {
						min = -90,
						neutral = 0,
						max = 7.5,
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairTails.RightFrontHairTail.RightFrontHairTailZPivot },

				z = {
					vertical = {
						min = -7.5,
						neutral = 0,
						max = 90,

						headZ = {
							multiplayer = -120,
							min = -7.5,
							max = 90,
						},
					},

					horizontal = {
						min = -7.5,
						neutral = 0,
						max = 90,
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.Cowlick },

				x = {
					vertical = {
						min = -20,
						neutral = -10,
						max = 0,

						bodyY = {
							multiplayer = -40,
							min = -20,
							max = 0,
						},
					},

					horizontal = {
						min = -20,
						neutral = -10,
						max = 0,

						bodyX = {
							multiplayer = -80,
							min = -10,
							max = 0,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairAccessories.HairRibbon.HairRibbonBottomRight },

				x = {
					vertical = {
						min = -17.5,
						neutral = 0,
						max = 30,

						headX = {
							multiplayer = -160,
							min = -17.5,
							max = 30,
						},
					},

					horizontal = {
						min = -17.5,
						neutral = 0,
						max = 30,

						headX = {
							multiplayer = -80,
							min = -17.5,
							max = 30,
						},

						bodyY = {
							multiplayer = 80,
							min = -17.5,
							max = 30,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairAccessories.HairRibbon.HairRibbonBottomLeft },

				x = {
					vertical = {
						min = -30,
						neutral = 0,
						max = 17.5,

						headX = {
							multiplayer = -160,
							min = -30,
							max = 17.5,
						},
					},

					horizontal = {
						min = -30,
						neutral = 0,
						max = 17.5,

						headX = {
							multiplayer = -80,
							min = -30,
							max = 17.5,
						},

						bodyY = {
							multiplayer = 80,
							min = -30,
							max = 17.5,
						},
					},
				},
			},

			{
				models = {
					ModelAlias.alias.avatar.head.HairAccessories.HairRibbon.HairRibbonBottomRight.HairRibbonBottomRightZPivot,
					ModelAlias.alias.avatar.head.HairAccessories.HairRibbon.HairRibbonBottomLeft.HairRibbonBottomLeftZPivot,
				},

				z = {
					vertical = {
						min = 0,
						neutral = 0,
						max = 150,

						headZ = {
							multiplayer = -80,
							min = 0,
							max = 150,
						},

						headRot = {
							multiplayer = 0.1,
							min = 0,
							max = 150,
						},

						bodyY = {
							multiplayer = -80,
							min = 0,
							max = 150,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairAccessories.Flower.FlowerRibbon3 },

				x = {
					vertical = {
						min = -45,
						neutral = 0,
						max = 100,

						headX = {
							multiplayer = -160,
							min = -45,
							max = 100,
						},
					},

					horizontal = {
						min = -45,
						neutral = 0,
						max = 100,

						headX = {
							multiplayer = -80,
							min = -45,
							max = 100,
						},

						bodyY = {
							multiplayer = 80,
							min = -65,
							max = 55,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.head.HairAccessories.Flower.FlowerRibbon4 },

				x = {
					vertical = {
						min = -22.5,
						neutral = 0,
						max = 100,

						headX = {
							multiplayer = -160,
							min = -22.5,
							max = 100,
						},
					},

					horizontal = {
						min = -22.5,
						neutral = 0,
						max = 100,

						headX = {
							multiplayer = -80,
							min = -22.5,
							max = 100,
						},

						bodyY = {
							multiplayer = 80,
							min = -45,
							max = 100,
						},
					},
				},
			},

			{
				models = {
					ModelAlias.alias.avatar.head.HairAccessories.Flower.FlowerRibbon3.FlowerRibbon3ZPivot,
					ModelAlias.alias.avatar.head.HairAccessories.Flower.FlowerRibbon4.FlowerRibbon4ZPivot,
				},

				z = {
					vertical = {
						min = -167.5,
						neutral = 0,
						max = 0,

						headZ = {
							multiplayer = -80,
							min = -167.5,
							max = 0,
						},

						headRot = {
							multiplayer = 0.1,
							min = -167.5,
							max = 0,
						},

						bodyY = {
							multiplayer = 80,
							min = -17.5,
							max = 120,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.body.Hairs.BackHair },

				x = {
					vertical = {
						min = -150,
						neutral = -10,
						max = -10,

						bodyX = {
							multiplayer = -80,
							min = -90,
							max = -10,
						},

						bodyY = {
							multiplayer = 80,
							min = -150,
							max = -10,
						},

						bodyRot = {
							multiplayer = 0.05,
							min = -90,
							max = -10,
						},
					},

					horizontal = {
						min = -90,
						neutral = -15,
						max = -15,
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.body.Hairs.FrontHair },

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
	},

	---初期化関数
	---この関数は消しても構わない。
	init = function()
		---Exスキルで使用するパーティクルインスタンスのクラス
		---@type Character25b.ExSkill1Particle
		Character25b_ExSkill1Particle = require("scripts.ex_skill_1_particle")

		---Exスキルで使用するパーティクルマネージャーのクラス
		---@type Character25b.ExSkill1ParticleManager
		Character25b_ExSkill1ParticleManager = require("scripts.ex_skill_1_particle_manager")
		Character25b_ExSkill1ParticleManager = Character25b_ExSkill1ParticleManager.new()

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
