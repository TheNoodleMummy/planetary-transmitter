local transmitter = table.deepcopy(data.raw.item["steel-chest"])

transmitter.name = "planetary-transmitter"
transmitter.place_result = "planetary-transmitter"
transmitter.order = "z[planetary-transmitter]"

local receiver = table.deepcopy(data.raw.item["steel-chest"])

receiver.name = "orbital-receiver"
receiver.place_result = "orbital-receiver"
receiver.order = "z[orbital-receiver]"

data:extend({
    transmitter,
    receiver
})