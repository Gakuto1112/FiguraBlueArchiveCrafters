---右目のテクスチャの列挙型
---@alias Character19c.RightEyeTextures
---| "NORMAL" # 通常
---| "SURPRISED" # 驚いた目（ダメージを受けたときなど）
---| "TIRED" # 疲れた目（死亡アニメーションなど）
---| "CLOSED" # 閉じた目（瞬き、睡眠中など）
---| "INVERTED" # 反対側を見る目
---| "WORRY" # 困った目
---| "WORRY_CENTER" # 困りつつ少し反対側を見る目
---| "UNEQUAL" # 不等号目
---| "SURPRISED_INVERTED" # 驚きつつ反対側を見る目
---| "NORMAL_CENTER" # 少し反対側を見る目

---左目のテクスチャの列挙型
---@alias Character19c.LeftEyeTextures
---| "NORMAL" # 通常
---| "SURPRISED" # 驚いた目（ダメージを受けたときなど）
---| "TIRED" # 疲れた目（死亡アニメーションなど）
---| "CLOSED" # 閉じた目（瞬き、睡眠中など）
---| "WORRY" # 困った目
---| "WORRY_CENTER" # 困りつつ少し反対側を見る目
---| "UNEQUAL" # 不等号目
---| "WORRY_INVERTED" # 困りつつ反対側を見る目

---口のテクスチャの列挙型
---@alias Character19c.MouthTextures
---| "NORMAL" # 通常
---| "ANXIOUS" # への口
---| "O" # オーの形の口
---| "SURPRISED" # あんぐり口
---| "SMILE" # にっこり口
---| "OPENED" # 開いた口
---| "OPENED_SMALL" # 小さく開いた口
---| "ANXIOUS_SMALL" # 小さいへの口
---| "CLOSED" # 閉じた口

---@class (exact) Character19c : BlueArchiveCharacter キャラクターシート

---@type Character19c
local BlueArchiveCharacter = {
	basic = {
		avatarName = "00a_Base",

		birth = {
			month = 1,
			day = 1,
		},
	},

	faceParts = {
		rightEye = {
			NORMAL = vectors.vec2(0, 0), --必須
			SURPRISED = vectors.vec2(2, 0), --必須
			TIRED = vectors.vec2(3, 0), --必須
			CLOSED = vectors.vec2(4, 0), --必須
			INVERTED = vectors.vec2(5, 0),
			WORRY = vectors.vec2(6, 0),
			WORRY_CENTER = vectors.vec2(8, 0),
			UNEQUAL = vectors.vec2(10, 0),
			SURPRISED_INVERTED = vectors.vec2(12, 0),
			NORMAL_CENTER = vectors.vec2(13, 0),
		},

		leftEye = {
			NORMAL = vectors.vec2(0, 0), --必須
			SURPRISED = vectors.vec2(1, 0), --必須
			TIRED = vectors.vec2(2, 0), --必須
			CLOSED = vectors.vec2(3, 0), --必須
			WORRY = vectors.vec2(6, 0),
			WORRY_CENTER = vectors.vec2(8, 0),
			UNEQUAL = vectors.vec2(9, 0),
			WORRY_INVERTED = vectors.vec2(10, 0),
		},

		mouth = {
			ANXIOUS = vectors.vec2(0, 0),
			O = vectors.vec2(1, 0),
			SURPRISED = vectors.vec2(2, 0),
			SMILE = vectors.vec2(3, 0),
			OPENED = vectors.vec2(4, 0),
			OPENED_SMALL = vectors.vec2(5, 0),
			ANXIOUS_SMALL = vectors.vec2(6, 0),
			CLOSED = vectors.vec2(7, 0),
		},
	},

	arms = {},

	skirt = {
		skirtModels = {},
	},

	gun = {
		scale = 1.5,

		gunPosition = {
			hold = {
				firstPersonPos = {
					right = vectors.vec3(0.5, 1, -5),
					left = vectors.vec3(0.5, 1, -5),
				},

				thirdPersonPos = {
					right = vectors.vec3(-1.75, 0, -6),
					left = vectors.vec3(1.75, 0, -6),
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

	placementObjects = {
		{
			model = models.models.placement_object.PlacementObject,

			boundingBox = {
				size = vectors.vec3(8, 8, 8),
			},

			placementMode = "COPY",
		},
	},

	exSkill = {
		primary = {
			formationType = "STRIKER",

			models = {},

			animations = { "main" },

			camera = {
				start = {
					rot = vectors.vec3(0, 180, 0),
					pos = vectors.vec3(0, 28, -64),
				},

				fin = {
					rot = vectors.vec3(0, 180, 0),
					pos = vectors.vec3(0, 28, -64),
				},
			},
		},
	},

	costume = {
		isAltCostumeEnabled = false,
	},

	bubble = {
		callbacks = {
			onPlay = function(_, type, duration)
				if type == "GOOD" then
					FaceParts:setEmotion("NORMAL", "NORMAL", "OPENED", duration, true)
				elseif type == "HEART" then
					FaceParts:setEmotion("CLOSED", "CLOSED", "OPENED", duration, true)
				elseif type == "NOTE" then
					FaceParts:setEmotion("NORMAL", "NORMAL", "SMILE", duration, true)
				elseif type == "QUESTION" then
					FaceParts:setEmotion("NORMAL", "NORMAL", "CLOSED", duration, true)
				elseif type == "SWEAT" then
					FaceParts:setEmotion("WORRY", "WORRY", "ANXIOUS", duration, true)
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
			mouth = "OPENED",
		},
	},

	portrait = {
		includeModels = {},
	},

	deathAnimation = {},

	actionWheelConfig = {
		isVehicleReplacementEnabled = false,
	},

	physics = {
		physicData = {
			{
				models = { ModelAlias.alias.avatar.body.Hairs.FrontHair },

				x = {
					vertical = {
						min = 0,
						neutral = 0,
						max = 80,
						sneakOffset = 30,

						bodyX = {
							multiplayer = -80,
							min = 0,
							max = 80,
						},

						bodyY = {
							multiplayer = -80,
							min = 0,
							max = 80,
						},

						bodyRot = {
							multiplayer = -0.05,
							min = 0,
							max = 80,
						},
					},

					horizontal = {
						min = 0,
						neutral = 80,
						max = 80,

						bodyX = {
							multiplayer = -160,
							min = 0,
							max = 80,
						},
					},
				},
			},

			{
				models = { ModelAlias.alias.avatar.body.Hairs.BackHair },

				x = {
					vertical = {
						min = -80,
						neutral = 0,
						max = 0,

						bodyX = {
							multiplayer = -80,
							min = -80,
							max = 0,
						},

						bodyY = {
							multiplayer = 80,
							min = -80,
							max = 0,
						},

						bodyRot = {
							multiplayer = 0.05,
							min = -80,
							max = 0,
						},
					},
				},
			},
		},
	},

	---初期化関数
	---この関数は消しても構わない。
	init = function()
		events.ITEM_RENDER:register(function(item, mode)
			if item.id:match("minecraft:.+_banner") then
				if mode == "FIRST_PERSON_LEFT_HAND" then
					models.models.ex_skill_1.Flag:setPos(-2, -22, 18)
					models.models.ex_skill_1.Flag:setRot(70, 0, 0)
				elseif mode == "FIRST_PERSON_RIGHT_HAND" then
					models.models.ex_skill_1.Flag:setPos(2, -22, 18)
					models.models.ex_skill_1.Flag:setRot(70, 0, 0)
				elseif mode == "THIRD_PERSON_LEFT_HAND" then
					models.models.ex_skill_1.Flag:setPos(0, -30, 18)
					models.models.ex_skill_1.Flag:setRot(90, 0, 90)
				elseif mode == "THIRD_PERSON_RIGHT_HAND" then
					models.models.ex_skill_1.Flag:setPos(0, -30, 18)
					models.models.ex_skill_1.Flag:setRot(90, 0, 90)
				elseif mode == "HEAD" then
					models.models.ex_skill_1.Flag:setPos(0, -22, 0)
					models.models.ex_skill_1.Flag:setRot(0, 0, 0)
				end

				if mode == "HEAD" then
					models.models.ex_skill_1.Flag:setScale(0.25, 0.25, 0.25)
				else
					models.models.ex_skill_1.Flag:setScale(1, 1, 1)
				end

				return models.models.ex_skill_1.Flag
			end
		end)
	end,
}

return BlueArchiveCharacter
