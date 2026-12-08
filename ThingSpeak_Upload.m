% Simulated DHT22 Upload to ThinkSpeak w/o Hardware
channelID = 3613395;
writeKey = "YOUR_WRITE_API_KEY";

disp("Uploading simulated DHT@@ Readings to ThinkSPeak...");

for k =1:5
    temperature = 23.5 + (rand - 0.5) * 3;
    humidity    = 52.0 + (rand - 0.5) * 8;

    fprintf("Upload %d -> Temperature: %.2f °C, Humidity: %.2f %%\n", ...
        k, temperature, humidity);

    thingSpeakWrite(channelID, [temperature, humidity], ...
    "Fields", [1, 2], ...
        "WriteKey", writeKey);
if k <5
    pause(16);
end
end
disp("Done! Check your ThingSpeak channel graphs.");