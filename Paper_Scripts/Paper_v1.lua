{
	Tools = ordered() {
		MatteControl2 = MatteControl {
			CtrlWZoom = false,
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
			ViewInfo = OperatorInfo { Pos = { 825, 82.5 } },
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
					Value = { 0.49768066138778, 0.499913477487787 },
					Expression = "Point(0.5 + cos(floor(time/4) * 78.233) * 0.003, 0.5 + sin(floor(time/4) * 45.164) * 0.003)"
				},
				Angle = Input {
					Value = -0.608433782248781,
					Expression = "sin(floor(time/4) * 12.9898) * 2.5"
				},
				ReferenceSize = Input {
				},
				Input = Input {
					SourceOp = "Merge3",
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
			ViewInfo = OperatorInfo { Pos = { 550, 181.5 } },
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
			ViewInfo = OperatorInfo { Pos = { 715, 16.5 } },
		},
		Merge3 = Merge {
			Inputs = {
				EffectMask = Input {
					SourceOp = "Transform1",
					Source = "Output",
				},
				Background = Input {
					SourceOp = "Transform1",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "ColorCorrector1",
					Source = "Output",
				},
				ApplyMode = Input { Value = FuID { "Multiply" }, },
				PerformDepthMerge = Input { Value = 0, }
			},
			ViewInfo = OperatorInfo { Pos = { 385, 181.5 } },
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
			ViewInfo = OperatorInfo { Pos = { 550, -82.5 } },
		},
		Switch1 = Switch {
			Inputs = {
				Input0 = Input {
					SourceOp = "MediaIn2",
					Source = "Output",
				},
				Input1 = Input {
					SourceOp = "MediaIn4",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 550, -148.5 } },
			Colors = { TileColor = { R = 0.776470588235294, G = 0.627450980392157, B = 0.466666666666667 }, }
		},
		MediaIn2 = MediaIn {
			ExtentSet = true,
			CustomData = { MEDIA_ID = "ff0200f1-c42b-4804-a629-44a9bfbce432", MediaProps = { MEDIA_AUDIO_TRACKS_NUM = 1, MEDIA_ID = "ff0200f1-c42b-4804-a629-44a9bfbce432", MEDIA_MARK_OUT = 239, MEDIA_AUDIO_TRACKS_DESC = { { MEDIA_AUDIO_BIT_DEPTH = 32, MEDIA_AUDIO_TRACK_ID = "ff0200f1-c42b-4804-a629-44a9bfbce432", MEDIA_AUDIO_TRACK_NAME = "gemini_generated_video_4e678f35.mp4", MEDIA_AUDIO_START_TIME = 0, MEDIA_AUDIO_FRAME_RATE = 24, MEDIA_AUDIO_SAMPLE_RATE = 48000, MEDIA_AUDIO_NUM_CHANNELS = 2 } }, MEDIA_MARK_IN = 0, MEDIA_NUM_LAYERS = 1, MEDIA_FORMAT_TYPE = "QuickTime", MEDIA_NAME = "gemini_generated_video_4e678f35.mp4", MEDIA_HEIGHT = 720, MEDIA_WIDTH = 1280, MEDIA_START_FRAME = 0, MEDIA_SRC_FRAME_RATE = 24, MEDIA_PATH = "/Volumes/Untitled/Infinity Motion Media/Assets/gemini_generated_video_4e678f35.mp4", MEDIA_HAS_AUDIO = true, MEDIA_NUM_FRAMES = 240, MEDIA_PAR = 1, MEDIA_IS_SOURCE_RES = true }, },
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
			ViewInfo = OperatorInfo { Pos = { 550, -214.5 } },
			Version = 1
		},
		MediaIn4 = MediaIn {
			ExtentSet = true,
			CustomData = { MEDIA_ID = "df3004dc-7eca-4755-883a-d8caa07cf500", MediaProps = { MEDIA_NUM_LAYERS = 1, MEDIA_FORMAT_TYPE = "QuickTime", MEDIA_PATH = "/Volumes/Untitled/Infinity Motion Media/Paper_Animation_Pack/Renders/ Green Screen2.mov", MEDIA_START_FRAME = 0, MEDIA_NAME = " Green Screen2.mov", MEDIA_HEIGHT = 1080, MEDIA_SRC_FRAME_RATE = 24, MEDIA_IS_SOURCE_RES = true, MEDIA_ID = "df3004dc-7eca-4755-883a-d8caa07cf500", MEDIA_MARK_OUT = 119, MEDIA_WIDTH = 1920, MEDIA_NUM_FRAMES = 120, MEDIA_MARK_IN = 0, MEDIA_PAR = 1 }, },
			Inputs = {
				GlobalOut = Input { Value = 119, },
				MediaSource = Input { Value = FuID { "MediaPool" }, },
				MediaID = Input { Value = "df3004dc-7eca-4755-883a-d8caa07cf500", },
				AudioTrack = Input { Value = FuID { "Timeline Audio" }, },
				Layer = Input { Value = "", },
				ClipTimeEnd = Input { Value = 119, },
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
			ViewInfo = OperatorInfo { Pos = { 385, -148.5 } },
			Version = 1
		},
		Left = AudioDisplay {
		},
		Right = AudioDisplay {
			CtrlWZoom = false,
		},
		Transform2 = Transform {
			Inputs = {
				Size = Input { Value = 0.37, },
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn5",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 385, 313.5 } },
		},
		MediaIn5 = MediaIn {
			CustomData = { MEDIA_ID = "9c60c80b-bada-4e8e-b6c7-0d30b7f97ee9", MediaProps = {
					MEDIA_FORMAT_TYPE = "JPEG",
					MEDIA_HEIGHT = 1512,
					MEDIA_ID = "9c60c80b-bada-4e8e-b6c7-0d30b7f97ee9",
					MEDIA_IS_SOURCE_RES = true,
					MEDIA_LAYER_DESC = {
					},
					MEDIA_MARK_IN = 0,
					MEDIA_MARK_OUT = 0,
					MEDIA_NAME = "Gemini_Generated_Image_92a93329456220ce.jpeg",
					MEDIA_NUM_FRAMES = 1,
					MEDIA_NUM_LAYERS = 0,
					MEDIA_PAR = 1,
					MEDIA_PATH = "/Volumes/Untitled/Infinity Motion Media/Assets/Gemini_Generated_Image_92a93329456220ce.jpeg",
					MEDIA_SRC_FRAME_RATE = 24,
					MEDIA_START_FRAME = 0,
					MEDIA_WIDTH = 2688
				}, },
			Inputs = {
				GlobalOut = Input { Value = 119, },
				MediaSource = Input { Value = FuID { "MediaPool" }, },
				MediaID = Input { Value = "9c60c80b-bada-4e8e-b6c7-0d30b7f97ee9", },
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
			ViewInfo = OperatorInfo { Pos = { 385, 379.5 } },
			Version = 1
		},
		ColorCorrector1 = ColorCorrector {
			Inputs = {
				MasterRGBContrast = Input { Value = 1.35, },
				MasterRGBLift = Input { Value = -0.3, },
				MasterRGBGamma = Input { Value = 0.53, },
				ColorRanges = Input {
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
				HistogramIgnoreTransparent = Input { Value = 1, },
				Input = Input {
					SourceOp = "Transform2",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 385, 247.5 } },
		},
		Transform1 = Transform {
			Inputs = {
				Size = Input { Value = 0.509, },
				Input = Input {
					SourceOp = "Letterbox1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 220, 181.5 } },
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
			ViewInfo = OperatorInfo { Pos = { 220, 115.5 } },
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
			ViewInfo = OperatorInfo { Pos = { 935, -49.5 } },
		},
		Merge1 = Merge {
			Inputs = {
				EffectMask = Input {
					SourceOp = "PipeRouter1",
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
			ViewInfo = OperatorInfo { Pos = { 990, 82.5 } },
		},
		DeltaKeyer2_1_1 = DeltaKeyer {
			Inputs = {
				BackgroundRed = Input { Value = 0.262138724327087, },
				BackgroundGreen = Input { Value = 0.816229522228241, },
				BackgroundBlue = Input { Value = 0.340024262666702, },
				ReplaceMode = Input { Value = FuID { "HardColor" }, },
				ReplaceRed = Input { Value = 0.137254901960784, },
				ReplaceGreen = Input { Value = 0.968627450980392, },
				ReplaceBlue = Input { Value = 0, },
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
					SourceOp = "MediaIn3",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -660, -115.5 } },
		},
		DeltaKeyer2_1 = DeltaKeyer {
			Inputs = {
				BackgroundRed = Input { Value = 0.00218868022784591, },
				BackgroundGreen = Input { Value = 0.404104769229889, },
				BackgroundBlue = Input { Value = 1.00153005123138, },
				ErodeDilate = Input { Value = 1, },
				ReplaceMode = Input { Value = FuID { "HardColor" }, },
				ReplaceRed = Input { Value = 0.137254901960784, },
				ReplaceGreen = Input { Value = 0.968627450980392, },
				ReplaceBlue = Input { Value = 0, },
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
				["Garbage.Matte"] = Input {
					SourceOp = "DeltaKeyer2_1_1",
					Source = "Output",
				},
				["Garbage.MaskInverted"] = Input { Value = 1, },
				Input = Input {
					SourceOp = "DeltaKeyer2_1_1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -660, -49.5 } },
		},
		MatteControl3 = MatteControl {
			Inputs = {
				Filter = Input { Value = FuID { "Fast Gaussian" }, },
				["Garbage.Matte"] = Input {
					SourceOp = "DeltaKeyer2",
					Source = "Output",
				},
				["Garbage.MaskNest"] = Input { Value = 1, },
				Background = Input {
					SourceOp = "DeltaKeyer2_1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -550, 16.5 } },
		},
		Final_Merge = Merge {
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
			ViewInfo = OperatorInfo { Pos = { 1155, 214.5 } },
		},
		StopMotion_Hold = TimeSpeed {
			Inputs = {
				Delay = Input {
					Value = 1,
					Expression = "(time - 0) - (floor((time - 0) / 2) * 2)",
				},
				Input = Input {
					SourceOp = "Unfold_Scale_Pop",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1155, 148.5 } },
		},
		MediaOut1 = MediaOut {
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "Final_Merge",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1155, 280.5 } },
		},
		MediaIn3 = MediaIn {
			ExtentSet = true,
			CustomData = { MEDIA_ID = "8774b469-606d-420b-8d52-dcc308591ef8", MediaProps = { MEDIA_AUDIO_TRACKS_NUM = 1, MEDIA_ID = "8774b469-606d-420b-8d52-dcc308591ef8", MEDIA_MARK_OUT = 60, MEDIA_AUDIO_TRACKS_DESC = { { MEDIA_AUDIO_BIT_DEPTH = 32, MEDIA_AUDIO_TRACK_ID = "8774b469-606d-420b-8d52-dcc308591ef8", MEDIA_AUDIO_TRACK_NAME = "Paper Crumple Effect Green Screen  Free To Use - Creative Benison (1080p, h264).mp4", MEDIA_AUDIO_START_TIME = 0, MEDIA_AUDIO_FRAME_RATE = 29.97002997003, MEDIA_AUDIO_SAMPLE_RATE = 44100, MEDIA_AUDIO_NUM_CHANNELS = 2 } }, MEDIA_MARK_IN = 0, MEDIA_NUM_LAYERS = 1, MEDIA_FORMAT_TYPE = "QuickTime", MEDIA_NAME = "Paper Crumple Effect Green Screen  Free To Use - Creative Benison (1080p, h264).mp4", MEDIA_HEIGHT = 1080, MEDIA_WIDTH = 1920, MEDIA_START_FRAME = 0, MEDIA_SRC_FRAME_RATE = 29.97002997003, MEDIA_PATH = "/Volumes/Untitled/Infinity Motion Media/Assets/Paper Crumple Effect Green Screen  Free To Use - Creative Benison (1080p, h264).mp4", MEDIA_HAS_AUDIO = true, MEDIA_NUM_FRAMES = 61, MEDIA_PAR = 1, MEDIA_IS_SOURCE_RES = true }, },
			Inputs = {
				GlobalOut = Input { Value = 60, },
				MediaSource = Input { Value = FuID { "MediaPool" }, },
				MediaID = Input { Value = "8774b469-606d-420b-8d52-dcc308591ef8", },
				AudioTrack = Input { Value = FuID { "No_Audo_Track" }, },
				Layer = Input { Value = "", },
				ClipTimeEnd = Input { Value = 60, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				DeepOutputMode = Input {
					Value = 0,
					Disabled = true,
				}
			},
			ViewInfo = OperatorInfo { Pos = { -550, -214.5 } },
			Version = 1
		},
		MediaIn1 = MediaIn {
			CustomData = { MEDIA_ID = "23d70113-296f-499d-bebc-db568b116c6c", MediaProps = { MEDIA_NUM_LAYERS = 0, MEDIA_FORMAT_TYPE = "PNG", MEDIA_PATH = "/Volumes/Untitled/Infinity Motion Media/Assets/f26bf28b04f1aa82713ed479c0a5ac94.jpg_720x720q80.png", MEDIA_START_FRAME = 0, MEDIA_LAYER_DESC = {
					}, MEDIA_NAME = "f26bf28b04f1aa82713ed479c0a5ac94.jpg_720x720q80.png", MEDIA_HEIGHT = 720, MEDIA_SRC_FRAME_RATE = 24, MEDIA_IS_SOURCE_RES = true, MEDIA_ID = "23d70113-296f-499d-bebc-db568b116c6c", MEDIA_MARK_OUT = 0, MEDIA_WIDTH = 720, MEDIA_NUM_FRAMES = 1, MEDIA_MARK_IN = 0, MEDIA_PAR = 1 }, },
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
			ViewInfo = OperatorInfo { Pos = { 220, 49.5 } },
			Version = 1
		},
		DeltaKeyer2 = DeltaKeyer {
			Inputs = {
				BackgroundRed = Input { Value = 0.262138724327087, },
				BackgroundGreen = Input { Value = 0.815390825271606, },
				BackgroundBlue = Input { Value = 0.348332583904266, },
				ErodeDilate = Input { Value = 1, },
				ReplaceMode = Input { Value = FuID { "HardColor" }, },
				ReplaceRed = Input { Value = 0.00218868022784591, },
				ReplaceGreen = Input { Value = 0.404104769229889, },
				ReplaceBlue = Input { Value = 1.00153005123138, },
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
				["Garbage.Matte"] = Input {
					SourceOp = "DeltaKeyer3",
					Source = "Output",
				},
				["Garbage.MaskInverted"] = Input { Value = 1, },
				Input = Input {
					SourceOp = "DeltaKeyer3",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -440, -49.5 } },
		},
		Merge2 = Merge {
			Inputs = {
				Background = Input {
					SourceOp = "DeltaKeyer2",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "MatteControl3",
					Source = "Output",
				},
				PerformDepthMerge = Input { Value = 0, }
			},
			ViewInfo = OperatorInfo { Pos = { -440, 115.5 } },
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
			ViewInfo = OperatorInfo { Pos = { 1320, 214.5 } },
		},
		Paper_StopMotion_1 = Transform {
			Inputs = {
				Center = Input {
					Value = { 0.501986657615722, 0.501016922294904 },
					Expression = "Point(0.5 + cos(floor(time/4) * 78.233) * 0.003, 0.5 + sin(floor(time/4) * 45.164) * 0.003)",
				},
				Angle = Input {
					Value = -1.75571449059329,
					Expression = "sin(floor(time/4) * 12.9898) * 2.5",
				},
				Input = Input {
					SourceOp = "Letterbox2",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 550, -16.5 } },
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
			ViewInfo = OperatorInfo { Pos = { 1155, 82.5 } },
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
			ViewInfo = OperatorInfo { Pos = { 715, -49.5 } },
		},
		DeltaKeyer3 = DeltaKeyer {
			Inputs = {
				BackgroundRed = Input { Value = 0.00218868022784591, },
				BackgroundGreen = Input { Value = 0.404104769229889, },
				BackgroundBlue = Input { Value = 1.00153005123138, },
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
					SourceOp = "MediaIn3",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -440, -115.5 } },
		},
		PipeRouter1 = PipeRouter {
			Inputs = {
				Input = Input {
					SourceOp = "Instance_Paper_StopMotion_1",
					Source = "Output",
				}
			},
			ViewInfo = PipeRouterInfo { Pos = { 990, 181.5 } },
		},
		Note1_1 = Note {
			Inputs = {
				Comments = Input { Value = "Green Screen\n", }
			},
			ViewInfo = StickyNoteInfo {
				Pos = { 660, -214.5 },
				Flags = {
					Expanded = true
				},
				Size = { 179.655, 69.9178 }
			},
		},
		Note1 = Note {
			Inputs = {
				Comments = Input { Value = "Import your Image\n", }
			},
			ViewInfo = StickyNoteInfo {
				Pos = { 0, 49.5 },
				Flags = {
					Expanded = true
				},
				Size = { 179.655, 69.9178 }
			},
		}
	}
}