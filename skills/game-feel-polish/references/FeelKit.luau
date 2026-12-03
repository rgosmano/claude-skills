--!strict
-- FeelKit: client-side juice helpers. Server decides outcomes; this only presents them.
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local SoundService = game:GetService("SoundService")

local FeelKit = {}
FeelKit.ReduceMotion = false

local function tween(inst: Instance, t: number, style: Enum.EasingStyle, dir: Enum.EasingDirection, props: { [string]: any })
	local tw = TweenService:Create(inst, TweenInfo.new(t, style, dir), props)
	tw:Play()
	return tw
end

-- Non-uniform squash/stretch on a single visual part (e.g. the lead bead / a scale proxy).
function FeelKit.squash(part: BasePart, base: Vector3, sx: number, sy: number, t: number)
	return tween(part, t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { Size = Vector3.new(base.X * sx, base.Y * sy, base.Z * sx) })
end

-- Spring settle back to base size with overshoot.
function FeelKit.settle(part: BasePart, base: Vector3, t: number?)
	return tween(part, t or 0.25, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, { Size = base })
end

-- Uniform pop for whole models (Model:ScaleTo), driven by a NumberValue so it can be tweened.
function FeelKit.modelPop(model: Model, peak: number, t: number)
	local v = Instance.new("NumberValue")
	v.Value = model:GetScale()
	local start = v.Value
	local conn = v.Changed:Connect(function(x) model:ScaleTo(x) end)
	local up = tween(v, t * 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { Value = start * peak })
	up.Completed:Wait()
	local down = tween(v, t * 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out, { Value = start })
	down.Completed:Wait()
	conn:Disconnect(); v:Destroy()
end

-- Hitstop on an OBJECT (not the player): briefly anchor & pause its animation tracks.
function FeelKit.hitstop(model: Model, ms: number)
	local root = model.PrimaryPart
	if not root then return end
	local wasAnchored = root.Anchored
	root.Anchored = true
	local animator = model:FindFirstChildWhichIsA("Animator", true)
	local tracks = animator and animator:GetPlayingAnimationTracks() or {}
	for _, tr in tracks do tr:AdjustSpeed(0) end
	task.wait(ms / 1000)
	for _, tr in tracks do tr:AdjustSpeed(1) end
	root.Anchored = wasAnchored
end

-- One-shot white flash using a Highlight.
function FeelKit.flash(target: Instance, seconds: number?)
	local h = Instance.new("Highlight")
	h.FillColor = Color3.new(1, 1, 1); h.FillTransparency = 0; h.OutlineTransparency = 1
	h.Parent = target
	task.delay(seconds or 0.05, function() h:Destroy() end)
end

function FeelKit.burst(emitter: ParticleEmitter, count: number)
	emitter:Emit(count)
end

function FeelKit.fovPulse(delta: number, t: number)
	if FeelKit.ReduceMotion then return end
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local base = cam.FieldOfView
	local up = tween(cam, t * 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { FieldOfView = base + delta })
	up.Completed:Connect(function()
		tween(cam, t * 0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { FieldOfView = base })
	end)
end

-- Pitch helpers: semitones -> PlaybackSpeed multiplier.
local function semis(n: number): number return 2 ^ (n / 12) end

function FeelKit.play(template: Sound, opts: { jitter: number?, step: number? }?)
	local s = template:Clone()
	local jitter = (opts and opts.jitter) or 1
	local step = (opts and opts.step) or 0
	s.PlaybackSpeed = template.PlaybackSpeed * semis(step + (math.random() * 2 - 1) * jitter)
	s.Parent = SoundService
	s:Play()
	s.Ended:Once(function() s:Destroy() end)
end

-- Ladder: consecutive calls within `gap` seconds climb in pitch.
local ladderStep, ladderLast = 0, 0
function FeelKit.ladder(template: Sound, stepSize: number?, gap: number?)
	local now = os.clock()
	if now - ladderLast > (gap or 0.4) then ladderStep = 0 end
	ladderLast = now
	FeelKit.play(template, { jitter = 0, step = ladderStep })
	ladderStep = math.min(ladderStep + (stepSize or 1), 12)
end

return FeelKit
