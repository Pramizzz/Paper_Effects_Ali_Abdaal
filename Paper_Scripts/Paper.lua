{
	Tools = ordered() {
		MatteControl2 = MatteControl {
			Inputs = {
				Filter = Input { Value = FuID { "Fast Gaussian" }, },
				["Garbage.Matte"] = Input {
					SourceOp = "DeltaKeyer1",
					Source = "Output",
				},
				["Garbage.MaskNest"] = Input { Value = 1, },
				Background = Input {
					SourceOp = "Instance_Paper_StopMotion_1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 82.5 } },
		},
		Unfold_Scale_Pop = Transform {
			Inputs = {
				Size = Input {
					SourceOp = "Unfold_Scale_PopSize",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "Unfold_Scale_PopAngle",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Merge1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 990, 82.5 } },
		},
		Unfold_Scale_PopSize = BezierSpline {
			SplineColor = { Red = 225, Green = 0, Blue = 225 },
			CtrlWZoom = false,
			KeyFrames = {
				[0] = { 0.32, RH = { 1.33333333333333, 0.406666666666667 }, Flags = { Linear = true } },
				[4] = { 0.58, LH = { 2.66666666666667, 0.493333333333333 }, RH = { 5.33333333333333, 0.68 }, Flags = { Linear = true } },
				[8] = { 0.88, LH = { 6.66666666666667, 0.78 }, RH = { 9.33333333333333, 0.933333333333333 }, Flags = { Linear = true } },
				[12] = { 1.04, LH = { 10.6666666666667, 0.986666666666667 }, RH = { 13, 1.02666666666667 }, Flags = { Linear = true } },
				[15] = { 1, LH = { 14, 1.01333333333333 }, RH = { 21.6666666666667, 1 }, Flags = { Linear = true } },
				[35] = { 1, LH = { 28.3333333333333, 1 }, Flags = { Linear = true } }
			}
		},
		Unfold_Scale_PopAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			KeyFrames = {
				[0] = { -24, RH = { 1.33333333333333, -11.3333333333333 }, Flags = { Linear = true } },
				[4] = { 14, LH = { 2.66666666666667, 1.33333333333333 }, RH = { 5.33333333333333, 7.33333333333333 }, Flags = { Linear = true } },
				[8] = { -6, LH = { 6.66666666666667, 0.666666666666666 }, RH = { 9.33333333333333, -4 }, Flags = { Linear = true } },
				[12] = { 0, LH = { 10.6666666666667, -2 }, RH = { 19.6666666666667, 0 }, Flags = { Linear = true } },
				[35] = { 0, LH = { 27.3333333333333, 0 }, Flags = { Linear = true } }
			}
		},
		Transform1 = Transform {
			Inputs = {
				Size = Input { Value = 0.509, },
				Input = Input {
					SourceOp = "Letterbox1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 330, 82.5 } },
		},
		Letterbox1 = Letterbox {
			Inputs = {
				Width = Input { Value = 1920, },
				Height = Input { Value = 1080, },
				HiQOnly = Input { Value = 0, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 220, 82.5 } },
		},
		Instance_Paper_StopMotion_1 = Transform {
			SourceOp = "Paper_StopMotion_1",
			Inputs = {
				EffectMask = Input {
				},
				SettingsNest = Input {
				},
				LayersNest = Input {
				},
				TransformNest = Input {
				},
				Center = Input {
					Expression = "Point(0.5 + cos(floor(time/4) * 78.233) * 0.003, 0.5 + sin(floor(time/4) * 45.164) * 0.003)"
				},
				Angle = Input {
					Expression = "sin(floor(time/4) * 12.9898) * 2.5"
				},
				ReferenceSize = Input {
				},
				Input = Input {
					SourceOp = "Transform1",
					Source = "Output",
				},
				CommentsNest = Input {
				},
				FrameRenderScriptNest = Input {
				},
				StartRenderScripts = Input {
				},
				EndRenderScripts = Input {
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 82.5 } },
		},
		Merge1 = Merge {
			Inputs = {
				EffectMask = Input {
					SourceOp = "Instance_Paper_StopMotion_1",
					Source = "Output",
				},
				Background = Input {
					SourceOp = "MatteControl2",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "MatteControl1",
					Source = "Output",
				},
				PerformDepthMerge = Input { Value = 0, }
			},
			ViewInfo = OperatorInfo { Pos = { 825, 82.5 } },
		},
		StopMotion_Hold = TimeSpeed {
			Inputs = {
				Delay = Input { Expression = "(time - 0) - (floor((time - 0) / 2) * 2)", },
				Input = Input {
					SourceOp = "Unfold_Scale_Pop",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1100, 82.5 } },
		},
		MediaIn2 = MediaIn {
			ExtentSet = true,
			CustomData = { MEDIA_ID = "ff0200f1-c42b-4804-a629-44a9bfbce432", MediaProps = {
					MEDIA_AUDIO_TRACKS_DESC = {
						{
							MEDIA_AUDIO_BIT_DEPTH = 32,
							MEDIA_AUDIO_FRAME_RATE = 24,
							MEDIA_AUDIO_NUM_CHANNELS = 2,
							MEDIA_AUDIO_SAMPLE_RATE = 48000,
							MEDIA_AUDIO_START_TIME = 0,
							MEDIA_AUDIO_TRACK_ID = "ff0200f1-c42b-4804-a629-44a9bfbce432",
							MEDIA_AUDIO_TRACK_NAME = "gemini_generated_video_4e678f35.mp4"
						}
					},
					MEDIA_AUDIO_TRACKS_NUM = 1,
					MEDIA_FORMAT_TYPE = "QuickTime",
					MEDIA_HAS_AUDIO = true,
					MEDIA_HEIGHT = 720,
					MEDIA_ID = "ff0200f1-c42b-4804-a629-44a9bfbce432",
					MEDIA_IS_SOURCE_RES = true,
					MEDIA_MARK_IN = 0,
					MEDIA_MARK_OUT = 239,
					MEDIA_NAME = "gemini_generated_video_4e678f35.mp4",
					MEDIA_NUM_FRAMES = 240,
					MEDIA_NUM_LAYERS = 1,
					MEDIA_PAR = 1,
					MEDIA_PATH = "/Volumes/Untitled/Infinity Motion Media/Assets/gemini_generated_video_4e678f35.mp4",
					MEDIA_SRC_FRAME_RATE = 24,
					MEDIA_START_FRAME = 0,
					MEDIA_WIDTH = 1280
				}, },
			Inputs = {
				GlobalOut = Input { Value = 219, },
				MediaSource = Input { Value = FuID { "MediaPool" }, },
				MediaID = Input { Value = "ff0200f1-c42b-4804-a629-44a9bfbce432", },
				AudioTrack = Input { Value = FuID { "No_Audo_Track" }, },
				Layer = Input { Value = "", },
				ClipTimeStart = Input { Value = 20, },
				ClipTimeEnd = Input { Value = 239, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				DeepOutputMode = Input {
					Value = 0,
					Disabled = true,
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, -82.5 } },
			Version = 1
		},
		DeltaKeyer1 = DeltaKeyer {
			Inputs = {
				BackgroundRed = Input { Value = 0.0643466636538506, },
				BackgroundGreen = Input { Value = 0.665950655937195, },
				BackgroundBlue = Input { Value = 0.821119546890259, },
				TuningRanges = Input {
					Value = ColorCurves {
						Curves = {
							{
								Points = {
									{ 0, 1 },
									{ 0.4, 0.2 },
									{ 0.6, 0 },
									{ 1, 0 }
								}
							},
							{
								Points = {
									{ 0, 0 },
									{ 0.4, 0 },
									{ 0.6, 0.2 },
									{ 1, 1 }
								}
							}
						}
					},
				},
				Input = Input {
					SourceOp = "Paper_StopMotion_1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 605, 16.5 } },
		},
		Letterbox2 = Letterbox {
			Inputs = {
				Width = Input { Value = 1920, },
				Height = Input { Value = 1080, },
				HiQOnly = Input { Value = 0, },
				Input = Input {
					SourceOp = "Switch1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 16.5 } },
		},
		Final_Merge = Merge {
			CtrlWZoom = false,
			Inputs = {
				Background = Input {
					SourceOp = "BG_BlueGrey",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "StopMotion_Hold",
					Source = "Output",
				},
				PerformDepthMerge = Input { Value = 0, }
			},
			ViewInfo = OperatorInfo { Pos = { 1210, 82.5 } },
		},
		Switch1 = Switch {
			Inputs = {
				Input0 = Input {
					SourceOp = "MediaIn2",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, 16.5 } },
			Colors = { TileColor = { R = 0.776470588235294, G = 0.627450980392157, B = 0.466666666666667 }, }
		},
		BG_BlueGrey = Background {
			Inputs = {
				GlobalOut = Input { Value = 119, },
				Width = Input { Value = 1920, },
				Height = Input { Value = 1080, },
				UseFrameFormatSettings = Input { Value = 1, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				TopLeftRed = Input { Value = 0.68, },
				TopLeftGreen = Input { Value = 0.72, },
				TopLeftBlue = Input { Value = 0.76, }
			},
			ViewInfo = OperatorInfo { Pos = { 1210, 16.5 } },
		},
		MatteControl1 = MatteControl {
			Inputs = {
				Filter = Input { Value = FuID { "Fast Gaussian" }, },
				["Garbage.Matte"] = Input {
					SourceOp = "DeltaKeyer1_1",
					Source = "Output",
				},
				["Garbage.MaskNest"] = Input { Value = 1, },
				["Garbage.MaskInverted"] = Input { Value = 1, },
				Background = Input {
					SourceOp = "DeltaKeyer1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 825, 16.5 } },
		},
		Paper_StopMotion_1 = Transform {
			Inputs = {
				Center = Input {
					Value = { 0.497853780292958, 0.502667016028904 },
					Expression = "Point(0.5 + cos(floor(time/4) * 78.233) * 0.003, 0.5 + sin(floor(time/4) * 45.164) * 0.003)",
				},
				Angle = Input {
					Value = -0.772396600998562,
					Expression = "sin(floor(time/4) * 12.9898) * 2.5",
				},
				Input = Input {
					SourceOp = "Letterbox2",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 16.5 } },
		},
		DeltaKeyer1_1 = DeltaKeyer {
			Inputs = {
				BackgroundRed = Input { Value = 0.529411764705882, },
				BackgroundGreen = Input { Value = 0.858823529411765, },
				BackgroundBlue = Input { Value = 0.435294117647059, },
				TuningRanges = Input {
					Value = ColorCurves {
						Curves = {
							{
								Points = {
									{ 0, 1 },
									{ 0.4, 0.2 },
									{ 0.6, 0 },
									{ 1, 0 }
								}
							},
							{
								Points = {
									{ 0, 0 },
									{ 0.4, 0 },
									{ 0.6, 0.2 },
									{ 1, 1 }
								}
							}
						}
					},
				},
				Input = Input {
					SourceOp = "Paper_StopMotion_1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 605, -49.5 } },
		},
		MediaOut1 = MediaOut {
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "Final_Merge",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1320, 82.5 } },
		},
		MediaIn1 = MediaIn {
			CustomData = { MEDIA_ID = "23d70113-296f-499d-bebc-db568b116c6c", MediaProps = {
					MEDIA_FORMAT_TYPE = "PNG",
					MEDIA_HEIGHT = 720,
					MEDIA_ID = "23d70113-296f-499d-bebc-db568b116c6c",
					MEDIA_IS_SOURCE_RES = true,
					MEDIA_LAYER_DESC = {
					},
					MEDIA_MARK_IN = 0,
					MEDIA_MARK_OUT = 0,
					MEDIA_NAME = "f26bf28b04f1aa82713ed479c0a5ac94.jpg_720x720q80.png",
					MEDIA_NUM_FRAMES = 1,
					MEDIA_NUM_LAYERS = 0,
					MEDIA_PAR = 1,
					MEDIA_PATH = "/Volumes/Untitled/Infinity Motion Media/Assets/f26bf28b04f1aa82713ed479c0a5ac94.jpg_720x720q80.png",
					MEDIA_SRC_FRAME_RATE = 24,
					MEDIA_START_FRAME = 0,
					MEDIA_WIDTH = 720
				}, },
			Inputs = {
				GlobalOut = Input { Value = 119, },
				MediaSource = Input { Value = FuID { "MediaPool" }, },
				MediaID = Input { Value = "23d70113-296f-499d-bebc-db568b116c6c", },
				AudioTrack = Input { Value = FuID { "Timeline Audio" }, },
				Layer = Input { Value = "", },
				ClipTimeEnd = Input { Value = 0, },
				Loop = Input { Value = 1, },
				["Gamut.ColorSpaceNest"] = Input { Value = 1, },
				["Gamut.GammaSpaceNest"] = Input { Value = 1, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				DeepOutputMode = Input {
					Value = 0,
					Disabled = true,
				},
				LeftAudio = Input {
					SourceOp = "Left",
					Source = "Data",
				},
				RightAudio = Input {
					SourceOp = "Right",
					Source = "Data",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 55, 82.5 } },
			Version = 1
		},
		Left = AudioDisplay {
			CtrlWZoom = false,
		},
		Right = AudioDisplay {
			CtrlWZoom = false,
		}
	}
}