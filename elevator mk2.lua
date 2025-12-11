-- Sensores
local r_cima_entrada     = peripheral.wrap("redstone_relay_17")
local r_baixo_entrada    = peripheral.wrap("redstone_relay_16")
local r_elevador_cima    = peripheral.wrap("redstone_relay_15")
local r_elevador_baixo   = peripheral.wrap("redstone_relay_14")

-- Atuadores
local r_subir            = peripheral.wrap("redstone_relay_19")
local r_descer           = peripheral.wrap("redstone_relay_18")

local LADO = "top"   -- <<< DIREÇÃO FIXA 

local sensor_cima_aguarda  = true
local sensor_baixo_aguarda = true

while true do
    os.pullEvent("redstone")

    local sensor_cima_entrada   = r_cima_entrada.getInput(LADO)
    local sensor_baixo_entrada  = r_baixo_entrada.getInput(LADO)

    local sensor_elevator_cima  = r_elevador_cima.getInput(LADO)
    local sensor_elevator_baixo = r_elevador_baixo.getInput(LADO)


    -- ======= CHAMAR PARA SUBIR =======
    if sensor_cima_entrada and sensor_cima_aguarda then
        print("Chamou para subir!")
        r_subir.setOutput(LADO, true)
        sleep(0.05)
        r_subir.setOutput(LADO, false)

        sensor_cima_aguarda  = false
        sensor_baixo_aguarda = true
    end


    -- ======= CHAMAR PARA DESCER =======
    if sensor_baixo_entrada and sensor_baixo_aguarda then
        print("Chamou para descer!")
        r_descer.setOutput(LADO, true)
        sleep(0.05)
        r_descer.setOutput(LADO, false)

        sensor_baixo_aguarda = false
        sensor_cima_aguarda  = true
    end


    -- ======= CHEGOU NO TOPO =======
    if sensor_elevator_cima and not sensor_cima_aguarda then
        r_descer.setOutput(LADO, true)
        sleep(0.05)
        r_descer.setOutput(LADO, false)
        print("Chegou no topo!")
        sensor_baixo_aguarda = true
    end


    -- ======= CHEGOU EM BAIXO =======
    if sensor_elevator_baixo and not sensor_baixo_aguarda then
        r_subir.setOutput(LADO, true)
        sleep(0.05)
        r_subir.setOutput(LADO, false)
        print("Chegou embaixo!")
        sensor_cima_aguarda = true
    end
end