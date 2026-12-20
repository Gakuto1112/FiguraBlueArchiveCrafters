---口のテクスチャの列挙型
---@alias Character00a.MouthTextures
---| "PLUSHIE" # 頭ブロックモデル用の口(他の口に置換可)

---@class (exact) Character00a : BlueArchiveCharacter キャラクターシート

---@type Character00a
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
			SURPRISED = vectors.vec2(1, 0), --必須
			TIRED = vectors.vec2(2, 0), --必須
			CLOSED = vectors.vec2(3, 0), --必須
		},

		leftEye = {
			NORMAL = vectors.vec2(0, 0), --必須
			SURPRISED = vectors.vec2(1, 0), --必須
			TIRED = vectors.vec2(2, 0), --必須
			CLOSED = vectors.vec2(3, 0), --必須
		},

		mouth = {
			PLUSHIE = vectors.vec2(0, 0),
		},
	},

	arms = {},

	skirt = {
		skirtModels = {},
	},

	gun = {
		scale = 1.2,

		gunPosition = {
			hold = {},

			put = {
				type = "BODY",

				pos = {
					right = vectors.vec3(4.5, -3, 4),
					left = vectors.vec3(-4.5, -3, 4),
				},

				rot = {
					right = vectors.vec3(-90, 0, 0),
					left = vectors.vec3(-90, 0, 0),
				},
			},
		},

		sound = {
			name = "minecraft:entity.iron_golem.hurt",
			pitch = 2,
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

	bubble = {},

	headModel = {},

	headBlock = {
		emotion = {
			rightEye = "NORMAL",
			leftEye = "NORMAL",
			mouth = "PLUSHIE",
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
	init = function() end,
}

return BlueArchiveCharacter
