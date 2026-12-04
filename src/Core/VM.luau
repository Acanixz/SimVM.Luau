--!strict
--[=[
      This Source Code Form is subject to the terms of the
      Mozilla Public License, v. 2.0. If a copy of the MPL was not distributed
      with this file, You can obtain one at http://mozilla.org/MPL/2.0/.
      
      Based on FreeSO (MPL-2.0):
        https://github.com/riperiperi/FreeSO/blob/master/TSOClient/tso.simantics/VM.cs
  ]=]

--[=[
      SimAntics Virtual Machine.
      Runs the simulation state and execution context.
  ]=]
local VM = {}

VM.gameTickNum = 0
VM.fraction = 0.0
VM.gameTickRate = 60
VM.speedMultiplier = 1.0


function VM.tick()
    -- Perform a single game tick
end

function VM.update()
    -- Calculate tick rate based on Speed Multiplier
    local speedMul = math.ceil(math.max(0, VM.speedMultiplier))
    local oldFrame = (VM.gameTickNum * 30 * speedMul) // VM.gameTickRate
    VM.gameTickNum += 1
    local newFrame = (VM.gameTickNum * 30 * speedMul) // VM.gameTickRate
    for i = 0, newFrame - oldFrame - 1 do
      VM.tick()
      if (VM.speedMultiplier <= 0) then break end
    end

    VM.fraction = ((VM.gameTickNum * 30 * VM.speedMultiplier))
    -- Cycle tick number back to 0 when it reaches the tick rate
    if VM.gameTickNum >= VM.gameTickRate then
        VM.gameTickNum = 0
    end
end

return VM