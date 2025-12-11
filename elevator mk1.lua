local sensor_cima_aguarda = true
local sensor_baixo_aguarda = true

while true do
    os.pullEvent("redstone")

    local sensor_cima_entrada = redstone.getInput("left")     -- chamada para subir
    local sensor_baixo_entrada = redstone.getInput("right")   -- chamada para descer

    local sensor_elevator_cima = redstone.getInput("top")     -- elevador chegou em cima
    local sensor_elevator_baixo = redstone.getInput("bottom") -- elevador chegou em baixo


    -- ======= CHAMAR PARA SUBIR =======
    if sensor_cima_entrada and sensor_cima_aguarda then
        print("Chamou para subir!")
        redstone.setOutput("front", true)
        sleep(0.05)
        redstone.setOutput("front", false)

        sensor_cima_aguarda = false
        sensor_baixo_aguarda = true
    end


    -- ======= CHAMAR PARA DESCER =======
    if sensor_baixo_entrada and sensor_baixo_aguarda then
        print("Chamou para descer!")
        redstone.setOutput("back", true)
        sleep(0.05)
        redstone.setOutput("back", false)

        sensor_baixo_aguarda = false
        sensor_cima_aguarda = true
    end


    -- ======= CHEGOU EM CIMA =======
    if sensor_elevator_cima then
        if not sensor_cima_aguarda then
            redstone.setOutput("back", true)
            sleep(0.05)
            redstone.setOutput("back", false)
            print("Chegou no topo!")
            sensor_baixo_aguarda = true
        end
    end

    -- ======= CHEGOU EM BAIXO =======
    if sensor_elevator_baixo then
        if not sensor_baixo_aguarda then
            redstone.setOutput("front", true)
            sleep(0.05)
            redstone.setOutput("front", false)
            print("Chegou embaixo!")
            sensor_cima_aguarda = true
        end
    end
end