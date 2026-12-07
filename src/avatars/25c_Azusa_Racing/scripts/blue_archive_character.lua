---口のテクスチャの列挙型
---@alias Character25c.MouthTextures
---| "PLUSHIE" # 頭ブロックモデル用の口(他の口に置換可)

---@class (exact) Character25c : BlueArchiveCharacter キャラクターシート

---@type Character25c
local BlueArchiveCharacter = {
	basic = {
		avatarName = "25c_Azusa_Racing";

		birth = {
			month = 12;
			day = 26;
		};
	};

	faceParts = {
		rightEye = {
			NORMAL = vectors.vec2(0, 0); --必須
			SURPRISED = vectors.vec2(2, 0); --必須
			TIRED = vectors.vec2(3, 0); --必須
			CLOSED = vectors.vec2(4, 0); --必須
		};

		leftEye = {
			NORMAL = vectors.vec2(0, 0); --必須
			SURPRISED = vectors.vec2(1, 0); --必須
			TIRED = vectors.vec2(2, 0); --必須
			CLOSED = vectors.vec2(3, 0); --必須
		};

		mouth = {
			PLUSHIE = vectors.vec2(0, 0);
		};
	};

	arms = {

	};

	skirt = {
		skirtModels = {models.models.main.Avatar.UpperBody.Body.Skirt};
	};

	gun = {
		scale = 1.2;

		gunPosition = {
			hold = {

			};

			put = {
				type = "BODY";

				pos = {
					right = vectors.vec3(4.5, -3, 4);
					left = vectors.vec3(-4.5, -3, 4);
				};

				rot = {
					right = vectors.vec3(-90, 0, 0);
					left = vectors.vec3(-90, 0, 0);
				};
			};
		};

		sound = {
			name = "minecraft:entity.iron_golem.hurt";
			pitch = 2;
		};
	};

	placementObjects = {
		{
			model = models.models.placement_object.PlacementObject;

			boundingBox = {
				size = vectors.vec3(8, 8, 8)
			};

			placementMode = "COPY";
		};
	};

	exSkill = {
		primary = {
			formationType = "STRIKER";

			models = {};

			animations = {"main"};

			camera = {
				start = {
					rot = vectors.vec3(0, 180, 0);
					pos = vectors.vec3(0, 28, -64);
				};

				fin = {
					rot = vectors.vec3(0, 180, 0);
					pos = vectors.vec3(0, 28, -64);
				};
			};
		};
	};

	costume = {
		isAltCostumeEnabled = false;
	};

	bubble = {

	};

	headModel = {

	};

	headBlock = {
		emotion = {
			rightEye = "NORMAL";
			leftEye = "NORMAL";
			mouth = "PLUSHIE";
		};
	};

	portrait = {
		includeModels = {};
	};

	deathAnimation = {

	};

	actionWheelConfig = {
		isVehicleReplacementEnabled = false;
	};

	physics = {
		physicData = {

		};
	};

	---初期化関数
	---この関数は消しても構わない。
	init = function ()
		events.RENDER:register(function ()
			if not client:isPaused() then
				local wingRotOffset = math.map(vanilla_model.RIGHT_LEG:getOriginRot().x, -90, 90, 20, 0)
				ModelAlias.alias.avatar.body.Wings.RightWing:setRot(0, wingRotOffset * -1, 0)
				ModelAlias.alias.avatar.body.Wings.LeftWing:setRot(0, wingRotOffset, 0)
			end
		end)
	end;
}

return BlueArchiveCharacter
