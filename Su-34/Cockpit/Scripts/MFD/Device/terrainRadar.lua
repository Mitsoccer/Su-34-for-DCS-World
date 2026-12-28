local Terrain = require('terrain')



local MgtHead = sensor_data.getMagneticHeading()
local Ix, Iy, Iz = sensor_data.getSelfCoordinates()

-- Initialization
local x_resolution = 114  -- Number of data points along the x-axis
local z_resolution = 50   -- Number of data points along the z-axis
local x_scale = 10000        -- Scale factor for x-axis (in meters)
local z_scale = x_scale * (z_resolution/x_resolution)       -- Scale factor for z-axis (in meters)

-- Function to calculate the terrain height map
function calculateTerrainHeightMap(Ix, Iz)
    local terrainHeightMap = {}
    log.alert("calculateTerrainHeightMap is ON")
    for x = 1, x_resolution do
        terrainHeightMap[x] = {}
        
        for z = 1, z_resolution do
            local xPos = (x - 1) * x_scale
            local zPos = (z - 1) * z_scale
            
            -- Adjust x and z positions based on aircraft's position and heading
            local rotatedX = (xPos - Ix) * math.cos(MgtHead) - (zPos - Iz) * math.sin(MgtHead)
            local rotatedZ = (xPos - Ix) * math.sin(MgtHead) + (zPos - Iz) * math.cos(MgtHead)
            
            -- Get the terrain height at the adjusted position
            local height = Terrain.GetHeight(rotatedX, rotatedZ)
            
            terrainHeightMap[x][z] = height
        end
    end
    
    return terrainHeightMap
end

-- Function to generate terrain value map
function generateTerrainValueMap(terrainMap)
    local max_height = 0
    local min_height = math.huge
    log.alert("generateTerrainValueMap is ON")
    -- Find maximum and minimum height values
    for x = 1, x_resolution do
        for z = 1, z_resolution do
            local height = terrainMap[x][z]
            if height > max_height then
                max_height = height
            end
            if height < min_height then
                min_height = height
            end
        end
    end
    
    local terrainValueMap = {}
    
    -- Generate terrain value map with normalized values between 0 and 1
    for x = 1, x_resolution do
        terrainValueMap[x] = {}
        
        for z = 1, z_resolution do
            local height = terrainMap[x][z]
            
            -- Normalize height values between 0 and 1
            local value = (height - min_height) / (max_height - min_height)
            log.alert("generateTerrainValueMapNormalized is ON")
            terrainValueMap[x][z] = value
        end
    end
    
    return terrainValueMap
end

local terrainMap = calculateTerrainHeightMap(Ix, Iz)
local terrainValueMap = generateTerrainValueMap(terrainMap)


-- Output terrain values using the provided output system
local trdr_ptn = 1
for trdr_ptn_x = 1, x_resolution do
    for trdr_ptn_y = 1, z_resolution do
        get_param_handle("TRDR_POINT_Y"..tostring(trdr_ptn)):set(trdr_ptn_y)
        get_param_handle("TRDR_POINT_X"..tostring(trdr_ptn)):set(trdr_ptn_x)
        get_param_handle("TRDR_POINT_L"..tostring(trdr_ptn)):set(terrainValueMap[trdr_ptn_x][trdr_ptn_y])
        trdr_ptn = trdr_ptn + 1
    end
end
